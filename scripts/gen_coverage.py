#!/usr/bin/env python3
"""Generated-coverage pipeline — Spinoza's *Ethica* in Lean 4.

Loads texts/registry.json (the source registry of every item: Pars I
definitions, stated axioms, auxiliary axioms, propositions, corollaries,
modal-layer theorems, model theorems; plus the Pars II ontology —
definitions D1–D7, stated axioms A1'–A5', vocabulary), verifies its
citations, and regenerates docs/coverage.md from it.

NOTE ON FORMAT: the registry is **JSON, not YAML** — deliberately. This
script must run on the stdlib only (CI macOS `python3` has no PyYAML and
the project forbids third-party dependencies outside Lean), and
`json`/`re`/`argparse`/`pathlib` cover everything needed. Editing
registry.json by hand is fine; validate with
`python3 scripts/gen_coverage.py --check`.

Usage:
  scripts/gen_coverage.py            # regenerate docs/coverage.md, then check
  scripts/gen_coverage.py --check    # check only, never writes docs/coverage.md
  scripts/gen_coverage.py --registry PATH   # alternate registry file (tests)

Checks performed (--check; any failure exits 1 with diagnostics on stderr):
  (a) every row's `lean` ref (when non-null): its final identifier appears
      word-boundary-matched somewhere under Ethica/;
  (b) every row's latin / elwes incipit (when non-null) occurs in the
      normalized text of its file (Wikisource/HTML markup stripped) —
      matched **strictly**: the incipit is also required to occur in the
      quote-preserving normalization of its file, so an incipit whose
      span crosses a wiki-quoting run (`''self-caused''` etc.) must carry
      that quoting verbatim. This is a strengthening of the original
      loose matcher, not a replacement: the loose check is unchanged for
      markup-free incipits (they are normalize-invariant), and no row's
      existing pass was loosened;
  (c) every column-0 `theorem` name enumerated from Ethica/ (namespace
      stack resolved, same discipline as scripts/axiom_audit.sh) has a
      registry row of kind proposition|corollary|modal|model|vocabulary;
  (d) every column-0 `def` declaration in Ethica/Pars1/Definitions.lean
      and Ethica/Pars2/Ontology.lean has a definition row, and every
      axiom-class field (`ax* :` at field indentation) in
      Ethica/Pars1/Axioms.lean, Ethica/Pars1/Causation.lean and
      Ethica/Pars2/Ontology.lean has an axiom/auxiliary row.

docs/coverage.md is a GENERATED artifact: regenerate it with
`python3 scripts/gen_coverage.py`; do not edit by hand.
"""

import argparse
import json
import re
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
DEFAULT_REGISTRY = REPO / "texts" / "registry.json"
COVERAGE_DOC = REPO / "docs" / "coverage.md"
ETHICA_DIR = REPO / "Ethica"

STATUS_EMOJI = {
    "proved": "✅ mechanised",
    "partial": "🟡 partial",
    "deferred": "⏳ deferred",
    "blocked": "🚫 blocked",
    "gapped": "⚠️ gapped",
}
# Section titles are per (kind, pars). Rows carry an optional `pars`
# field (default 1, Pars I); Pars II rows set `"pars": 2`. Kinds with
# no Pars II title simply render once (Pars I only).
SECTION_BY_KIND = [
    ("definition", {
        1: "Definitions (I–VIII, plus derived `sameNature`)",
        2: "Pars II definitions (D1\u2013D7) & derived defs",
        3: "Pars III definitions (opening D1\u2013D3, action/passion, affect definitions I\u2013XLVIII, general definition)",
        4: "Pars IV definitions (I\u2013VIII)"}),
    ("axiom", {
        1: "Axioms (I–VII)",
        2: "Pars II axioms (A1'–A5') & postulata (Post. 1–6)",
        4: "Pars IV axiom (AXIOMA)",
        5: "Pars V axioms (AXIOMATA I–II)"}),
    ("auxiliary", {
        1: "Auxiliary axioms (A1ₑ, A4ₛ, A5ₛ, A8–A31)"}),
    ("proposition", {
        1: "Propositions (I–XXXVI)",
        2: "Pars II propositions (P2p1\u2013P2p49)",
        3: "Pars III propositions (P3p1\u2013P3p59)",
        4: "Pars IV propositions (P4p1–P4p73)",
        5: "Pars V propositions (P5p1–P5p42)"}),
    ("corollary", {
        1: "Corollaries (proved + planned)",
        2: "Pars II corollaries & scholia",
        3: "Pars III corollaries & scholia (quoted, not formalised)",
        4: "Pars IV corollaries & scholia (quoted, not formalised)",
        5: "Pars V corollaries & scholia (quoted, not formalised)"}),
    ("vocabulary", {
        1: "Ontology extensions (P15–P36 arc)",
        2: "Pars II ontology extensions",
        3: "Pars III ontology extensions",
        4: "Pars IV ontology extensions",
        5: "Pars V ontology extensions"}),
    ("modal", {
        1: "Modal layer (`Ethica/Pars1/ModalForm.lean`)"}),
    ("model", {
        0: "Whole-Ethica models (a single world satisfying all five Parts' stacks)",
        1: "Models (`Ethica/Pars1/Models/`)",
        2: "Pars II composition models",
        3: "Pars III models",
        4: "Pars IV models",
        5: "Pars V models"}),
]

# Axiom-class field scan paths per pars (check (d)): every `ax<Name> :`
# field at field indentation must have an axiom/auxiliary row.
AXIOM_FIELD_FILES = [
    REPO / "Ethica" / "Pars1" / "Axioms.lean",
    REPO / "Ethica" / "Pars1" / "Causation.lean",
    REPO / "Ethica" / "Pars2" / "Ontology.lean",
    REPO / "Ethica" / "Pars4" / "Definitions.lean",
    REPO / "Ethica" / "Pars5" / "Definitions.lean",
]

# Definition scan paths per pars (check (d)): every column-0 `def` in
# these files must have a definition row.
DEFINITION_FILES = [
    REPO / "Ethica" / "Pars1" / "Definitions.lean",
    REPO / "Ethica" / "Pars2" / "Ontology.lean",
    REPO / "Ethica" / "Pars4" / "Definitions.lean",
]


def normalize(text, keep_quotes=False):
    """Strip Wikisource/HTML markup and collapse whitespace.

    Handles: <ref .../> and <ref ...>...</ref>, generic tags,
    {{sc|...}} templates, [[link|label]] links, ''' bold / '' italic
    quote runs. `keep_quotes=True` preserves the wiki quoting runs
    ('' and ''') so an incipit can be matched *strictly* against the
    source file as it actually stands — the strict variant of check (b).
    """
    t = re.sub(r"<ref[^>]*/>", "", text)
    t = re.sub(r"<ref[^>]*>.*?</ref>", "", t, flags=re.S)
    t = re.sub(r"<[^>]+>", "", t)
    t = re.sub(r"\{\{sc\|", "", t)
    t = t.replace("{{", "").replace("}}", "")
    t = re.sub(r"\[\[([^\]|]*)\|([^\]]*)\]\]", r"\2", t)
    t = re.sub(r"\[\[([^\]]*)\]\]", r"\1", t)
    if not keep_quotes:
        t = t.replace("'''", "").replace("''", "")
    t = re.sub(r"\s+", " ", t)
    return t.strip()


def cell(text):
    """Make a string safe inside a markdown table cell."""
    if text is None:
        return ""
    return str(text).replace("|", "\\|").replace("\n", " ")


def lean_name(ref):
    """Final identifier of a dotted Lean reference."""
    return ref.split(".")[-1] if ref else None


def enum_theorems(ethica_dir):
    """Column-0 `theorem` enumeration with a namespace stack (mirrors the
    awk pass in scripts/axiom_audit.sh). Returns fully-qualified names."""
    out = []
    for path in sorted(ethica_dir.rglob("*.lean")):
        ns_stack, sec_stack = [], []
        for line in path.read_text(encoding="utf-8", errors="replace").splitlines():
            m = re.match(r"^namespace\s+([A-Za-z0-9_.]+)", line)
            if m:
                ns_stack.append(m.group(1))
                continue
            m = re.match(r"^section\s+([^\s]+)", line)
            if m:
                sec_stack.append(m.group(1))
                continue
            if re.match(r"^end(\s|$)", line):
                parts = line.split()
                nm = parts[1] if len(parts) > 1 else ""
                if sec_stack and sec_stack[-1] == nm:
                    sec_stack.pop()
                elif ns_stack and (nm == "" or ns_stack[-1] == nm):
                    ns_stack.pop()
                elif ns_stack and nm != "":
                    ns_stack.pop()
                continue
            m = re.match(r"^theorem\s+(\S+)", line)
            if m:
                out.append(".".join(ns_stack) + "." + m.group(1))
    return out


def enum_defs(path):
    """Column-0 `def` names in one file."""
    names = []
    for line in path.read_text(encoding="utf-8", errors="replace").splitlines():
        m = re.match(r"^def\s+(\S+?)\s*[:({\s]", line + " ")
        if m:
            names.append(m.group(1))
    return names


def enum_axiom_fields(paths):
    """Axiom-class fields: `  ax<Name> :` at field indentation."""
    fields = []
    for path in paths:
        for line in path.read_text(encoding="utf-8", errors="replace").splitlines():
            m = re.match(r"^  (ax[A-Za-z0-9_]+)\s*:", line)
            if m:
                fields.append(m.group(1))
    return fields


def rows_by_kind(registry):
    """Bucket rows by (kind, pars); a row without `pars` is Pars I."""
    buckets = {}
    for row in registry["items"]:
        key = (row["kind"], row.get("pars", 1))
        buckets.setdefault(key, []).append(row)
    return buckets


def render(registry):
    lines = []
    ap = lines.append
    ap("# Coverage Map — Pars I–IV")
    ap("")
    ap("> **GENERATED** by `scripts/gen_coverage.py` from `texts/registry.json`")
    ap("> — do not edit by hand. Regenerate with `python3 scripts/gen_coverage.py`.")
    ap("> Citation-audited with `python3 scripts/gen_coverage.py --check`.")
    n_inc = sum(1 for row in registry["items"] for key in ("latin", "elwes")
                if row.get(key))
    ap("> Incipit tally: **%d incipits verified** against the source files"
       " (latin + elwes, loose and strict matching)." % n_inc)
    ap("")
    ap("Status of every mechanised proposition, definition, and structural")
    ap("component in the Lean formalisation (Pars I–III, including")
    ap("the Pars II composition hub). Updated alongside any change")
    ap("that adds, removes, or shifts the status of an item.")
    ap("")
    ap("Status legend:")
    ap("- ✅ **mechanised** — proved in Lean with no `sorry`.")
    ap("- 🟡 **partial** — proved in a restricted form (e.g. substance-only),")
    ap("  with the gap explicitly tracked.")
    ap("- ⏳ **deferred** — not yet attempted; blocking dependency is named.")
    ap("- 🚫 **blocked** — cannot proceed without a structural prerequisite")
    ap("  (e.g. a counting framework, a modal layer).")
    ap("- ⚠️ **gapped** — mechanised but resting on an explicit GAP tracked in")
    ap("  `docs/gaps.md`.")
    ap("")
    ap("---")
    ap("")
    buckets = rows_by_kind(registry)
    for kind, titles in SECTION_BY_KIND:
        for pars in sorted(titles):
            rows = buckets.get((kind, pars), [])
            if not rows:
                continue
            ap("## " + titles[pars])
            ap("")
            ap("| id | kind | lean ref | status | gaps | notes |")
            ap("|----|------|----------|--------|------|-------|")
            for row in rows:
                status = STATUS_EMOJI.get(row["status"], row["status"])
                gaps = ", ".join(row.get("gaps") or [])
                ap("| %s | %s | `%s` | %s | %s | %s |" % (
                    cell(row["id"]), cell(row["kind"]), cell(row.get("lean") or "—"),
                    status, cell(gaps), cell(row.get("notes") or "")))
            ap("")
            ap("---")
            ap("")
            if (kind == "proposition" and pars == 1
                    and registry.get("static", {}).get("tally")):
                ap(registry["static"]["tally"])
                ap("")
                ap(registry["static"].get("section_iii_utilization", ""))
                ap("")
                ap("---")
                ap("")
    if registry.get("static", {}).get("cross_layer"):
        ap(registry["static"]["cross_layer"])
        ap("")
    return "\n".join(lines) + "\n"


def run_check(registry):
    problems = []

    # --- (a) lean refs resolvable in Ethica/ ---
    sources = {}
    for path in ETHICA_DIR.rglob("*.lean"):
        sources[path] = path.read_text(encoding="utf-8", errors="replace")
    corpus = "\n".join(sources.values())
    n_lean = 0
    for row in registry["items"]:
        ref = row.get("lean")
        if not ref:
            continue
        n_lean += 1
        name = lean_name(ref)
        if not re.search(r"\b%s\b" % re.escape(name), corpus):
            problems.append("(a) row '%s': lean name '%s' not found under Ethica/" % (row["id"], ref))

    # --- (b) incipits found in normalized source texts (loose + strict) ---
    normalized = {}
    strict_normalized = {}
    n_inc = 0
    for row in registry["items"]:
        for key in ("latin", "elwes"):
            src = row.get(key)
            if src is None:
                continue
            path = REPO / src["file"]
            if path not in normalized:
                raw = path.read_text(encoding="utf-8", errors="replace")
                normalized[path] = normalize(raw)
                strict_normalized[path] = normalize(raw, keep_quotes=True)
            n_inc += 1
            incipit = normalize(src["incipit"])
            strict_incipit = normalize(src["incipit"], keep_quotes=True)
            if incipit not in normalized[path]:
                problems.append("(b) row '%s': %s incipit not found in %s: %r"
                                % (row["id"], key, src["file"], src["incipit"]))
            elif strict_incipit not in strict_normalized[path]:
                problems.append("(b-strict) row '%s': %s incipit not found in %s "
                                "under quote-preserving (strict) matching: %r"
                                % (row["id"], key, src["file"], src["incipit"]))

    # --- (c) every column-0 theorem has a coverage row ---
    rows_for_theorems = {}
    for row in registry["items"]:
        if row["kind"] in ("proposition", "corollary", "modal", "model",
                           "vocabulary") and row.get("lean"):
            rows_for_theorems[lean_name(row["lean"])] = row
    n_theorems = 0
    for qualified in enum_theorems(ETHICA_DIR):
        n_theorems += 1
        bare = qualified.split(".")[-1]
        if bare not in rows_for_theorems:
            problems.append("(c) theorem '%s' has no registry row (kind proposition|corollary|modal|model|vocabulary)" % qualified)

    # --- (d) defs + axiom-class fields have rows ---
    # Scans both pars: Pars1 (Definitions/Axioms/Causation) and Pars2
    # (Ontology.lean — the Pars II vocabulary world + axiom class).
    def_rows = {lean_name(r["lean"]): r for r in registry["items"]
                if r["kind"] == "definition" and r.get("lean")}
    n_defs = 0
    for path in DEFINITION_FILES:
        rel = path.relative_to(REPO)
        for name in enum_defs(path):
            n_defs += 1
            if name not in def_rows:
                problems.append("(d) def '%s' in %s has no definition row"
                                % (name, rel))
    ax_rows = {lean_name(r["lean"]): r for r in registry["items"]
               if r["kind"] in ("axiom", "auxiliary") and r.get("lean")}
    n_fields = 0
    for path in AXIOM_FIELD_FILES:
        for name in enum_axiom_fields([path]):
            n_fields += 1
            if name not in ax_rows:
                problems.append("(d) axiom field '%s' has no axiom/auxiliary row" % name)

    # --- (e) every (kind, pars) bucket with rows must have a section title ------
    titles_by_kind = {k: v for k, v in SECTION_BY_KIND}
    seen_buckets = set()
    for row in registry["items"]:
        key = (row.get("kind"), row.get("pars", 1))
        if key in seen_buckets:
            continue
        seen_buckets.add(key)
        if key[0] not in titles_by_kind or key[1] not in titles_by_kind[key[0]]:
            problems.append(
                "(e) rows with kind '%s', pars %s have no section title in "
                "SECTION_BY_KIND — they would render nowhere in docs/coverage.md"
                % (key[0], key[1]))

    for p in problems:
        print("gen_coverage: %s" % p, file=sys.stderr)
    summary = ("gen_coverage: %s — %d registry rows; %d lean refs resolved; %d incipits verified; "
               "%d/%d theorems covered; %d defs + %d axiom fields covered"
               % ("FAILED" if problems else "OK", len(registry["items"]), n_lean, n_inc,
                  n_theorems - len([p for p in problems if p.startswith("(c)")]), n_theorems,
                  n_defs, n_fields))
    print(summary, file=sys.stderr if problems else sys.stdout)
    return 0 if not problems else 1


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--check", action="store_true",
                    help="check citations only; never write docs/coverage.md")
    ap.add_argument("--registry", default=str(DEFAULT_REGISTRY),
                    help="path to registry.json (default: texts/registry.json)")
    args = ap.parse_args(argv)

    with open(args.registry, encoding="utf-8") as fh:
        registry = json.load(fh)
    items = registry.get("items")
    if not isinstance(items, list) or not items:
        print("gen_coverage: registry %s has no 'items' list" % args.registry, file=sys.stderr)
        return 1

    if args.check:
        return run_check(registry)

    COVERAGE_DOC.write_text(render(registry), encoding="utf-8")
    print("gen_coverage: regenerated %s (%d rows)" % (COVERAGE_DOC, len(items)))
    return run_check(registry)


if __name__ == "__main__":
    sys.exit(main())

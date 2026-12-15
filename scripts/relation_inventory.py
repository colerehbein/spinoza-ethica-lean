#!/usr/bin/env python3
"""Relation inventory — which relational Latin lemmas in the demonstratios
have no corresponding field in the Lean vocabulary?

WHY THIS EXISTS
    P3p6's demonstratio turns on `opponitur` ("is opposed to everything that
    can take away its existence"). There was no such field. The proof had
    nowhere to land, so the conclusion was assumed — and the assumption was
    booked as a priced §5 hypothesis, the project's standard move for a
    missing THEOREM. But a missing RELATION is a modelling task: a vocabulary
    row to add, not a hypothesis to sell.

    This script applies that test mechanically to Parts I-III so the
    miscategorisation cannot hide.

WHAT IT DOES
    1. Reads the class fields actually declared (EthicaWorld, CausalWorld,
       Pars2World, Pars3World and the axiom classes) straight out of the
       .lean sources — the field list is never hard-coded.
    2. Splits each Part's text at the PROPOSITIO markers.
    3. For a curated lemma table (Latin relational words, each with the
       field that should realise it), reports which propositions use the
       lemma and whether that field exists.

READ-ONLY. Exits 0 always — this is an analysis, not a gate.

Usage:
    python3 scripts/relation_inventory.py            # report
    python3 scripts/relation_inventory.py --json     # machine output
    python3 scripts/relation_inventory.py --holes    # only no-field lemmas
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TEXTS = ROOT / "texts"

ROMAN = {"I": 1, "V": 5, "X": 10, "L": 50, "C": 100}

SOURCE_FILES = [
    "Ethica/Pars1/Definitions.lean",
    "Ethica/Pars1/Causation.lean",
    "Ethica/Pars2/Ontology.lean",
    "Ethica/Pars3/Definitions.lean",
    "Ethica/Pars4/Definitions.lean",
]

# (display name, regex over the Latin text, expected field or None, note)
LEMMAS = [
    # ---- Part I ----
    ("exprimit (relational)", r"exprimit|exprimunt|exprimi", "exprimit",
     "ADDED (D20): `exprimit : Thing → Thing → Prop` at the Part I layer; "
     "1p25c mechanised as prop_25c_modiExprimunt, P3p6 steps 1-2 restated "
     "on the relation (unary exprimitPotentiam kept as its power shadow, "
     "expressesEternalEssence kept unary for Def. VI)"),
    ("determinatur", r"determinat|determinatur|determinantur", "determinat",
     "field exists ONLY on Pars3World: Parts I-II have no determination "
     "relation (1p28 rides Cause)"),
    ("modi sunt / modificat", r"\bmodi sunt\b|\bmodus est\b|modificat", "Mode",
     "Mode is unary; 'mode of' not statable"),
    ("conveniunt", r"conveniunt|convenire|convenit", "sameNature",
     "sameNature is substance-only"),
    ("comprehendit", r"comprehendit|comprehendunt|comprehendi", "objContinetur",
     "CLOSED — HOMED, NOT a relation of its own (D26). *Comprehendere* is the register's "
     "CONTAINMENT vocabulary; the five counted blocks and the wider stem (also "
     "comprehendere 1p30, comprehendet 2p40s, comprehenderem 3p59) are homed by existing "
     "fields, domain by domain: 1p30's own demonstratio paraphrases it with 'id quod in "
     "intellectu objective continetur' -> objContinetur (the A6 field; 2p4's 'intellectus "
     "infinitus ... comprehendit' cites 1p30); 1p8s 'in alio comprehenditur' -> "
     "inAnother/conceivedThroughAnother (Mode, Def. V's own words); 1p35 'in ejus essentia "
     "... comprehendi' and 2p8 'in Dei attributis comprehenduntur' -> InGod; 2p7s 'sub hoc "
     "iam sub illo attributo comprehenditur' and 2p40s 'sub uno attributo comprehendet' -> "
     "Attribute; 2p8 'in Dei infinita idea comprehendebantur/comprehendi' -> ideaOf; 2p8s "
     "'in circuli idea comprehenditur' -> objContinetur. 3p59's 'una comprehenderem' is "
     "meta-linguistic (the writer including conatus under one name) — false positive"),
    # ---- Part II ----
    ("refertur ad", r"refertur|referuntur|refertur", "refertur",
     "ADDED (D24): `refertur : Thing \u2192 Thing \u2192 Prop` at the base layer; "
     "2p32 mechanised as prop_232_omnesIdeaeVerae, witnessed (inhabited) on "
     "Models/ReferturWitness.lean. The quatenus RESPECT remains unstatable "
     "(GAP-18(b) stays open)"),
    ("individuat", r"individu", "ax46_ideaIndividuatur",
     "CLOSED (D25): the regex matches the NOUN individu- (individuum/"
     "individua, the composite individual), NOT a verb 'individuat' — no "
     "relation is posited; encoded as the one-idea-per-ideatum PRINCIPLE "
     "field A46 `Pars2Individuation.ax46_ideaIndividuatur` (anchored 2p4/2p8s, "
     "witnessed on Models/IndividuationWitness.lean)"),
    ("convenire (A6)", r"conveni|convenit", "objContinetur",
     "substituted: objContinetur <-> ideaOf, so bench witnesses are Iff.rfl"),
    # ---- Part III ----
    ("conatur / conatus", r"conatur|conatus", "conatus", ""),
    ("perseverare", r"perseverare|perseveret", "conatus",
     "CLOSED — HOMED in `conatus` (D26). 'in suo esse perseverare' is the CONTENT CLAUSE of "
     "the conatus relation, not a second relation: P3p6's sentence is `conatus`'s own anchor "
     "and its doc discloses the clause is carried by the name. `in suo esse` names the "
     "thing's own being — essences are not Things, so there is no object slot a binary field "
     "could fill. The narrow regex counts the III infinitive (6 blocks); the STEM `persever-` "
     "also occurs at 3p57 and 3p59 ('perseverandi'), and in I/II at 1p24c ('in existendo "
     "perseverent') and 2p45s ('in existendo perseverat') — ordinary persistence/remaining "
     "(duration, GAP-25 family), disclosed at row 1p24c"),
    ("opponitur", r"opponitur|opponi", "opponitur",
     "P3p6 step 4 — ADDED in e9458c5; still asserted by the demonstratio, "
     "not derived from anything"),
    ("juvat / coercet", r"juvat|coerct|coercet", "augetPotentiam",
     "RESOLVED by D19: synonym-pair restating auget/minuit; P3p11 uses both "
     "pairs of the same event"),
    ("aversatur", r"aversatur|aversatione", "aversatur",
     "CLOSED — ADDED (D26): `aversatur : Thing → Thing → Prop` in `Pars2World` "
     "(Pars II–III: 0 occurrences in Pars I; the rule is 'a word occurring in EVERY Part gets "
     "the base layer' — the earlier 'more than one Part' rule was a misstatement, corrected in D26), "
     "vocabulary, no constraint; exact form aversatur in 3 blocks (2p48s, 3p13c, 3p35s), wider stem "
     "aversetur/aversabimur/aversari/aversamur at 3p15s/3p29/3p29s/3p31s/3p39s (same relation, no extra hole); "
     "the noun's definition stands in AFFECTUUM DEFINITIONES IX "
     "(`Aversio est tristitia concomitante idea alicujus rei quæ per accidens causa est "
     "tristitiæ`), distinct from odium (def. VII) — not a synonym of `Odium`. "
     "3p13c mechanised as `prop_313c_mensAversatur` — PACKAGING (near-trivial, per TRANSPARENCY rule 8), "
     "with `haversio` disclosed as strictly stronger than needed (yields `aversatur m x` for any x given "
     "any excluder y and recall-conatus k, regardless of `minuitPotentiam`); inhabited + fired non-vacuously in "
     "`Ethica/Pars3/Models/AversioWitness.lean`"),
    ("afficitur", r"afficitur|affici", "afficitur", ""),
    ("oritur", r"oritur|oriuntur", "oriturEx", ""),
    ("destruit", r"destruit|destruere|destrui", "destruit", ""),
    ("transit", r"transit|transire", "transitioAdMajoremPerfectionem", ""),
    ("auget / minuit", r"auget|minuit|augeri|minui", "augetPotentiam", ""),
    ("involvit", r"involvit|involvunt|involvere", "involvitEssentiamDei",
     "PARTIAL: only the essence/affirmation special cases exist, no "
     "general involvement relation"),
    ("sequitur", r"sequitur|sequuntur|sequi", "sequiturExIdea", ""),
    ("intelligitur", r"intelligitur|intelligi|intelliguntur",
     "intelligibleThrough", ""),
    ("in se est", r"\bin se (est|sit)\b", "inItself", ""),
    ("per se concipitur", r"per se (concipi|concept)", "perSeConceived", ""),
    ("in alio", r"\bin alio\b", "inAnother", ""),
]

PART_FILES = [("I", "ethica1_la.txt"), ("II", "ethica2_la.txt"),
              ("III", "ethica3_la.txt")]


def roman_to_int(s: str) -> int:
    total, prev = 0, 0
    for ch in reversed(s):
        v = ROMAN[ch]
        total += -v if v < prev else v
        prev = max(prev, v)
    return total


def declared_fields() -> set[str]:
    """Every field name declared in the model classes, read from the sources."""
    fields: set[str] = set()
    field_re = re.compile(r"^\s{2,4}([a-zA-Z][a-zA-Z0-9_]*)\s*:", re.MULTILINE)
    def_re = re.compile(r"^def\s+([a-zA-Z][a-zA-Z0-9_]*)", re.MULTILINE)
    for rel in SOURCE_FILES:
        p = ROOT / rel
        if not p.exists():
            continue
        src = p.read_text(encoding="utf-8", errors="ignore")
        fields.update(field_re.findall(src))
        fields.update(def_re.findall(src))
    return fields


def proposition_blocks(part_file: str) -> dict[int, str]:
    txt = (TEXTS / part_file).read_text(encoding="utf-8", errors="ignore")
    marks = list(re.finditer(r"PROPOSITIO\s+([IVXLC]+)\s*:", txt))
    out: dict[int, str] = {}
    for i, m in enumerate(marks):
        start = m.end()
        stop = marks[i + 1].start() if i + 1 < len(marks) else len(txt)
        out[roman_to_int(m.group(1))] = txt[start:stop]
    return out


def main() -> int:
    want_json = "--json" in sys.argv
    only_holes = "--holes" in sys.argv
    fields = declared_fields()
    blocks = {part: proposition_blocks(f) for part, f in PART_FILES}

    report = []
    for name, pat, expected, note in LEMMAS:
        hits: dict[str, list[int]] = {}
        rx = re.compile(pat)
        for part, bl in blocks.items():
            ns = [n for n, body in sorted(bl.items()) if rx.search(body)]
            if ns:
                hits[part] = ns
        flat = [n for part in hits for n in hits[part]]
        has_field = (expected in fields) if expected else False
        report.append({
            "lemma": name,
            "field_expected": expected,
            "field_declared": has_field,
            "hole": not has_field,
            "partial": bool(has_field and note.startswith("PARTIAL")
                            or (has_field and "ONLY" in note.upper())),
            "count": len(flat),
            "by_part": hits,
            "note": note,
        })

    holes = [r for r in report if r["hole"]]
    if want_json:
        print(json.dumps({"fields": sorted(fields),
                          "lemmas": report,
                          "hole_count": len(holes)}, indent=2))
        return 0

    shown = holes if only_holes else report
    print(f"declared fields discovered: {len(fields)}")
    print(f"lemmas checked: {len(report)}   without a realising field: {len(holes)}")
    print()
    print(f"{'lemma':<28} {'n':>3} {'field?':<8} parts")
    print("-" * 88)
    for r in shown:
        parts = ", ".join(f"{p}:{len(ns)}" for p, ns in sorted(r["by_part"].items()))
        print(f"{r['lemma']:<28} {r['count']:>3} "
              f"{'YES' if r['field_declared'] else '** NO **':<8} {parts}")
        if r["hole"] and r["note"]:
            print(f"{'':<28} {r['note']}")
    print()
    worst = sorted(holes, key=lambda r: -r["count"])[:4]
    print("largest holes by reach:")
    for r in worst:
        print(f"  {r['count']:>3} props — {r['lemma']}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

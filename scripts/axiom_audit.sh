#!/usr/bin/env bash
# Axiom audit — Spinoza's *Ethica* in Lean 4.
#
# Enumerates every `theorem` declared in Ethica/ (resolving namespaces to
# fully-qualified names), runs `#print axioms` on each via `lake env lean`,
# regenerates docs/axiom-audit.md (whole file, every run — never append), and
# checks the axiom sets:
#   * every theorem may depend only on {propext, Classical.choice, Quot.sound};
#   * `sorryAx` is tolerated ONLY when the theorem's name appears in
#     docs/gaps.md (the declared-GAP escape hatch).
#
# Usage: scripts/axiom_audit.sh [--check]
#   default   : regenerate docs/axiom-audit.md, then run the checks.
#   --check   : same pipeline + checks, but only prints a terse verdict
#               (the audit document is still regenerated, never appended to).
#
# Environment overrides (used by the negative/self tests, never by CI):
#   AXIOM_AUDIT_PRINT_FILE : read precomputed `#print axioms` output from this
#                            file instead of invoking lake/lean.
#   AXIOM_AUDIT_DOC        : destination of the audit markdown (default
#                            docs/axiom-audit.md).

set -u

WHITELIST="propext Classical.choice Quot.sound"

fail() { echo "axiom_audit: $*" >&2; exit 1; }

repo_root() {
  local script_dir
  script_dir="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
  cd "$script_dir/.." || fail "cannot cd to repository root"
}

repo_root
[ -d Ethica/ ] || fail "Ethica/ missing (run from the repository root)"

DOC="${AXIOM_AUDIT_DOC:-docs/axiom-audit.md}"

# --- 1. Enumerate theorem names --------------------------------------------
# Every `theorem` declaration in this repo starts at column 0 (docstring prose
# mentioning the word is indented or inside comments), so a column-0 anchor is
# exact. Namespaces are tracked with a stack so the bare name becomes a fully
# qualified one; `section` ends are distinguished from `namespace` ends by
# matching the innermost stack entry.
enum_theorems() {
  find Ethica -name '*.lean' -type f | sort | while IFS= read -r f; do
    awk -v file="$f" '
      /^namespace[[:space:]]+[A-Za-z0-9_.]+/ { ns[++depth] = $2; next }
      /^section[[:space:]]+[A-Za-z0-9_.'"'"']+[^[:alnum:]_.]/ { sec[++sdepth] = $2; next }
      /^section[[:space:]]+[A-Za-z0-9_.]+[[:space:]]*$/ { sec[++sdepth] = $2; next }
      /^end([[:space:]]|$)/ {
        nm = ""
        if (NF >= 2) nm = $2
        if (sdepth > 0 && sec[sdepth] == nm) { sdepth-- }
        else if (depth > 0 && (nm == "" || ns[depth] == nm)) { depth-- }
        else if (depth > 0 && nm != "") { depth-- }
        next
      }
      /^theorem[[:space:]]/ {
        n = $2
        pfx = ""
        for (i = 1; i <= depth; i++) pfx = pfx ns[i] "."
        print pfx n
      }
    ' "$f"
  done | sort -u
}

THEOREMS="$(enum_theorems)"
if [ -z "$THEOREMS" ]; then
  fail "theorem enumeration found nothing — Ethica/ is missing or the pattern broke"
fi

# --- 2. Generate + run the `#print axioms` probe -----------------------------
print_output=""
if [ -n "${AXIOM_AUDIT_PRINT_FILE:-}" ]; then
  # Self-test path: caller supplies synthetic output; no lake/lean involved.
  print_output="$(cat "$AXIOM_AUDIT_PRINT_FILE")" || fail "cannot read $AXIOM_AUDIT_PRINT_FILE"
else
  SCRATCH_DIR="$(mktemp -d "${TMPDIR:-/tmp}/axiom_audit.XXXXXX")" || fail "mktemp failed"
  SCRATCH="$SCRATCH_DIR/AxiomAuditProbe.lean"
  trap 'rm -rf "${SCRATCH_DIR:-}" "$WORK_DIR"' EXIT
  {
    echo "import Ethica"
    # The enumeration yields fully-qualified names, so no `open` needed; each
    # line below fails as "unknown identifier" if a name did not resolve.
    while IFS= read -r t; do
      echo "#print axioms $t"
    done <<EOF2
$THEOREMS
EOF2
  } > "$SCRATCH"

  print_output="$(lake env lean "$SCRATCH" 2>"$SCRATCH_DIR/err.txt")"
  lean_status=$?
  if [ $lean_status -ne 0 ]; then
    echo "axiom_audit: lean probe failed (exit $lean_status) — a theorem name likely did not resolve:" >&2
    cat "$SCRATCH_DIR/err.txt" >&2
    echo "axiom_audit: enumerated names were:" >&2
    echo "$THEOREMS" >&2
    exit 1
  fi
fi

# --- 3. Parse `#print axioms` output ----------------------------------------
# Recognised line shapes (Lean 4.13):
#   'Ethica.Pars1.Causation.sameNature_symm' depends on axioms: [propext, Classical.choice]
#   'foo' depends on axioms: []
#   'foo' does not depend on any axioms
WORK_DIR="$(mktemp -d "${TMPDIR:-/tmp}/axiom_audit_work.XXXXXX")" || fail "mktemp failed"
PARSED="$WORK_DIR/parsed.tsv"
: > "$PARSED"
PARSE_ERR=0
while IFS= read -r line; do
  [ -n "$line" ] || continue
  name="$(printf '%s' "$line" | sed -n "s/^'\([^']*\)'.*/\1/p")"
  if [ -z "$name" ]; then
    echo "axiom_audit: unparsable probe line: $line" >&2
    PARSE_ERR=1
    continue
  fi
  if printf '%s' "$line" | grep -q 'does not depend on any axioms'; then
    axioms=""
  else
    axioms="$(printf '%s' "$line" | sed -n 's/.*depends on axioms: \[\(.*\)\]$/\1/p')"
    if [ -z "$axioms" ] && ! printf '%s' "$line" | grep -q 'depends on axioms: \[\]'; then
      echo "axiom_audit: unparsable probe line: $line" >&2
      PARSE_ERR=1
      continue
    fi
  fi
  printf '%s\t%s\n' "$name" "$axioms" >> "$PARSED"
done <<EOF3
$print_output
EOF3
[ $PARSE_ERR -eq 0 ] || exit 1

# Cross-check: every enumerated theorem must have produced exactly one line.
while IFS= read -r t; do
  count=$(awk -F'\t' -v n="$t" '$1 == n' "$PARSED" | wc -l | tr -d ' ')
  if [ "$count" -ne 1 ]; then
    fail "theorem '$t': $count probe results (expected 1) — enumeration or probe output is wrong"
  fi
done <<EOF4
$THEOREMS
EOF4

# --- 4. Regenerate docs/axiom-audit.md (whole file) --------------------------
{
  echo "# Axiom audit — Spinoza's *Ethica* in Lean 4"
  echo
  echo "Auto-generated by \`scripts/axiom_audit.sh\` on $(date -u +%Y-%m-%d)."
  echo "Do not edit by hand — regenerate with \`scripts/axiom_audit.sh\`."
  echo
  echo "Whitelist: \`propext\`, \`Classical.choice\`, \`Quot.sound\`."
  echo "\`sorryAx\` is permitted only for theorems registered in \`docs/gaps.md\`."
  echo
  echo "| Theorem | Depends on axioms |"
  echo "| --- | --- |"
  while IFS="$(printf '\t')" read -r name axioms; do
    if [ -z "$axioms" ]; then
      row_axioms="(none)"
    else
      row_axioms="$axioms"
    fi
    printf '| `%s` | %s |\n' "$name" "$row_axioms"
  done < "$PARSED"
} > "$DOC"

# --- 5. Checks ---------------------------------------------------------------
violations=0
note_violation() { echo "axiom_audit: VIOLATION — $*" >&2; violations=$((violations + 1)); }

while IFS="$(printf '\t')" read -r name axioms; do
  if [ -z "$axioms" ]; then
    continue   # axiom-free: always acceptable
  fi
  IFS=', ' read -r -a ax_list <<EOF5
$axioms
EOF5
  for ax in "${ax_list[@]}"; do
    [ -n "$ax" ] || continue
    ok=0
    for w in $WHITELIST; do
      if [ "$ax" = "$w" ]; then ok=1; break; fi
    done
    if [ $ok -eq 0 ]; then
      if [ "$ax" = "sorryAx" ]; then
        # docs/gaps.md registers bare (short) names; accept either the
        # fully-qualified name or its final component.
        short="${name##*.}"
        if grep -q -w -e "$name" -e "$short" docs/gaps.md 2>/dev/null; then
          : # declared GAP: escape hatch honoured
        else
          note_violation "theorem '$name' depends on sorryAx but '$name' is not mentioned in docs/gaps.md (undeclared gap)"
        fi
      else
        note_violation "theorem '$name' depends on non-whitelisted axiom '$ax'"
      fi
    fi
  done
done < "$PARSED"

if [ $violations -gt 0 ]; then
  echo "axiom_audit: FAILED — $violations violation(s); see docs/axiom-audit.md (regenerated)" >&2
  exit 1
fi

# --- 6. Report ---------------------------------------------------------------
n_theorems="$(printf '%s\n' "$THEOREMS" | wc -l | tr -d ' ')"
if [ "${1:-}" = "--check" ]; then
  echo "axiom_audit: OK — $n_theorems theorems, all within the axiom whitelist (docs/axiom-audit.md regenerated)"
else
  echo "axiom_audit: OK — $n_theorems theorems audited; docs/axiom-audit.md regenerated"
fi
exit 0

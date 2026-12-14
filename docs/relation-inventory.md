# Relation inventory — relational words in the demonstratios with no matching field

**Compiled**: 2026-12-14 · **Revised same day**: the first pass counted 16, which
was wrong — `exprimit` had been listed three times under three names. The script
deduplicated it. Corrected count below, with the categories kept separate
because they are not the same kind of defect.
**Reproduce**: `python3 scripts/relation_inventory.py` (read-only; `--json`, `--holes`)

## Why this exists

P3p6's demonstratio turns on **`opponitur`** — *"sed contra ei omni quod
ejusdem existentiam potest tollere, **opponitur**"*. There was no such field.
The proof had nowhere to land, so the conclusion was assumed, and the
assumption was booked as a priced §5 hypothesis — the project's standard move
for a missing **theorem**. But this was a missing **relation**: a modelling
task, a vocabulary row to add.

That miscategorisation could hide anywhere, so it was tested mechanically
across all three Parts by comparing the demonstratios' relational lemmas
against the fields actually declared in the model classes (148 fields, read
from the `.lean` sources, never hard-coded).

## Category A — lemmas with no matching field (8 identified · 3 closed · **5 open**)

Status as of `82b7030` + this commit: `juvat / coercet` closed by owner
ruling D19 (synonym-pair); `opponitur` added in `e9458c5` (still asserted by the
demonstratio rather than derived); **`exprimit` closed by D20** — the relation
`exprimit : Thing → Thing → Prop` is now an `EthicaWorld` field (row
`ont-exprimit`), 1p25c is mechanised as `prop_25c_modiExprimunt`, and P3p6's
steps 1–2 are restated on it (its two remaining bridges are priced at GAP-48,
not left as a hole). The five open items follow.

| lemma | propositions | assessment |
|---|---|---|
| `refertur ad` | **16** (II:8, III:8) | The *quatenus* machinery — every "referred to God insofar as…" step. Known as GAP-18(b) and priced per theorem: a relation booked as an axiom. |
| `juvat / coercet` | **16** (III) | *"auget vel minuit, juvat vel coercet"* — four verbs, two encoded. **RESOLVED by owner ruling D19: synonym-pair**, on the evidence that P3p11's sentence uses both pairs of the same event on both sides. No theorem changes. |
| `individuat` | 11 (I:1, II:8, III:2) | GAP-34's core: ideas individuated by their ideata. |
| `perseverare` | 6 (III) | The *object* of conatus; `in suo esse` — "in its being" — unrepresented. |
| `comprehendit` | 5 (I:2, II:3) | 2p4/2p7/2p8's "comprehends"; probably conflated with `ideaOf`. |
| `opponitur` | 4 (III) | The original finding. **Added** in `e9458c5` (`opponitur : Thing → Thing → Prop`). Still *asserted*, not derived — the demonstratio asserts the opposition rather than proving it. |
| `exprimit` | **19** (I:12, II:5, III:2) | **CLOSED (D20).** Added as `exprimit : Thing → Thing → Prop`; 1p25c mechanised; P3p6 steps 1–2 restated and its `exprimitPotentiam` premise derived. No model exercises it (empty everywhere, disclosed) — the hole is the vocabulary, and the vocabulary now exists. |
| `aversatur` | 3 (II:1, III:2) | *"mens ea imaginari aversatur"* — a distinct attitude, unrepresented. |

## Category B — field exists but is a substitute or a unary shadow (4 lemmas)

| lemma | propositions | what stands in | assessment |
|---|---|---|---|
| `convenire` (A6 agreement) | 11 | `objContinetur ↔ ideaOf` | Agreement is **defined** as the same proposition as `ideaOf`, which is why the A45 bench witnesses discharge by `Iff.rfl` and the reviewer warned they cannot be cited as evidence for the strong reading. A substitution wearing a relation's clothes. |
| `modi sunt` / `modificat` | 12 | `Mode x` (unary: `inAnother ∧ conceivedThroughAnother`) | "x is a mode **of** y" is not statable. Same 1p25c sentence as `exprimit`. |
| `conveniunt` | 10 | `sameNature` (substance-only) | Inter-mode "agreement" unavailable for Def. II's bodily examples. |
| `hasAttribute` | — | **never added** (0 hits) | `Definitions.lean`'s own doc promises it: *"a separate `hasAttribute` relation will be added at the modal layer."* It never was; GAP-16 inherits the debt. |

## Category C — field exists, but only on a narrower layer (2 lemmas)

| lemma | propositions | where the field lives | assessment |
|---|---|---|---|
| `determinatur` | **29** (I:9, II:10, III:10) | `determinat` on `Pars3World` only | Parts I and II have **no determination relation** — 1p28, the determination linchpin, rides `Cause` instead. If determination ≠ causation, 19 propositions are under-encoded. **Unresolved.** |
| `involvit` | **43** (I:8, II:24, III:11) | `involvitEssentiamDei`, `involvitAffirmationem` — special cases only | No general involvement relation, though 43 propositions use "involves". |

## What is clean

`sequitur` (65 propositions), `afficitur` (42), `intelligitur` (26),
`oritur` (22), `destruit` (17), `conatur` (30), `transiens` (6),
`in se est`, `per se concipitur`, `in alio` — all realised. The primitive
layer is sound; the defects concentrate in the derived relational vocabulary,
which is exactly where a formalization is most likely to put a word in place
of a structure.

## Corrective rule (now standing)

> Before pricing a demonstratio leap as a §5 hypothesis, inventory the
> demonstratio's relational vocabulary term by term against the class fields.
> A term with **no field** is a vocabulary row to add — a modelling task.
> Only a term **with** a field but **no derivable step** is a genuine priced
> assumption.

## Next actions, ordered

1. ~~**`exprimit` as a relation**~~ — **DONE (D20)**:
   `exprimit : Thing → Thing → Prop` at the Part I layer, with
   `expressesEternalEssence` kept as the Def. VI attribute abbreviation and
   `exprimitPotentiam` kept as the unary power shadow. 1p25c mechanised
   (`prop_25c_modiExprimunt`); P3p6's steps 1–2 restated on the relation,
   with `exprimitPotentiam x` now derived. Remaining: the two bridges are
   §5 hypotheses (GAP-48) until a divine-power term or `hasAttribute`
   typing exists.
2. **`refertur ad`** — the quatenus machinery (16 propositions). The single
   biggest conceptual hole in Part II; converts GAP-18(b) from "priced per
   theorem" to a relation with one home.
3. **`determinatur` for Parts I–II** (19 propositions) — either promote
   `determinat` from Pars3 to a shared layer, or rule that determination *is*
   causation and record the synonymy.
4. `individuat` (11) — GAP-34's core; the largest remaining modelling job.
5. Small: `perseverare`, `comprehendit`, `aversatur`, `hasAttribute`.

## Honest note

The first version of this document said sixteen holes. The script, written
afterwards to make the audit reproducible, found eight — because the first
pass had listed `exprimit` three times under three names, and counted fields
that exist on narrower layers or as unary substitutes. The correction is
recorded here rather than silently folded in: a count that cannot be
re-derived is not a finding.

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
against the fields actually declared in the model classes (151 fields, read
from the `.lean` sources, never hard-coded).

## Category A — lemmas with no matching field (8 identified · 7 closed · **1 open**)

Status as of `82b7030` + this commit: `juvat / coercet` closed by owner
ruling D19 (synonym-pair); `opponitur` added in `e9458c5` (still asserted by the
demonstratio rather than derived); **`exprimit` closed by D20** — the relation
`exprimit : Thing → Thing → Prop` is now an `EthicaWorld` field (row
`ont-exprimit`), 1p25c is mechanised as `prop_25c_modiExprimunt`, P3p6's
steps 1–2 are restated on it (its two remaining bridges are priced at GAP-48,
not left as a hole), and — since the `eafd37c` review — it is the one
CLOSED relation that is also **witnessed**: every other instance still reads
`False`, but `Ethica/Pars1/Models/ExpressionWitness.lean` +
`Ethica/Pars3/Models/ExpressionWitness.lean` give a world where `exprimit`
is inhabited, `hmodiExprimit` is discharged with a real mode, and `prop_36`
fires with an inhabited conclusion (rows `cm1p25c_*`, `cm3p6_witness`).
That is now the standing bar for any relation this inventory adds —
GAP-46's new process rule. **`refertur ad` closed by D24** — the relation
`refertur : Thing → Thing → Prop` is now an `EthicaWorld` field (row
`ont-refertur`), 2p32 is mechanised as `prop_232_omnesIdeaeVerae`, and
`Ethica/Pars2/Models/ReferturWitness.lean` makes the relation INHABITED
with both of 2p32's §5 hypotheses discharged and its conclusion inhabited
(rows `cm2p32_*`); the quatenus *respect* is disclosed as unstatable and
the GAP-18(b) sites were re-attempted with no simplification (GAP-18's M3
note). **`individuat` closed by D25 — AND THE ENTRY NAME WAS WRONG**: the
Latin has no verb *individuat*; the regex matched the noun *individuum /
individua* (the composite individual). No relation is invented. The
one-idea-per-ideatum **principle** is now the Section III field A46
`Pars2Individuation.ax46_ideaIndividuatur` (row `aux46`), anchored in 2p4's
*"unica tantum esse potest"* and 2p8s's *"a reliquis reliquorum
rectangulorum ideis distinguantur"*, and witnessed in
`Ethica/Pars2/Models/IndividuationWitness.lean` (rows `cm2p4_*`); 2p4's
`hideaObj` is gone. The four open items follow.

| lemma | propositions | assessment |
|---|---|---|
| `refertur ad` | **16** (II:8, III:8) | The *quatenus* machinery — every "referred to God insofar as…" step. **CLOSED (D24), and WITNESSED.** Added as `refertur : Thing → Thing → Prop` at the base layer (row `ont-refertur`; occurs in Pars I's 1p31 too), subject-first, reading (A): "referred to God" = in God (2p32's demonstratio substitutes *quæ in Deo sunt*). 2p32 mechanised (`prop_232_omnesIdeaeVerae`), with `hrefertur` (refertur → in-God) and `hveritas` (agreement → `Vera`, a new Pars II truth predicate, row `ont2-Vera`) priced as §5 hypotheses; `Ethica/Pars2/Models/ReferturWitness.lean` makes it inhabited and fires 2p32. Disclosed: the quatenus *respect* (2p11c, 2p43) and "eodem modo" (2p20/2p22/2p43) are not expressible in a binary relation — GAP-18(b) itself stays open; the GAP-18(b) sites re-attempted unchanged. |
| `juvat / coercet` | **16** (III) | *"auget vel minuit, juvat vel coercet"* — four verbs, two encoded. **RESOLVED by owner ruling D19: synonym-pair**, on the evidence that P3p11's sentence uses both pairs of the same event on both sides. No theorem changes. |
| `individuat` | 11 (I:1, II:8, III:2) | **CLOSED (D25), and WITNESSED.** The 11 hits are the NOUN *individuum / individua* (not a verb, not a relation — no "x individuates y" occurs). Encoded as the one-idea-per-ideatum **principle** A46 `Pars2Individuation.ax46_ideaIndividuatur` (row `aux46`; anchored 2p4/2p8s), not a relation and not a def over `ideaOf`; `Ethica/Pars2/Models/IndividuationWitness.lean` makes it inhabited with two distinct ideas of two distinct ideata and fires 2p4. 2p4 loses `hideaObj`. |
| `perseverare` | 6 (III) | **CLOSED (D26) — HOMED in `conatus`.** *"In suo esse perseverare"* is the CONTENT CLAUSE of `conatus c x` (row `ont3-conatus`), not a second relation: P3p6's *"Unaquæque res quantum in se est, in suo esse perseverare conatur"* is that field's own anchor sentence, and the field doc already disclosed that the *perseverare* content is carried by the name. There is no object slot a binary field could fill — *in suo esse* names the thing's own being, and essences are not Things in this universe (GAP-30's machinery note). The stem `persever-` occurs more widely than the regex's 6 blocks: 3p57 *"conatus in suo esse perseverandi"* (same clause), 3p59's affect-def. VI expl. *"perseverandi in ipsius præsentia"* (the lover's remaining in the beloved's presence), and in Parts I–II 1p24c *"ut in existendo perseverent"* and 2p45s *"vis tamen qua unaquæque in existendo perseverat"* — persistence in existing, i.e. duration, which the register does not encode as a temporal predicate (GAP-25 family; disclosed at row 1p24c) and which is not a relation. No field added; script expects `conatus`. |
| `comprehendit` | 5 (I:2, II:3) | **CLOSED (D26) — HOMED, not a relation of its own.** *Comprehendere* is the register's CONTAINMENT vocabulary and already has fields, domain by domain. The stem's occurrences (read off `texts/ethica{1,2,3}_la.txt`, not the regex's 5 blocks): 1p8s *"earum tamen essentia ita **in alio comprehenditur** ut per idem concipi possint"* → `inAnother` + `conceivedThroughAnother` (Mode; Def. V's own words *"id quod in alio est, per quod etiam concipitur"*); 1p30 *"Intellectus actu finitus aut actu infinitus Dei attributa Deique affectiones **comprehendere** debet et nihil aliud"* → `objContinetur`, and the demonstratio itself supplies the substitution: *"id quod **in intellectu objective continetur**, debet necessario in natura dari"*; 1p35d *"id … **in ejus essentia** ita debet **comprehendi** ut ex ea necessario sequatur"* → `InGod` (essence-vs-God disclosed: essences are not Things, GAP-30); 2p4d *"Intellectus infinitus nihil præter Dei attributa ejusque affectiones **comprehendit** (per propositionem 30 partis I)"* → `objContinetur` (the cited 1p30); 2p7s *"quæ jam sub hoc jam sub illo attributo **comprehenditur**"* → `Attribute`; 2p8 *"ita debent **comprehendi in Dei infinita idea**"* → `ideaOf` (row 2p8's idea half), *"in Dei attributis **comprehenduntur**"* → `InGod` (row 2p8's thing half), "2p8s *in circuli idea comprehenditur*" → `objContinetur` (quoted row 2p8n); 2p40s *"quasi sub uno attributo **comprehendet**"* → `Attribute` (quoted row 2p40n); **3p59** (affect def. I expl.) *"omnes humanæ naturæ conatus … una **comprehenderem**"* — meta-linguistic (the writer including the conatus under one name), no relation at all: false positive. No field added; the one Lean change is the 1p30 doc comment, which had claimed the register had "no comprehension predicate" — stale since `objContinetur` (D17/A45). `scripts/relation_inventory.py`: expected field `objContinetur`. |
| `opponitur` | 4 (III) | The original finding. **Added** in `e9458c5` (`opponitur : Thing → Thing → Prop`). Still *asserted*, not derived — the demonstratio asserts the opposition rather than proving it. |
| `exprimit` | **19** (I:12, II:5, III:2) | **CLOSED (D20), and WITNESSED.** Added as `exprimit : Thing → Thing → Prop`; 1p25c mechanised (PACKAGING row — the classification conjunct is 1p25's); P3p6 steps 1–2 restated, its `exprimitPotentiam` premise derived, and its `g` now constrained to God (`hg : IsGod g`). Every non-witness instance still reads `False`, but the expression witness world makes the relation INHABITED and discharges both consuming hypotheses non-vacuously (`cm1p25c_*`, `cm3p6_witness`). Disclosed there: one attribute only, and the divine-power/essence bridges are satisfied by construction, not by content. |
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
   typing exists. **Witness shipped** (the rule in Category A above):
   `Ethica/Pars1/Models/ExpressionWitness.lean` and
   `Ethica/Pars3/Models/ExpressionWitness.lean` — `exprimit` inhabited,
   `hmodiExprimit` and `hexprAttributi` discharged non-vacuously, and
   `prop_36` firing with an inhabited conclusion. Def. VI's essence leg
   is consumed at the step-2 bridge, not housed (D21: it would need an
   essence-as-Thing layer).
2. ~~**`refertur ad`** — the quatenus machinery (16 propositions)~~ —
   **DONE (D24)**: `refertur : Thing → Thing → Prop` at the base layer,
   row `ont-refertur`, 2p32 mechanised (`prop_232_omnesIdeaeVerae`, row
   2p32), witnessed (inhabited) in `Ethica/Pars2/Models/ReferturWitness.lean`.
   What remains is GAP-18(b)'s own residue: the quatenus *respect* (a
   third parameter) and the "eodem modo" manner-comparison — unstatable
   in a binary relation (GAP-18's M3 note).
3. **`determinatur` for Parts I–II** (19 propositions) — either promote
   `determinat` from Pars3 to a shared layer, or rule that determination *is*
   causation and record the synonymy.
4. ~~`individuat` (11) — GAP-34's core~~ — **DONE (D25)**: the entry was
   a mislabelled noun hit (no verb *individuat*); encoded as the
   one-idea-per-ideatum **principle** A46
   (`Pars2Individuation.ax46_ideaIndividuatur`, row `aux46`), witnessed in
   `Ethica/Pars2/Models/IndividuationWitness.lean`; 2p4 loses `hideaObj`.
5. Small: `perseverare`, `comprehendit`, `aversatur`, `hasAttribute`.

## Honest note

The first version of this document said sixteen holes. The script, written
afterwards to make the audit reproducible, found eight — because the first
pass had listed `exprimit` three times under three names, and counted fields
that exist on narrower layers or as unary substitutes. The correction is
recorded here rather than silently folded in: a count that cannot be
re-derived is not a finding.


## Category B — unary predicates (NOT covered by the script)

The script audits relational lemmas only. A **unary predicate** can be missing
in exactly the same way and is invisible to it. `Vera` ("is true") is the
proof: the register has had `IdeaAdequata` and `intrinsecasVeraeIdeae` since
M1 and never a predicate for truth itself, so 2p32's *veræ sunt* had nowhere
to land — added at Pars II in D24, found by reading the demonstratio, not by
this tool.

Hand-check table (extend the script's `LEMMAS` to a `PREDICATES` list if this
recurs):

| predicate | propositions | field | home |
|---|---|---|---|
| *verus / vera* | 2p32, 2p36 | `Vera` | Pars II (D24) — **added, after the gap** |
| *falsus* | 2p41 (disclosed) | none | not encoded; 2p41 discloses |
| *clarus / distinctus* | 2p36 | none | disclosed |
| *adæquatus* | many | `IdeaAdequata` | Pars II |
| *æternus* | 1p19 group | `eternal` / `Eternal` | base layer (GAP-50: substance-bound) |
| *infinitus* | Def. VI | `absolutelyInfinite` | base layer (partial — GAP-8a) |

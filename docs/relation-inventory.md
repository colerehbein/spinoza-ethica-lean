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
against the fields actually declared in the model classes (151 fields at the
first pass, 152 after D26's `aversatur`, 288 at the Pars IV opening, 289
then (`nescimusAnCausaDeterminata` at the opening review), 417 at the Part V
close, 423 after GAP-66 (417 → 423: six new Pars II fields; the three
hoisted `ont3-*` fields already existed in Pars3World and were not new),
**428 now** (the five GAP-67 Pars II fields `confusa`, `Falsa`,
`formaFalsitatis`, `cognitioDurationis`, `distinguitVerumAFalso`; read
from the `.lean` sources, never hard-coded; the script's current report
says 428). `SOURCE_FILES` is the scanner's
file list — it was extended at the Pars IV opening to include
`Ethica/Pars4/Definitions.lean` (before that, Pars IV fields were invisible
to the inventory, so a missing Part IV relation could never have shown up as
a hole).

## Category A — lemmas with no matching field (8 identified · 8 closed · **0 open**)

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
`hideaObj` is gone.

The last three holes closed in **D26**, read off the Latin term by term (not
off the regex):

- **`comprehendit` — HOMED, no field.** *Comprehendere* is the register's
  containment verb and every occurrence already has a home, domain by domain:
  1p30's own demonstratio paraphrases it with *"id quod in intellectu
  objective continetur"* → `objContinetur` (so 2p4's *"intellectus infinitus …
  comprehendit"* is the A6 field); 1p8s's *"in alio comprehenditur"* → Mode
  (`inAnother` + `conceivedThroughAnother`); 1p35's *"in ejus essentia …
  comprehendi"* and 2p8's *"in Dei attributis comprehenduntur"* → `InGod`;
  2p7s's / 2p40s's *"sub … attributo comprehenditur"* → `Attribute`; 2p8's
  *"in Dei infinita idea comprehendi"* → `ideaOf`; 2p8s's *"in circuli idea"*
  → `objContinetur`; 3p59's *"una comprehenderem"* is meta-linguistic. The
  one Lean change is the 1p30 doc comment, whose "no comprehension predicate"
  claim predated `objContinetur` (D17/A45) and is corrected.
- **`perseverare` — HOMED in `conatus`, no field.** *"In suo esse perseverare"*
  is the content clause of the conatus relation (P3p6 is that field's own
  anchor sentence and its doc already disclosed the clause is carried by the
  name). No object slot exists to fill: *in suo esse* names the thing's own
  being, and essences are not Things (GAP-30). The stem's other occurrences
  (1p24c, 2p45s, 3p57, 3p59) are persistence/remaining — duration (GAP-25
  family), disclosed at row 1p24c, and not a relation.
- **`aversatur` — ADDED and WITNESSED.** `aversatur : Thing → Thing → Prop` is
  now a `Pars2World` field (row `ont-aversatur`; `Pars III` extends `Pars II`,
  so Parts II–III are covered). The rule is 'a word occurring in EVERY Part
  gets the base layer' (`exprimit` I:12/II:5/III:2; `refertur`
  1p31/2p32/3p…); `aversatur` occurs **0 times in Pars I** — only Pars II
  (2p48s) and Pars III (3p13c, 3p35s, affect def. IX and inflected forms) —
  so it lives on `Pars2World`; the earlier 'more than one Part' rule was a
  misstatement, corrected in D26. **3p13c mechanised** as
  `prop_313c_mensAversatur`, consuming `prop_313` with one priced bridge
  `haversio` (the recall-side of the conatus is the aversion side); row
  3p13c moves from quoted-`deferred` to `partial` and is labelled
  near-trivial PACKAGING (rule 8), with `haversio` disclosed as strictly
  stronger than the corollary needs (it yields `aversatur m x` for any `x`
  given any excluder `y` and recall-conatus `k`, regardless of
  `minuitPotentiam`).

**No open item remains**; the eight rows follow.

| lemma | propositions | assessment |
|---|---|---|
| `refertur ad` | **16** (II:8, III:8) | The *quatenus* machinery — every "referred to God insofar as…" step. **CLOSED (D24), and WITNESSED.** Added as `refertur : Thing → Thing → Prop` at the base layer (row `ont-refertur`; occurs in Pars I's 1p31 too), subject-first, reading (A): "referred to God" = in God (2p32's demonstratio substitutes *quæ in Deo sunt*). 2p32 mechanised (`prop_232_omnesIdeaeVerae`), with `hrefertur` (refertur → in-God) and `hveritas` (agreement → `Vera`, a new Pars II truth predicate, row `ont2-Vera`) priced as §5 hypotheses; `Ethica/Pars2/Models/ReferturWitness.lean` makes it inhabited and fires 2p32. Disclosed: the quatenus *respect* (2p11c, 2p43) and "eodem modo" (2p20/2p22/2p43) are not expressible in a binary relation — GAP-18(b) itself stays open; the GAP-18(b) sites re-attempted unchanged. |
| `juvat / coercet` | **16** (III) | *"auget vel minuit, juvat vel coercet"* — four verbs, two encoded. **RESOLVED by owner ruling D19: synonym-pair**, on the evidence that P3p11's sentence uses both pairs of the same event on both sides. No theorem changes. |
| `individuat` | 11 (I:1, II:8, III:2) | **CLOSED (D25), and WITNESSED.** The 11 hits are the NOUN *individuum / individua* (not a verb, not a relation — no "x individuates y" occurs). Encoded as the one-idea-per-ideatum **principle** A46 `Pars2Individuation.ax46_ideaIndividuatur` (row `aux46`; anchored 2p4/2p8s), not a relation and not a def over `ideaOf`; `Ethica/Pars2/Models/IndividuationWitness.lean` makes it inhabited with two distinct ideas of two distinct ideata and fires 2p4. 2p4 loses `hideaObj`. |
| `perseverare` | 6 (III) | **CLOSED (D26) — HOMED in `conatus`.** *"In suo esse perseverare"* is the CONTENT CLAUSE of `conatus c x` (row `ont3-conatus`), not a second relation: P3p6's *"Unaquæque res quantum in se est, in suo esse perseverare conatur"* is that field's own anchor sentence, and the field doc already disclosed that the *perseverare* content is carried by the name. There is no object slot a binary field could fill — *in suo esse* names the thing's own being, and essences are not Things in this universe (GAP-30's machinery note). The stem `persever-` occurs more widely than the regex's 6 blocks: 3p57 *"conatus in suo esse perseverandi"* (same clause), 3p59's affect-def. VI expl. *"perseverandi in ipsius præsentia"* (the lover's remaining in the beloved's presence), and in Parts I–II 1p24c *"ut in existendo perseverent"* and 2p45s *"vis tamen qua unaquæque in existendo perseverat"* — persistence in existing, i.e. duration, which the register does not encode as a temporal predicate (GAP-25 family; disclosed at row 1p24c) and which is not a relation. No field added; script expects `conatus`. |
| `comprehendit` | 5 (I:2, II:3) | **CLOSED (D26) — HOMED, not a relation of its own.** *Comprehendere* is the register's CONTAINMENT vocabulary and already has fields, domain by domain. The stem's occurrences (read off `texts/ethica{1,2,3}_la.txt`, not the regex's 5 blocks): 1p8s *"earum tamen essentia ita **in alio comprehenditur** ut per idem concipi possint"* → `inAnother` + `conceivedThroughAnother` (Mode; Def. V's own words *"id quod in alio est, per quod etiam concipitur"*); 1p30 *"Intellectus actu finitus aut actu infinitus Dei attributa Deique affectiones **comprehendere** debet et nihil aliud"* → `objContinetur`, and the demonstratio itself supplies the substitution: *"id quod **in intellectu objective continetur**, debet necessario in natura dari"*; 1p35d *"id … **in ejus essentia** ita debet **comprehendi** ut ex ea necessario sequatur"* → `InGod` (essence-vs-God disclosed: essences are not Things, GAP-30); 2p4d *"Intellectus infinitus nihil præter Dei attributa ejusque affectiones **comprehendit** (per propositionem 30 partis I)"* → `objContinetur` (the cited 1p30); 2p7s *"quæ jam sub hoc jam sub illo attributo **comprehenditur**"* → `Attribute`; 2p8 *"ita debent **comprehendi in Dei infinita idea**"* → `ideaOf` (row 2p8's idea half) — **caveat: this is the existing row's reading, not the Latin's containment verb** (the Latin says 'comprehended in the infinite idea of God'; `ideaOf` is the of-relation); *"in Dei attributis **comprehenduntur**"* → `InGod` (row 2p8's thing half), "2p8s *in circuli idea comprehenditur*" → `objContinetur` (quoted row 2p8n); 2p40s *"quasi sub uno attributo **comprehendet**"* → `Attribute` (quoted row 2p40n1) — **caveat: a quoted-row homing and NOT literal; the sentence is a generic heading (Ens, Res, Aliquid under one attribute), while `Attribute a s := Substance s ∧ intellectPerceivesAsEssence s a`, which the Latin sentence does not assert; **3p59** (affect def. I expl.) *"omnes humanæ naturæ conatus … una **comprehenderem**"* — meta-linguistic (the writer including the conatus under one name), no relation at all: false positive. No field added; the one Lean change is the 1p30 doc comment, which had claimed the register had "no comprehension predicate" — stale since `objContinetur` (D17/A45). `scripts/relation_inventory.py`: expected field `objContinetur`. |
| `opponitur` | 4 (III) | The original finding. **Added** in `e9458c5` (`opponitur : Thing → Thing → Prop`). Still *asserted*, not derived — the demonstratio asserts the opposition rather than proving it. |
| `exprimit` | **19** (I:12, II:5, III:2) | **CLOSED (D20), and WITNESSED.** Added as `exprimit : Thing → Thing → Prop`; 1p25c mechanised (PACKAGING row — the classification conjunct is 1p25's); P3p6 steps 1–2 restated, its `exprimitPotentiam` premise derived, and its `g` now constrained to God (`hg : IsGod g`). Every non-witness instance still reads `False`, but the expression witness world makes the relation INHABITED and discharges both consuming hypotheses non-vacuously (`cm1p25c_*`, `cm3p6_witness`). Disclosed there: one attribute only, and the divine-power/essence bridges are satisfied by construction, not by content. |
| `aversatur` | 3 (II:1, III:2) | **CLOSED (D26) — ADDED as a relation, and WITNESSED.** The occurrences: 2p48s *"et non cupiditatem qua mens res appetit vel aversatur"* (the appetite by which the mind seeks or shrinks from things); 3p13c *"Hinc sequitur quod mens ea imaginari aversatur quæ ipsius et corporis potentiam minuunt vel coercent"*; 3p35s *"… rei amatæ imaginem pudendis et excrementis alterius jungere cogitur, eandem aversatur"*. The noun's own definition stands in AFFECTUUM DEFINITIONES IX: *"Aversio est tristitia concomitante idea alicujus rei quæ per accidens causa est tristitiæ"* — a sadness-species distinct from *odium* (def. VII: *"tristitia concomitante idea causæ externæ"*) by *per accidens* versus *causa externa*, so NOT a synonym of `Odium` (D19's synonym-pair route is closed here by the text's own two definitions), and not definable over the register (no sadness-of-a-mind relation, no accompanying-idea relation — the `Amor`/`Odium` positional precedent). **Field**: `aversatur : Thing → Thing → Prop` in `Pars2World` (Pars II–III; rule: a word occurring in EVERY Part gets the base layer, and `aversatur` occurs 0 times in Pars I, only Pars II 2p48s and Pars III 3p13c/3p35s/affect def. IX and the inflected forms; the earlier 'more than one Part' rule was a misstatement; row `ont-aversatur`), subject-first, vocabulary, no constraint; at 3p13c the *imaginari* infinitive is folded into the reading (disclosed on the field). **Stem census**: the exact form `aversatur` is in 3 blocks (2p48s, 3p13c, 3p35s), and the wider avers- stem also occurs as aversetur (3p15s), aversabimur + aversari (3p29), aversamur (3p29s), aversari + aversabimur (3p31s), aversamur (3p39s), alongside the noun Aversio (affect def. IX) — verdict: same aversion relation (passive/deponent forms), no extra hole. **Mechanised**: 3p13c as `prop_313c_mensAversatur` — labelled **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8)**; consumes `prop_313`, one §5 bridge `haversio` (the mind's endeavour to recall what excludes `x` is its shrinking from `x`), which is strictly stronger than needed (it yields `aversatur m x` for any `x` given any excluder `y` and recall-conatus `k`, regardless of `minuitPotentiam`), conclusion `∀ x, minuitPotentiam x c → aversatur m x`; the row moves from quoted-`deferred` to `partial`. **Witness**: `Ethica/Pars3/Models/AversioWitness.lean` (six-element `Aw`: `aversatur` inhabited on the single pair `(mindW, harmW)`, graph not total (`¬ aversatur mindW bodyW`), and 3p13c fires with the conclusion inhabited; rows `cm3p13c_*`). Disclosed there: `Pars3World` only (no axiom classes instantiated), one pair, and the bridge holds by the graph chosen, not by content. |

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
5. ~~`perseverare`, `comprehendit`, `aversatur`~~ — **DONE (D26)**: the first
   two HOMED (no field — `conatus` and the containment vocabulary), the third
   ADDED (`aversatur : Thing → Thing → Prop`, `Pars2World` field — Pars II–III
   only, 0 occurrences in Pars I; 3p13c mechanised as
   `prop_313c_mensAversatur`; witness
   `Ethica/Pars3/Models/AversioWitness.lean`). **The relation inventory is
   now 0 open.**
6. Still open, and NOT relations of the script's kind: `hasAttribute`
   (Category B, never added) and the Category C pair (`determinatur` in
   Parts I–II; no general `involvit`). These are outside Category A and are
   not counted in its hole count.

## Honest note

The first version of this document said sixteen holes. The script, written
afterwards to make the audit reproducible, found eight — because the first
pass had listed `exprimit` three times under three names, and counted fields
that exist on narrower layers or as unary substitutes. The correction is
recorded here rather than silently folded in: a count that cannot be
re-derived is not a finding.

**Stem census at the D26 close (the regexes are narrow; the notes are not).**
The script counts finite verb forms, so its per-lemma `n` is smaller than the
number of blocks the stem touches: `comprehend-` occurs in 8 blocks (the
regex's 5 plus 1p30 *comprehendere*, 2p40s *comprehendet*, 3p59
*comprehenderem*); `persever-` occurs in 10 (the regex's 6 plus 3p57 and 3p59
*perseverandi*, 1p24c *perseverent*, 2p45s *perseverat*); the avers- stem
occurs beyond the exact form `aversatur` (3 blocks: 2p48s, 3p13c, 3p35s) as
aversetur (3p15s), aversabimur + aversari (3p29), aversamur (3p29s), aversari +
aversabimur (3p31s), aversamur (3p39s), alongside the noun Aversio (affect
def. IX) — verdict: same aversion relation (passive/deponent forms), no extra
hole.
Each wider occurrence is listed with its verdict in the rows above — none of
them changes a hole count, because the question a hole asks is whether a
RELATION a demonstration uses has a field, and these are homed, unary, or
meta-linguistic. The script's regexes are left as they were so the counts stay
comparable across revisions; the wider census is prose, not a hidden edit.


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

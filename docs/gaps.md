# Gaps Register — Spinoza's *Ethica* in Lean 4

This document tracks every `sorry` / `GAP-N` marker in the source
tree, the philosophical reason the gap exists, and the planned
resolution path.

The point is to be honest: Spinoza's demonstrations sometimes leap
where modern mechanised proof cannot follow without explicit
auxiliary commitments. Each gap is a *promissory note*, not silence.

For coverage of *which propositions are mechanised at all*, see
`coverage.md`. For the catalogue of auxiliary axioms introduced
when closing a gap, see `auxiliary_axioms.md`.

---

## GAP-1 — *In se* and *in alio* exclusivity

**Location**: `Ethica/Pars1/Propositions.lean`,
`prop_1_substanceDisjointFromModes` (renamed from
`prop_1_substancePriorToModes` after review §2.1).

**Issue**: Spinoza treats Axiom I ("everything is either in itself
or in another") as introducing an *exclusive* disjunction; `inItself
x ∧ inAnother x` should be impossible. He never states this
explicitly, leaving the exclusivity implicit.

**Reading**: The phrase "vel… vel" in Spinoza's Latin is
sometimes inclusive and sometimes exclusive; the chain of
*demonstrationes* in Pars I (especially P1, P4, P5) requires the
A1 disjunction to be read exclusively, even though Spinoza does
not state this explicitly.

**Resolution path**: Add an auxiliary axiom
`ax1_exclusive : ∀ x, ¬ (inItself x ∧ inAnother x)` to the
`Pars1Axioms` typeclass.

**Status**: ✅ closed. `Pars1Axioms.ax1_exclusive`
added; `prop_1_substanceDisjointFromModes` discharges via
`ax1_exclusive x ⟨hself, hother⟩`. Catalogued as A1ₑ in
`auxiliary_axioms.md`. The modal-layer derivation is still open as a
future cross-check.

---

## GAP-2 — *Sameness of nature* via shared attribute

**Location**: `Ethica/Pars1/Propositions.lean`,
`prop_2_distinctSubstancesShareNothing`.

**Issue**: Prop. II says "two substances having different attributes
have nothing in common". The reverse direction — that "having no
common attribute" implies "no shared nature" — requires bridging
the predicates `Attribute` (Def. IV) and `sameNature` (used in
Def. II), which Spinoza never does explicitly.

**Della Rocca reading** (*Spinoza* 2008, ch. 2): Same nature is
*defined* through shared attribute; this is meant to be
constitutive, not a further claim.

**Resolution path**: Either
(a) add the constitutive axiom `sameNature_iff_sharedAttribute`,
(b) replace the primitive `sameNature` with a derived notion
"∃ a, Attribute a x ∧ Attribute a y", which makes the bridge
analytic.

**Status**: ✅ closed via path (b). `sameNature`
removed from the `EthicaWorld` typeclass (no longer primitive) and
redefined in `Definitions.lean` as `∃ a, Attribute a x ∧ Attribute
a y`. Prop. II now closes analytically:
`intro ⟨a, hax, hay⟩; exact hdiff a ⟨hax, hay⟩`.

**Caveat (review §3.1, soundness)**: under the new reading,
`sameNature` implicitly requires both arguments to be substances
(since `Attribute a _` carries `Substance _`). The substantive A5
in `CausalAxioms` was correspondingly restricted to substances —
without that restriction, finite-mode causation in Pars II–V would
collapse. See the **soundness note in GAP-3** below.

For mode-vs-mode "same kind" comparisons (Def. II's bodily
examples), a separate `hasAttribute : Thing → Thing → Prop` will be
added at the modal layer to recover the general form.

---

## GAP-3 — *Causation* predicate

**Location**: `Ethica/Pars1/Causation.lean`, `prop_3_noCommonNoCause`.

**Issue**: Prop. III says "things with nothing in common cannot be
one the cause of the other". This requires a `Cause : Thing → Thing
→ Prop` relation, which the bare `EthicaWorld` lacks.

**Resolution path**: Create `Ethica/Pars1/Causation.lean` introducing
`Cause`, add A3 and A4 in their substantive form, and discharge
Prop. III using A4 ("knowledge of effect involves knowledge of
cause") + A5 ("nothing in common implies no intelligibility through
one another").

**Status**:
  - ✅ initial closure. `CausalWorld` extending
    `EthicaWorld` with `Cause` and `intelligibleThrough`; A4 and A5
    substantive in `CausalAxioms`. `prop_3_noCommonNoCause` proved
    by contraposition via A4 + A5; symmetric corollary provided.
  - 🔧 soundness patch. With `sameNature`
    derived from `Attribute` (GAP-2 path b, hence implicitly
    substance-only), a fully-general A5 would force `¬ Cause m₁ m₂`
    for every pair of modes — wiping out the finite-mode causation
    Pars II–V depend on. Fix:
    - A5 substantive restricted to substances:
      `∀ x y, Substance x → Substance y → ¬ sameNature x y → ¬ intelligibleThrough x y`.
    - `prop_3_noCommonNoCause` and its symmetric corollary now
      require `Substance x` and `Substance y` hypotheses.
    - `CausalAxioms extends Pars1Axioms` so downstream theorems
      consume one typeclass.
    - No `ax3_causeGroundsIntelligibility` field (it would carry
      literally the same Lean signature as A4); A3's distinct
      ontological-necessitation content opened as GAP-7.
    - The general A5 awaits the modal layer's `hasAttribute`.

Catalogued as A4ₛ + A5ₛ in `auxiliary_axioms.md`.

**Task 16 assessment — is the general (mode-cause) form closable now
that P26–P28's mode-causation hypotheses (A37–A40) exist?** No, and
the A37–A40 pricing is not the blocker. The general form
`∀ x y, (nothing-in-common x y) → ¬ Cause x y ∧ ¬ Cause y x` fails
on vocabulary, not on causal routing: (i) "nothing in common" is not
statable for modes — `sameNature` is derived from `Attribute`
(GAP-2's substance-only reading), so any mode-side "shared nature"
needs the `hasAttribute` machinery (GAP-2's forward note; GAP-16) —
an antecedent-priced general A5 would fire vacuously on every
mode-pair (the GAP-26 information-free result), and a substantive
one would need the missing relation first; (ii) even granting
`hasAttribute` tomorrow, the general A5 ("no shared nature → no
intelligibility → no causation") would be a fresh Section III
commitment of at least A5ₛ's strength, and it would sit in direct
tension with the *priced* mode-causation of P28 (A39/A40: finite
modes DO cause one another) — Spinoza's own resolution is that
modes of the same attribute DO share a kind, so the general form's
content collapses to "cross-attribute pairs don't interact", which
is where the hasAttribute machinery is needed again. A37–A40 price
*causal coverage and routing* (what determines what, and through
which sphere), not *attribute sharing*; they cannot close a gap
whose missing premise is a shared-nature relation. GAP-3's general
form therefore stays blocked on GAP-16's machinery, unchanged.

---

## GAP-4 — Ontological–conceptual parallelism

**Location**: `Ethica/Pars1/Propositions.lean`, `prop_4_partition`.

**Issue**: Prop. IV's demonstration uses A1 ("everything is in se or
in alio") together with Defs. III + V to conclude "everything is a
substance or a mode". But Def. III pairs `inItself` with
`perSeConceived` and Def. V pairs `inAnother` with
`conceivedThroughAnother` — the partition only goes through if
each ontological half is *coextensive* with its conceptual half.
Spinoza never states that bridging biconditional explicitly; A1
and A2 together fall short of it.

**Reading**: The parallelism is the load-bearing assumption that
distinguishes Spinoza's monism from mere ontological dualism.
**Della Rocca 2008 ch. 1** and **Curley 1988 ch. 1** both treat it
as a tacit Spinozistic principle (with PSR backing); **Bennett 1984
§16 explicitly rejects the coextension**, treating Spinoza's
parallelism as a substantive metaphysical commitment that should
not be definitional. Adopting A8/A9 commits us to the Della Rocca /
Curley reading; the Bennett alternative is recoverable by deleting
the iffs.

**Resolution path**: Add two auxiliary axioms to `Pars1Axioms`:
- `ax_inItself_iff_perSeConceived`
- `ax_inAnother_iff_conceivedThroughAnother`

**Status**: ✅ closed. Both axioms (A8, A9)
catalogued in `auxiliary_axioms.md`. `prop_4_partition` proves
`Substance x ∨ Mode x` by case-split on A1 and bridging via A8/A9.

---

## GAP-5 — Attribute–substance identity-of-conception

**Location**: `Ethica/Pars1/Propositions.lean`, `prop_10_attributePerSe`.

**Issue**: Prop. X says "every attribute of a substance must be
conceived through itself". Spinoza's demonstration is one sentence —
*Attributum enim est id quod intellectus de substantia percipit
tanquam ejus essentiam constituens (per def. 4) adeoque (per def. 3)
per se concipi debet*. The leap from "substance is per se conceived"
to "the attribute is per se conceived" presupposes that conceiving
a substance under attribute `a` *is* conceiving `a` itself.

**Reading**: Della Rocca, Garrett — attributes are not separable
items glued onto substances; they are the very *modes* under which
substance is conceived.

**Resolution path**: Add `ax_attribute_perSe` to `Pars1Axioms`.

**Status**: ✅ closed (commits `02b435c` for initial form, then
strengthened in the post-review pass). After review §3.2, the
hypothesis was tightened from raw `intellectPerceivesAsEssence s a`
to the full `Attribute a s` (which carries `Substance s`); the
earlier shape would have fired on spurious essence-attributions
beyond what the Della Rocca / Garrett reading licenses. Catalogued
as A10 in `auxiliary_axioms.md`.

---

## GAP-6 — Prop. I priority (asymmetric conceptual dependence)

**Location**: `Ethica/Pars1/Propositions.lean`,
`prop_1_substanceDisjointFromModes`.

**Issue**: Spinoza Prop. I states "Substantia prior est natura suis
affectionibus" — substance is *prior by nature* to its modes. This
is read in the commentary literature (Curley 1988 ch. 1; Bennett
1984 §16) as **asymmetric conceptual dependence**: every mode is
conceived through some substance, but no substance is conceived
through any mode.

What we currently mechanise is the **disjointness fragment** only:
no thing is both a substance and a mode (proved via A1 + A1ₑ). The
priority claim proper is not captured.

**Resolution path**: Introduce a `conceptualDep : Thing → Thing →
Prop` relation at the modal layer, axiomatise its asymmetry between
substance and mode, and prove
```
∀ m, Mode m → ∃ s, Substance s ∧ conceptualDep m s ∧ ¬ conceptualDep s m
```
as `prop_1_priority`.

**Status**: 🟢 **resolved at the modal layer; base-layer relational
form structurally blocked — final status recorded** (Task 16
assessment).

*Modal layer (complete).* `Ethica/Pars1/ModalForm.lean` introduces:

- `ConceptualStructure` (world-invariant `conceptualDep`);
- `ConceptualBridges` (Section I definitional bridges A19, A20:
  `perSeConceived` ↔ no external `conceptualDep`,
  `conceivedThroughAnother` ↔ external `conceptualDep`);
- `ConceptualDepAxioms` (Section III candidate axioms A16, A17:
  the asymmetry of Prop. I priority).

`prop_1_priority` is proved as a 2-line theorem under
`ConceptualDepAxioms` (row mprop_1_priority). The asymmetry itself
remains a Section III candidate commitment; the Della Rocca demote
attempt (deriving A16/A17 from PSR + base) was assessed and is not
cheap: A16's "every mode depends on some *substance*" has no
base-layer derivation route (see below), so demoting would relocate,
not reduce.

*Base layer (Task 16 attempt-analysis).* The unary Def. V form IS
closable and is now proved: `prop_1_priority_base` (row 1p1b) —
`Mode x → conceivedThroughAnother x` (definitional) and
`Substance x → ¬ conceivedThroughAnother x` (A1ₑ + A9). Honest
scoping: this unary form is thin — via A9 it largely re-encodes the
disjointness already mechanised — and it is NOT the priority claim
the commentary literature reads into P1 (Curley 1988 ch. 1; Bennett
1984 §16). The *relational* form — every mode is conceived through
*the substance it is in* — has no base-layer route: the base layer
has no binary dependence relation, and the identification "the thing
a mode is conceived through is the substance it is in" is exactly
A16-candidate's content; adding it would be a fresh Section III
commitment of the same strength as the modal-layer axiom. Hence the
base-layer relational form is **structurally blocked** (blocked on
vocabulary, not on proof effort), and GAP-6's final status is:
resolved at the modal layer under A16/A17; base layer delivers only
the thin unary form.

---

## GAP-7 — A3 ontological-necessitation form

**Location**: `Ethica/Pars1/Causation.lean`, `CausalAxioms`.

**Issue**: Spinoza's A3 — *Ex data causa determinata necessario
sequitur effectus, et contra, si nulla detur determinata causa,
impossibile est ut effectus sequatur* — is **ontological-modal**:
given a determinate cause, the effect *necessarily* follows. A4 is
**epistemic**: knowledge of an effect involves knowledge of its
cause. Don Garrett (*A Spinoza Reader* introduction) flags the
independence of these two as a load-bearing interpretive choice.

`CausalAxioms` carries only `ax4_effectIntelligibleThroughCause`:
a separate `ax3_causeGroundsIntelligibility` field would have a
**literally identical** Lean signature, so it is omitted. A3's
distinct ontological content needs a *modal* relation
(e.g. `∀ world, c.exists_in world → e.exists_in world`) that we
have not yet introduced.

**Resolution path**: Introduce a modal world structure and re-state
A3 substantively in `Ethica/Pars1/ModalForm.lean`.

**Status**: 🟡 partially closed via the modal layer; A13 demote
attempt now complete (modal-translation route).
`Ethica/Pars1/ModalForm.lean` introduces:

- `ModalEthicaWorld` (with `existsAt : Thing → World → Prop`);
- `ModalEthicaAxioms` (Section I definitional bridge A18:
  `involvesExistence` ↔ `∀ w, existsAt`);
- `ModalCausalWorld` (with `causeAt : Thing → Thing → World →
  Prop`, extending `ModalEthicaWorld`; **does not** extend
  `CausalWorld` because Lean cannot synthesise the parameter
  `World` from a `CausalWorld Thing` lookup);
- `ModalCausalAxioms` (Section II substantive A3 in two clauses,
  + Section I definitional bridge A21):
  * `ax3_causeNecessitatesEffect` — first clause: cause at `w` →
    effect exists at `w`;
  * `ax3_noCauseNoEffect` — second clause: no cause at `w` → no
    effect at `w`. **This is not the contrapositive** of the
    first clause (which would be automatic in classical logic);
    it is a substantively distinct commitment ruling out
    spontaneously arising effects (Bennett 1984 §15);
  * `ax_cause_iff_necCauseAt` — bridge: `Cause c e` ↔
    `∀ w, causeAt c e w`.

**A13 demote (modal translation, full success)**: under A23
(PSRSelfCause class commitment) + A18 + A3-first-clause,
`prop_7_demote_via_PSR` delivers A13's full content. Mechanical
finding: A13 is **modally translatable** (unlike A12 which is
not), but A23 is not weaker than A13 — the demote is a
redescription, not a reduction. See `auxiliary_axioms.md` A23
for the philosophical analysis.

The placeholder `ax3_causationDeterminate : True` in
`Pars1Axioms` remains as legacy API marker; **do not appeal to it
in proofs**. A4ₛ-from-A3-substantive demote attempt (now
expressible thanks to A21) is deferred.

---

## GAP-8 — IsGod and Def. VI's two substantive clauses

Def. VI contains two **logically independent** content gaps, kept
separate here:

- **GAP-8a**: *cardinality* — God has *infinitely many* attributes.
- **GAP-8b**: *universality over substance attributes* — God has
  *every other substance's* attribute.

These are independent. (Cardinality without universality: God has
infinite attributes, but lacks some attribute owned by another
substance `s`; A12 then forces `s = God`, but the cardinality
question is orthogonal. Universality without cardinality: God has
every attribute any substance has, but the total may be finite —
e.g. a single-substance world has trivial universality but
cardinality 1.)

Different propositions consume different halves: Prop. XIV
(`prop_14_onlyGodIsSubstance`) requires GAP-8b only; Prop. XI's
*ontological* arguments require GAP-8a (the "infinitely many"
clause is what guarantees God is *the* maximal substance).

### GAP-8a — Infinite-attribute cardinality

**Location**: `Ethica/Pars1/Definitions.lean`, `IsGod` (the
*infinitis attributis* clause is currently absent from the
predicate; only `∃ a` (existence of some attribute) is required).

**Issue**: Def. VI's *substantia constantem infinitis attributis*
("a substance consisting of *infinitely many* attributes") is a
cardinality claim that is unencoded. Will become load-bearing in
some readings of Prop. XI.

**Resolution path**: At the modal / categorical layer, introduce
either (a) Mathlib's `Set.Infinite` over the attributes of `g`, or
(b) a dedicated cardinality predicate.

**Status**: ⏳ deferred. See the consolidated counting-framework
assessment below (Task 16) — note the project is Mathlib-free, so
path (a) as literally stated is unavailable; path (b) is assessed
there. Recommendation recorded as decision row D5 in
`docs/m1-gate-pending-decisions.md`.

**M1 gate ruling (D5, 2026-12-10, owner)**: **deferred to M2** —
the cardinality resolution path is deferred, not closed. The gap
stays open on exactly these terms; the hand-rolled vocabulary +
per-proposition Section III axiom remains its M2 resolution path.

### GAP-8b — Universality of God's attributes over other substances

**Location**:
- `Ethica/Pars1/Definitions.lean`, `IsGod` (no universal-attribute
  clause).
- `Ethica/Pars1/Propositions.lean`, `prop_14_onlyGodIsSubstance`
  second explicit hypothesis (`god_has_every_substance_attribute`).
  An earlier `private axiom` encoding of this clause has been
  withdrawn in favour of the A15 field.

**Issue**: For Prop. XIV's demonstration to go through, we need
"every attribute of any substance `s` is also an attribute of God".
This is *not* equivalent to GAP-8a's cardinality claim — see the
header note above for the independence argument. Spinoza's
*demonstratio* of Prop. XIV reads this clause off Def. VI implicitly
(if God has *every* attribute and `s` has some attribute `a`, then
God has `a`); Bennett 1984 §18 flags it as a substantive
metaphysical commitment in its own right.

**Resolution path**: Promote `skeleton_IsGod_has_attribute_of` to a
substantive clause of `IsGod`, or as a Section III axiom A15.

**Status**: ✅ closed via A15 promotion.
`ax_IsGod_has_attribute_of` is now a `Pars1Axioms` field;
`prop_14_onlyGodIsSubstance` consumes it directly.
`Models/TwoSubstance.lean` falsifies A15 and sits at
"Bennett-line non-Spinoza bench" status (no `Pars1Axioms`
instance). With A15 as a typeclass field, a kernel inconsistency
of the kind a `private axiom` encoding could introduce is
structurally impossible.

**Demote attempt (§δ-4)**: A15 demote is a **decomposition** into
A25 (plenitude) + A26 (god uniqueness), both Section III strength.
**Plenitude alone fails** to deliver A15. The kernel-level hard
fact is **a counter-model**: see
`Ethica/Pars1/Models/Counterexamples.lean` `A15CounterModel`, a
3-element `StatedAxioms` instance with two attribute-distinct
gods, satisfying plenitude (each god is its own attribute-
bearer) but falsifying A15 (g₁ does not have g₂'s extra
attribute). This is the **second mechanical irreducibility
result** in the project (after A12). Bennett 1984 §17 / §18's
reading that A15 is irreducible to PSR's existence-explanatory
commitments is mechanically confirmed.

A `: True := trivial` marker theorem
(`A15_NOT_demotable_from_plenitude_alone`) would prove nothing
about provability; like the analogous A12 marker, no such marker is
used — the counter-model carries the result instead.

---

## GAP-9 — Def. VII two-clause structure (`Free` / `Constrained`)

**Location**: `Ethica/Pars1/Definitions.lean`, `Free`, `Constrained`.

**Issue**: Def. VII has a two-clause structure: a free thing
(1) exists from the necessity of its own nature alone, and
(2) is determined to act by itself alone. The current `Free`
definition is a thin alias over the `freelyExistent` primitive,
capturing only the existence-clause; the action-clause needs the
agency / *conatus* machinery introduced in Pars II.

**Resolution path**: When Pars II is started, redefine `Free` as the
conjunction
```
Free x ↔ freelyExistent x ∧ selfDeterminedToAct x
```
and similarly for `Constrained` (the contrast term).

**Status**: ⏳ deferred. The current alias is honest about being
incomplete via the doc comment.

---

## GAP-13 — Substance has at least one attribute

**Location**: `Ethica/Pars1/Propositions.lean`,
`prop_14_onlyGodIsSubstance` first explicit hypothesis
(`substance_has_attribute`); cross-referenced in
`auxiliary_axioms.md` Section III (A14-candidate). An earlier
`private axiom` encoding of this hypothesis has been withdrawn in
favour of the A14 field.

**Issue**: Spinoza's Defs. III + IV jointly *suggest* that every
substance has at least one attribute (Def. IV defines an attribute
*as* what the intellect perceives in a substance as constituting
its essence; one expects a substance therefore to have *something*
the intellect can so perceive). But the formal definitions
- `Substance s := inItself s ∧ perSeConceived s`
- `Attribute a s := Substance s ∧ intellectPerceivesAsEssence s a`
do not entail `∃ a, intellectPerceivesAsEssence s a`. An
"attribute-less substance" is a model of the current `Pars1Axioms`.

This was surfaced by the `prop_14_onlyGodIsSubstance` skeleton work:
writing the demonstration in the form Spinoza uses revealed the
implicit dependency.

**Reading**: Della Rocca 2008 ch. 2 takes this for granted under
PSR (any substance has *some* essence; intellect can perceive that
essence as an attribute). Bennett 1984 §17 treats it as an
independent commitment of Spinoza's metaphysics.

**Resolution path**: The clean form is to commit
```
ax_substance_has_attribute :
  ∀ s : Thing, Substance s → ∃ a, Attribute a s
```
as A14 in `Pars1Axioms`. Then `prop_14`'s
`skeleton_substance_has_some_attribute` is replaced by A14 directly.

**Alternative (modal layer / PSR)**: under Della Rocca 2008's
reading, every substance is intelligible (by PSR), and
intelligibility runs through attributes (Def. III + Def. IV). The
chain `Substance s → ∃ a, Attribute a s` then unpacks as
`Substance s → intelligible s → ∃ a, intelligibleVia s a → ∃ a,
Attribute a s`. Closing GAP-13 via this route requires (i)
committing PSR as a modal-layer axiom and (ii) bridging
`intelligibleVia` to `Attribute` constitutively. Both steps carry
their own commitment cost; this is a **relocation** of the
commitment, not its elimination.

"PSR + the substantive A6" is *not* a viable modal route: A6 (true
idea agrees with object) does not in fact bear on substance-attribute
existence.

**Status**: ✅ closed via A14 promotion.
`ax_substance_has_attribute` is now a `Pars1Axioms` field;
`prop_14_onlyGodIsSubstance` consumes it directly. No intermediate
explicit-hypothesis encoding remains. Bennett-honest scoping
recorded in `auxiliary_axioms.md` §III.

**Demote attempt (§δ-3)**: under A24 (`PSREssencePerception`
class commitment, `auxiliary_axioms.md` modal-layer Section III),
`prop_A14_demote_via_PSR` in `ModalForm.lean` proves A14's full
content from the essence-perception axiom. **Trivial
redescription**: A24 has identical shape to A14 with
`Attribute a s` unfolded to its non-trivial component
`intellectPerceivesAsEssence s a`. Equal commitment-strength —
demote is a relabelling, not a reduction. The genuine
universality clause that resists PSR is A15, not A14.

---

## GAP-12 — Modal-layer derivation of A13

**Location**: `Ethica/Pars1/Axioms.lean`, `ax_substance_involves_existence`
(A13); cross-referenced in `auxiliary_axioms.md` Section III.

**Issue**: A13 (substance involves existence) is committed as an
axiom in `Pars1Axioms` because Spinoza's *demonstratio* of Prop. VII
chains Prop. VI corollary's mode-extension with an unstated PSR
move. Both links carry gaps the commentary literature flags
(Bennett 1984; Della Rocca 2008; Garrett 1990). The follow-up
question: can A13 be **demoted** from an axiom to a theorem at
the modal layer?

**Resolution path candidates**:
- *Della Rocca / PSR route*: substantive PSR + the substantive A3
  of `Causation.lean` (currently a `True` placeholder, GAP-7) might
  jointly derive A13.
- *Strengthened-corollary route*: prove Prop. VI corollary's
  mode-extension via A4 + a conceptual-uniqueness bridge (itself a
  fresh commitment), then combine with PSR to derive A13.

**Status**: ⏳ deferred, with **Bennett-honest scoping** (same
discipline as GAP-11). The derivation is not guaranteed: the
commentary literature is divided on whether *any* such derivation
succeeds within Spinoza's stated commitments. Closing GAP-12 may
itself require a fresh axiom (PSR), in which case A13 stays in the
auxiliary register permanently — the commitment relocates rather
than dissolves.

---

## GAP-11 — Modal-layer derivation of A12

**Location**: `Ethica/Pars1/Axioms.lean`, `ax_substanceIdByAttribute`
(A12); cross-referenced in `auxiliary_axioms.md` Section III.

**Issue**: A12 (substance indiscernibility by attribute) is committed
as an axiom in `Pars1Axioms` because Spinoza's *demonstratio* of
Prop. V is widely judged to require additional commitment to go
through (Bennett 1984 §17; Garrett 1990; Della Rocca 2008 ch. 2).
The natural follow-up
question is: can A12 be **demoted** from an axiom to a theorem at a
later layer (e.g. modal S5 + PSR), thus eliminating the visible
metaphysical commitment?

**Resolution path candidates**:
- *Della Rocca route*: introduce PSR as a substantive axiom in the
  modal layer and derive A12 from PSR + Spinoza's stated A1–A7.
  This relocates rather than eliminates the commitment, but PSR is
  more general and may earn its keep across many propositions.
- *Substance plenitude route*: introduce a plenitude principle
  ("every consistent attribute belongs to some substance") and
  derive A12 by uniqueness arguments.
- *Garrett route*: strengthen Def. III to make attributes
  *individuating*, and derive A12 from the strengthened definition.

**Status**: 🟡 **partially closed; full closure refused**.

**Partial closure** (Della Rocca PSR route): under
`PSRSubstance` class commitment (A22 in `auxiliary_axioms.md`,
modal-layer Section III), `prop_5_demote_via_PSR_all_attributes`
in `ModalForm.lean` proves a *partial* form of A12 — substances
sharing **all** attributes are identical. PSR-substance-
distinguishability rules out indistinguishable substance pairs,
hence delivers the all-shared case.

**Full closure refused** (Bennett-line evidence): full A12
content (substances sharing **any** attribute are identical) is
**NOT** derivable from the stated register + PSR. The kernel-level
hard fact is **a counter-model**: see
`Ethica/Pars1/Models/Counterexamples.lean` `A12CounterModel`, a
4-element `StatedAxioms` + `PSRSubstance` instance (all four
elements substances) where two distinct substances share the
attribute `a_shared`, falsifying A12. If A12 were derivable from
the stated register + PSR, the derivation would yield `False` on
this model.

A `: True := trivial` marker theorem
(`A12_full_NOT_demotable_from_PSR_alone`) would be a Lean-as-rhetoric
trick proving nothing about provability; no such marker is used. The
counter-model carries the result with kernel-level evidence instead.

This is **the first mechanical evidence in the project for
Bennett's reading** that Spinoza's Prop. V exceeds what is
derivable from PSR + the stated axioms. The remaining content
of A12 stays a Section III commitment irreducible to Della
Rocca's PSR route.

**Test bench**: `Ethica/Pars1/Models/TwoSubstance.lean` exhibits
the model-side counterpart — a two-substance world with disjoint
attributes that satisfies the partial form of A12 (no shared
attribute = no force toward identity) without satisfying full
A12 (since the substances are distinct).

---

## GAP-10 — Spinoza-textual form of Prop. II (`prop_2_via_def3`)

**Location**: `Ethica/Pars1/Propositions.lean`, comment near
`prop_2_distinctSubstancesShareNothing`.

**Issue**: The current `prop_2_distinctSubstancesShareNothing` is
the Della-Rocca short form: with `sameNature` derived from
`Attribute`, the proposition reduces to a one-line analytic move
from the definition. Spinoza's actual demonstration runs through
**Def. III** (substances are *per se concipiur*, so the conception
of one does not involve the conception of another) and **A5**
(things with nothing in common are not intelligible through one
another). Spinoza's text is *not* the Della-Rocca route.

The doc-comment in `Propositions.lean` mentions a future
`prop_2_via_def3` that re-runs Spinoza's textual demonstration, but
no such theorem is registered anywhere — a dangling forward
reference.

**Resolution path**: Once a substantive form of A5 is available at
the Pars I level (currently it lives in `CausalAxioms`,
substance-restricted), prove
```
theorem prop_2_via_def3
    (x y : Thing) (hx : Substance x) (hy : Substance y)
    (hdiff : ∀ a, ¬ (Attribute a x ∧ Attribute a y))
    : ¬ intelligibleThrough x y
```
following Spinoza's actual chain: Def. III + A5 → no shared
intelligibility. This complements the Della-Rocca form; both
should hold simultaneously and the equivalence is itself a small
lemma worth recording.

**Status**: ✅ closed. `prop_2_via_def3` added to
`Ethica/Pars1/Causation.lean`, proving `¬ intelligibleThrough x y`
from disjoint attributes via A5ₛ. The two readings of Prop. II
(Della-Rocca via `sameNature` unfolding, and Spinoza-textual via
A5ₛ) now coexist; `prop_2_forms_equivalent` records the bridge
between them.

---

## GAP-14 — A14 demote attempt (modal layer)

**Location**: `Ethica/Pars1/ModalForm.lean` §δ-3,
`prop_A14_demote_via_PSR`.

**Issue**: A14 is structurally adjacent to A15 (both make
claims about substances and attributes) and easy to misclassify.
A14 is itself an existence claim (`∃ a, Attribute a s`), not a
universality clause. PSR-flavoured existence axioms demote it
cleanly.

**Resolution**: ✅ closed via A24 (`PSREssencePerception`),
trivial redescription. `prop_A14_demote_via_PSR` proves A14's
content from A24 in two lines. **A24 is logically equivalent to
A14** modulo unfolding `Attribute`. Equal commitment-strength —
the demote is a relabelling, not a reduction. The structural
distinction between A14 (existence) and A15 (universality) is
the mechanical reason the two have different demote outcomes
(see `auxiliary_axioms.md` A14 entry's structural-adjacency note).

---

## GAP-15 — A15 demote attempt (modal layer)

**Location**: `Ethica/Pars1/ModalForm.lean` §δ-4,
`prop_A15_demote_via_decomposition`.

**Issue**: A15 (`∀ g s a, IsGod g → Substance s → Attribute a s
→ Attribute a g`) is the universality clause across attributes
and is the genuinely PSR-resistant clause in the demote
taxonomy.

**Resolution**: 🟡 partial — A15 demotes only via decomposition
into A25 (plenitude) + A26 (god uniqueness), neither strictly
weaker than A15. **Plenitude alone fails**: the counter-model
`A15CounterModel` in `Ethica/Pars1/Models/Counterexamples.lean`
exhibits a 3-element `StatedAxioms` instance where plenitude
holds but A15 fails. This is the **second mechanical
irreducibility result** in the project (after A12), confirming
Bennett 1984 §17 / §18's reading.

**A26 strictly weaker than Prop. XIV**: A26 asserts only that any
two gods are identical, not
that every substance is a god. Prop. XIV requires both A26 and
A15's universality reach. Hence the A15 demote replaces one
universality with a different one, not a reduction.

---

## GAP-16 — Thought-attribute decomposition for `Intellect` / `Will`

**Location**: `Ethica/Pars1/Ontology2.lean`, `Intellect`, `Will`.

**Issue**: P31 ("Intellectus actu … ut et voluntas … ad Naturam
naturatam, non vero ad naturantem referri debent") treats
intellect-in-act and will as determinate *modes of thought* —
Spinoza's demonstration analyses intellect as "certum tantum modus
cogitandi", conceived through the attribute whose essence expresses
eternal and infinite thought. The base `EthicaWorld` has no
thought-attribute machinery (no idea/ideatum relation, no
attribute-of-modes `hasAttribute`), so the predicates are thin
aliases over `NaturaNaturata` — same shape as `Free` / `Constrained`
under GAP-9 — and cannot distinguish intellect or will from any
other mode of God.

**Resolution path**: When Pars II idea/ideatum machinery lands,
redefine as `Intellect x := NaturaNaturata x ∧ conceivedThroughThought x`
(and analogously for `Will`), where `conceivedThroughThought` is a
new attribute-relation over modes (modal-layer `hasAttribute`
territory).

**Task 14 note**: the alias is now load-bearing for P31's
classification: since `Intellect` / `Will` unfold to `NaturaNaturata`,
the "is natura naturata" half of P31 is definitional, while the
"non vero naturans" half is proved without the alias (P1 + A10 + A8 +
A1ₑ — rows 1p31 / 1p31b / 1p31c). What the alias still cannot do:
distinguish intellect (or will) from any other mode of God, nor a
finitus from an infinitus intellect, nor deliver the demonstratio's
premise that intellect is *certum tantum modus cogitandi* conceived
through absolute thought. P30's comprehension half (row 1p30; the A6
comprehension-reality bridge) is the adjacent thought-side blocker —
GAP-34.

**Status**: ⏳ deferred. The alias is honest about being incomplete
via the doc comment and the registry rows ont-Intellect / ont-Will
(status partial).

---

## GAP-17 — Follows-from-attribute-nature relation for infinite modes

**Location**: `Ethica/Pars1/Ontology2.lean`,
`ImmediateInfiniteMode`, `MediateInfiniteMode`.

**Issue**: P21–P23 and the P28 scholium distinguish immediate
infinite modes (what follows directly from the *absolute nature* of
an attribute of God — "ea quæ ex absoluta ejus natura necessario
sequuntur") from mediate infinite modes (what follows from an
attribute *as modified* — "alia mediantibus his primis"). At the
time the gap was opened, the base layer had no *following-from*
relation between things and attribute natures, so both predicates
shared the identical extensional shell `Mode x ∧ eternal x`
(justified extensionally by
P23: every necessarily-and-infinitely existing mode is an infinite
mode). The immediate/mediate distinction is relational and was not
encoded.

**Resolution path**: Introduce a follows-from relation
(`sequiturAbsolutaNatura : Thing → Prop`, or a modal-layer
consequence relation parameterised by attribute nature) in
`Causation.lean` or the modal layer, then refine:
`ImmediateInfiniteMode x := Mode x ∧ sequiturAbsolutaNatura x` and
`MediateInfiniteMode x := Mode x ∧ sequiturModificato x`.

**Status**: 🟡 **shell refinement landed (P21–P23); constraints still
partial**. The mediate-side counterpart `sequiturModificato : Thing
→ Prop` joined the `CausalWorld` fields alongside P21–P23
(`Causation.lean`; vocabulary, not an axiom — no substantive
constraint is committed on it, since P22's content claim is
§5-hypothesised, GAP-27/28), and both infinite-mode shells refined
per the original resolution path:
`ImmediateInfiniteMode x := Mode x ∧ sequiturAbsolutaNatura x` and
`MediateInfiniteMode x := Mode x ∧ sequiturModificato x`
(`Ontology2.lean`). The refinement was deliberately withheld until
both primitives existed — refining only the immediate side would
have made `ImmediateInfiniteMode ⊆ MediateInfiniteMode`
extensionally, which is wrong. Still open within GAP-17: both
follows-from primitives are unconstrained beyond A27 (nothing forces
them non-vacuous, disjoint, or non-overlapping); `NaturaNaturata`'s
dropped *follows-from* clause is still not encoded (the refinement
of that definition is deferred — it would move it to `CausalWorld`
strength and ripple through `Intellect` / `Will`); and P22's
modification-condition flattening caveat (field doc,
`Causation.lean`) awaits the parameterised refinement (GAP-18's
resolution path). Registry rows ont-ImmediateInfiniteMode /
ont-MediateInfiniteMode / ont-sequiturAbsolutaNatura /
ont-sequiturModificato.

---

## GAP-18 — P16's cardinality clause ("infinita infinitis modis")

**Location**: `Ethica/Pars1/Propositions2.lean`,
`prop_16_exNecessitateDivinae`; `Ethica/Pars1/Causation.lean`, A27
(`ax_exNecessitateDivinae`).

**Issue**: Prop. XVI asserts that from the necessity of the divine
nature "infinita infinitis modis" — *infinitely many things in
infinitely many ways* — must follow. The mechanised content claim
(A27: everything fathomable by the infinite intellect follows from
the absolute divine nature) carries the ∀-over-things direction only.
Both cardinality dimensions are unencoded: the *number* of things
that follow (no counting framework — cf. GAP-8a and 1p9, which need
the same machinery), and the *number of ways* (a diversity claim
over the modes of following — e.g. per-attribute or per-modification
relatisations of `sequiturAbsolutaNatura` — which the unary
primitive cannot express).

**Reading**: Bennett 1984 §19 finds P16's *demonstratio* to be
little more than a gestured appeal to Def. VI; the "infinite number
in infinite ways" clause is the point where Spinoza's claim most
exceeds what his stated axioms deliver, and committing it as
cardinality *axioms* would be over-claiming. Hence the honest split:
content claim committed (A27, Section III), cardinality GAP'd.

**Resolution path**: at a categorical/cardinality layer, (a)
`Set.Infinite`-style infinity of `{x | sequiturAbsolutaNatura x}`
over the modes of the named god, and (b) a parameterised
consequence relation (e.g. `sequiturPerAttr : Attribute → Thing →
Prop`) whose distinct indices give the "infinite ways" dimension.

**Status**: ⏳ open. The content claim is mechanised (`prop_16`
via A27); the cardinality clause is explicitly NOT part of A27
(see the A27 docstring) and is tracked here. Task 16: see the
consolidated counting-framework assessment below (GAP-8a/GAP-18/
GAP-26/1p9 family; decision row D5). **M1 gate ruling (D5,
2026-12-10, owner)**: deferred to M2 — deferred, not closed;
status unchanged.

### M3 (D24) — the quatenus relation (`refertur`): what closed, and what remains

**Built** (`Ethica/Pars1/Definitions.lean`, row `ont-refertur`):
`refertur : Thing → Thing → Prop` — "x is referred to y" — a base-layer
`EthicaWorld` field, **vocabulary with no constraint**. Base-layer
because the word occurs in all three Parts: 1p31's *"Intellectus actu
sive is finitus sit sive infinitus, ut et voluntas, cupiditas, amor etc.
ad Naturam naturatam, non vero ad naturantem referri debent"*, Pars II's
quatenus clauses (2p20, 2p22, 2p23, 2p28, 2p32, 2p43), Pars III's affect
attributions — the `exprimit` precedent. Argument order subject-first
(the Latin surface order: the verb is passive with *ad* + acc., so the
grammatical subject is what is referred and the target is the
prepositional phrase). **Reading chosen: the in-God reading** — 2p32's
own demonstratio replaces *"omnes ideæ quatenus ad Deum referuntur"* with
*"omnes ideæ quæ in Deo sunt"*; on that reading the bridge
`refertur i g → InGod i` is a §5 hypothesis (`hrefertur`, on
`prop_232_omnesIdeaeVerae`), NOT a field, and the relation is not a
`def` over `InGod` — defining it would make 2p32's antecedent analytic
and would swallow 2p28's reference to a *mind*. `Vera : Thing → Prop`
joined `Pars2World` (row `ont2-Vera`): the register had **no truth
predicate** (the absence GAP-34/GAP-43 disclosed), so 2p32's *"veræ
sunt"* had nowhere to land; kept apart from `intrinsecasVeraeIdeae` /
`IdeaAdequata` (D4's EXPLICATIO excludes the agreement from the
intrinsic denominations; identifying truth with adequacy would assert
the unmechanised 2p34).

**Closed**: 2p32 mechanised as `prop_232_omnesIdeaeVerae` (row 2p32) —
conclusion `Vera i ∧ InGod hexists i ∧ (∀ x, objContinetur i x ↔
ideaOf i x)`; the agreement DERIVED from A45, `InGod` DERIVED from
`href` through `hrefertur`, `Vera i` from `hveritas` (scoped to
`InGod`, or the bridge would make every idea true, since A45's
biconditional is over every idea — disclosed: 2p7c's own machinery is
not consumed). The relation is INHABITED and both hypotheses hold in
`Ethica/Pars2/Models/ReferturWitness.lean` (three-element world over the
full committed register; rows cm2p32_*), and every other instance reads
`refertur` `False`. The relation-inventory hole count drops 5 → 4
(`refertur ad` now has a realising field).

**Re-attempt of the GAP-18(b) sites — all UNCHANGED, with the grounds.**
(i) *Nothing to excise*: `grep` for `hquatenus` / `hrefertur` over the
tree returns **no hits** before this commit. At 2p20, 2p22, 2p23, 2p43
the pricing is a **disclosure** ("NOT carried (disclosed)"), not a named
hypothesis — so no theorem simplified and none was expected to: the
relation can now STATE a positive reference (`refertur i g`), but nothing
constrains `refertur`, so no reference is DERIVABLE. (ii) *"eodem modo"*
— the clauses that made these sites costly are not the reference but its
**manner**: 2p20's *"in Deo eodem modo sequitur et ad Deum eodem modo
refertur ac idea sive cognitio corporis humani"*, 2p22's *"eodem modo
sequuntur et ad Deum eodem modo referuntur ac ipsæ affectionum ideæ"*,
2p43's *"quæ ad Deum eodem modo refertur ac idea A"*. "Same manner"
compares two modes of reference; a binary relation has no slot for a
manner. **BLOCKED.** (iii) *The respect* — 2p23's negative half
*"cognitio corporis humani ad Deum non refertur quatenus humanæ mentis
naturam constituit"* needs the quatenus clause; 2p11c's *"Deus non
quatenus infinitus est sed quatenus per naturam humanæ mentis explicatur
sive quatenus humanæ mentis essentiam constituit, hanc vel illam habet
ideam"* and 2p43's *"At idea A ad Deum referri supponitur quatenus per
naturam mentis humanæ explicatur"* are the blocking texts. A third
parameter no `Thing → Thing → Prop` carries; the register has no respect
vocabulary (GAP-16's `hasAttribute`). **BLOCKED.** (iv) 2p28's
*"quatenus ad humanam mentem tantum referuntur"* shows the target slot is
not God-only — why the field is not defined from `InGod`. 2p28 is now
mechanised (row 2p28, `prop_228_ideaeConfusae`, GAP-67): the clause travels
as the premise `refertur i m`, the *tantum* exclusivity is disclosed as not
carried — no `refertur` re-attempt is opened (its bridge has no `hrefertur`
shape; the priced step is `hconfusa`). (Rows 2p24–2p27 now exist,
mechanised in GAP-66, but the quatenus respect those rows price is
GAP-18(b)'s and no `refertur` re-attempt is opened by them.) (v)
2p5/2p6's *"quatenus tantum ut res cogitans consideratur"* is
attribute-indexed causal attribution — *quatenus* + *consideratur*, not
`refertur` — unchanged, blocked on GAP-16's `hasAttribute`. (vi) 2p25 is
now mechanised (row 2p25, `prop_225_ideaNonInvolvitAdequatamExterni`,
GAP-66 — the `refertur` re-attempt is unaffected: its bridge is a quatenus
step, not a `refertur` instance); 2p36 is now mechanised (row 2p36,
`prop_236_ideaeInadaequataeEademNecessitate`, GAP-67) — its 2p32 citation
is re-priced as the same `hveritas` bridge, no `refertur` re-attempt
opened.

**§5-discharge note (GAP-67 falsity cluster, D48).** `hrefertur`
(`refertur i g → InGod i`) is dischargeable from `prop_15_omneInDeo`
under `[Pars1Axioms Thing]` because `InGod` is unconditional there;
`prop_234` now discharges it inline (adding `[Pars1Axioms Thing]` to its
context, disclosed at the theorem and in GAP-67). `prop_232` is outside
that cluster and retains `hrefertur` unchanged; the *respect* residue
(GAP-18(b)) and the "eodem modo" blockage are untouched.

**What remains in GAP-18 proper**: the (b) resolution path's *infinite
ways* dimension — a per-attribute index on the consequence relation
(`sequiturPerAttr : Attribute → Thing → Prop`) — is untouched: `refertur`
is two-place, has no attribute slot, and its target is a thing. The (a)
cardinality clause is still deferred under D5. Registry rows
`ont-refertur` / `ont2-Vera` / `2p32` / `cm2p32_*`; decision D24.

---

## GAP-19 — P15's second conjunct: the modal conceivability reading

**Location**: `Ethica/Pars1/Propositions2.lean`,
`prop_15_nihilSineDeo`.

**Issue**: "nihil sine Deo esse neque concipi potest" — *without God
nothing can be, or be conceived* — has two readings. The
**demonstrated** reading: Spinoza's *demonstratio* concludes it from
the A1 partition over everything that *is* (substances + modes
exhaust existence, and both are in God), i.e. a universal over
existents. The **strong modal** reading: nothing even *could* exist
or be conceived without God — a counterfactual/conceivability claim
quantifying over conceivable non-existents, which the base layer
cannot express (no conceivability-counterfactual machinery; the
modal layer of GAP-7 is the natural home).

**Encoding choice**: mechanised as the contrapositive of
`prop_15_omneInDeo` — `¬ ∃ x, ¬ InGod hexists x` — the
demonstrated reading, with no fake encoding of the modal reading.

**Resolution path**: at the modal layer, a world-relative `InGod`
plus a conceivability predicate (`conceivableWithout : Thing → Prop`
or `∀ w, ¬ existsWithoutAt x w`) tying to the GAP-7
`ModalEthicaWorld` machinery; the P15 clause then reads
`∀ x, ¬ conceivableWithout x`.

**Intermediate reading (Task 8 review note)**: the *demonstratio*'s
own "nec concipi" applies to *existents* — a mode without the
substance it is in cannot even be conceived (Def. V ties a mode's
conception to its substance) — so the demonstrable claim itself
splits into an *esse* half and an existent-scoped conceivability
half; the base-layer theorem (`prop_15_nihilSineDeo`) carries only
the esse half. Both the existent-scoped conceivability half and the
strong modal reading resolve at the modal layer.

**Third reading (Task 12 review fold-in, hconc)**: the conceivability
half has a *third*, weaker mechanisation — read in the causal layer's
intelligibility vocabulary rather than the modal conceivability
machinery: `hconc : ∀ x, intelligibleThrough x (god hexists)`
(everything is conceived *through* God — A4's "per … intelligi"
cluster). This is what `prop_25_essenceCause`'s reductio consumes
(row 1p25b, `Propositions4.lean`): ¬cause-of-essence → (A4) the
essence not-conceived-through-God → contradiction with `hconc`. It is
strictly weaker than the modal reading (intelligibility-through-God
is a base-layer relation; conceivable-without is world-relative), but
it is mechanised *now* under the §5 hypothesis pricing, so the
reading is recoverable from row 1p25b / GAP-30 without waiting for
the modal layer.

**Status**: ⏳ open; the base-layer (demonstrated) reading is
proved; the strong modal reading is deferred to the modal layer.

---

## GAP-20 — P15 scholium: the omnipresence corollary ("Deus est omnipraesens")

**Location**: registry row 1p15c1 (`docs/coverage.md`);
`Ethica/Pars1/Ontology2.lean` `InGod`.

**Issue**: the traditional gloss of P15's scholium — God is
omnipresent — is not separately mechanised. Textual note: the phrase
"Deus est omnipraesens" (and "omnipresent") occurs in **neither**
`texts/ethica1_la.txt` nor `texts/en_part1_elwes.txt`; the scholium
as printed in the project's sources states *"materia ubique eadem
est"* and *"Omnia inquam in Deo sunt"* (Elwes: "All things, I
repeat, are in God"). Two things block a cheap proof: (a) the cheap
monist reading — "omnipresent = everything is in God" — is exactly
P15 itself (`prop_15_omneInDeo`) and would be a restatement, not a
corollary; (b) the *locative* reading — God is present at every
place/location — has no place/location vocabulary in `EthicaWorld`
at all.

**Resolution path**: if a locative layer is ever introduced (Pars II
extended-thing territory), define `Omnipraesens g := ∀ l, At g l`
and derive it from P15's monism; otherwise the corollary should be
recorded as discharged-by-P15 under the monist reading rather than
proved separately.

**Status**: ⏳ deferred by design; registered as row 1p15c1
(deferred, GAP-20) so the interpretive decision is visible.

---

## GAP-21 — `sequiturAbsolutaNatura` → efficient-`Cause` bridge (P16 Corollary I)

**Location**: `Ethica/Pars1/Propositions2.lean`,
`prop_16c1_efficientCause` (explicit-hypothesis form per the
hypothesis-premise discipline, §5 below).

**Issue**: Corollary I moves from "x *follows from* the divine
nature" (order of reasons) to "God is the *efficient cause* of x"
(order of causes) — the Spinozistic identification Curley and Della
Rocca take as central and Bennett 1984 §19 flags as a substantive
step. No committed axiom links `sequiturAbsolutaNatura x` to
`Cause (god hexists) x`; A27 carries only the
`caditIntellectumInfinitum → sequiturAbsolutaNatura` direction, so
the encoding cannot carry the corollary on its own.

**Resolution path**: commit an A28-candidate
```
∀ x : Thing, sequiturAbsolutaNatura x → ∃ g, IsGod g ∧ Cause g x
```
(then `god_unique` rewrites the existentially-witnessed cause to the
named god), or derive it at the modal layer via `causeAt` + A3's
first clause. Either route is a fresh Section III commitment — the
bridge is a relocation, not an elimination.

**Status**: ⏳ open; `prop_16c1_efficientCause` is proved under the
explicit `hbridge` hypothesis, which blocks on exactly the missing
commitment (registry row 1p16c1, partial, GAP-21).

---

## GAP-22 — Causal precedence / "absolutely first cause" (P16 Corollary III)

**Location**: registry row 1p16c3 (`docs/coverage.md`).

**Issue**: "Deum esse absolute causam primam" — God is the
*absolutely first cause* — requires causal-order machinery the
encoding lacks: a precedence/priority notion over causes (nothing
causes God; nothing precedes him in the causal order). The
candidate encoding `¬ ∃ c, Cause c (god hexists)` is **not
derivable** at this layer: A4ₛ / A5ₛ are substance-restricted (the
review §3.1 soundness fix), so mode→substance causation is left
unconstrained by design (protecting finite-mode causation for Pars
II–V, cf. row 1p28), and `Cause` is not assumed acyclic —
`Cause c (god hexists)` for a mode `c` is not blocked by anything
committed. Relatedly, Corollary II's "non vero per accidens"
contrast needs the mediate-side relation (`sequiturModificato`,
GAP-17) to say what a *per accidens* causation would even be.

**Resolution path**: causal-order machinery at the modal layer
(irreflexive/acyclic `Cause`, or a dedicated causal-priority
relation), or a Section III A29-candidate ("nothing causes a
`causaSui` thing"). Either is a substantive commitment; not
attempted here.

**Status**: ⏳ open; registry row 1p16c3 (deferred, GAP-22). The same
A29-candidate blocks P17 Corollary I's intrinsic half (row 1p17c1,
proved under the explicit `hnoModeCause` hypothesis — see GAP-22's
cross-reference there).

**Task 16 mechanical finding (machine-checked)**: the naive encoding
`¬ ∃ c, Cause c (god hexists)` is not merely underivable — it is
**refuted** by the P29 machinery. `prop_16c3_selfCause`
(`Propositions2.lean`, row 1p16c3b) proves `Cause (god hexists)
(god hexists)` under the standard §5 hypothesis set (P15 + the GAP-24
coverage + A27 + the GAP-21 `hbridge`): God is in God
(`god_isInGod`), so the coverage delivers
`sequiturAbsolutaNatura (god hexists)`, and the bridge delivers his
self-causation. This is *correct*, not an artefact: God is *causa
sui*, and the modal layer independently commits the same content
(A23 `PSRSelfCause`: every substance self-causes at every world).
The lesson for the resolution path: "absolutely first cause" must be
encoded with the self-cause carved out —
`¬ ∃ c, c ≠ god hexists ∧ Cause c (god hexists)` ("nothing *other*
than God causes God") — and that repaired form is still underivable
(mode→substance causation remains unconstrained by design, review
§3.1), so the A29-candidate should be *re-formulated* in the
other-than form if ever promoted. The opportunistic proof is
committed (row 1p16c3b); the corollary itself stays deferred.

---

## GAP-23 — Def. VII's existence-clause bridge for `Free` (P17 Corollary II)

**Location**: `Ethica/Pars1/Propositions2.lean`,
`prop_17c2_godIsFree`, `prop_17c2_soleFreeCause`.

**Issue**: Corollary II — *"solum Deum esse causam liberam"* — is the
load-bearing free-cause claim, but the committed register cannot even
deliver "God is free": `Free x := freelyExistent x` is a thin alias
over an unconstrained `EthicaWorld` primitive (GAP-9), and no axiom
links `freelyExistent` to `Substance` / `involvesExistence`. The
Elwes *demonstratio*'s route ("God alone exists by the sole necessity
of his nature, by Prop. xi. and Prop. xiv., Coroll. i.") needs two
bridges:

- `∀ s, Substance s → freelyExistent s` — D7's existence-clause for
  substances (an A30-candidate: it reads A13 / P7's "substance
  involves existence" in Def. VII's vocabulary, but the
  identification is a fresh Section III commitment);
- `∀ x, freelyExistent x → Substance x` — the converse: freedom is
  substance-exclusive. This excludes freely-existent modes, which
  P29's "omnia ex necessitate divinæ naturæ" would otherwise
  threaten; without it, no uniqueness ("the *solum*") is derivable.

Additionally, the *cause* half of "causa libera" (God as a free
*cause*, not merely free) needs the GAP-21 bridge plus
non-emptiness of `caditIntellectumInfinitum`, neither committed.

**Resolution path**: promote the A30-candidate pair at the modal
layer or commit it as `Pars1Axioms` fields (then P14 routes every
free thing to the named god); the Pars II agency machinery (GAP-9's
second clause) is the eventual home for the acting side of "free
cause".

**Status**: ⏳ open; both halves proved under the explicit §5
hypotheses (registry rows 1p17c2 / 1p17c2b, partial, GAP-23).

---

## GAP-24 — InGod → caditIntellectumInfinitum coverage bridge (P18 "omnium rerum")

**Location** (historical): `Ethica/Pars1/Propositions2.lean`,
`prop_18_causaImmanens` — at the time this gap was opened the coverage
travelled as the explicit `hcover` hypothesis (§5 form); it was
promoted to the `CausalAxioms` field `ax_inGod_under_infinite_intellect`
at M2 start (Status below; DECISIONS D9), so no `hcover` hypothesis
remains anywhere.

**Issue**: P18's *demonstratio* infers from P16 Corollary I that God
is the cause of the things that are *in him* (*"adeoque (per
corollarium I propositionis 16 hujus) Deus rerum quæ in ipso sunt,
est causa"*). But P16c1's quantifier runs over
`caditIntellectumInfinitum`, while "omnium rerum" (via P15) quantifies
over everything in God. Connecting the two domains needs the coverage
bridge `InGod hexists x → caditIntellectumInfinitum x` — "everything
in God falls within the sphere of the infinite intellect" — a
substantive commitment absent from the stated register (it is not a
restatement of A27, which runs the other way: cadit → sequitur).

**Resolution path**: commit an A31-candidate coverage bridge, or
derive it at the modal layer (a world-relative reading of P16's
gloss). Either is a fresh Section III commitment — a relocation, not
an elimination.

**Status**: ✅ **CLOSED by promotion (M2, 2026-12-10)** — the
§6(a)–(d) protocol executed at M2 start per the owner ruling D6
(executed as DECISIONS D9): the A31-candidate is now the
`CausalAxioms` field `ax_inGod_under_infinite_intellect`
(auxiliary_axioms.md §III.D, with its demote-path note per the A27
precedent). Every consuming theorem lost its `hcover` parameter
(rows 1p18 / 1p29 / 1p29b / 1p32b / 1p32c2 / 1p34 / 1p36 /
mprop_33_godInstantiated / mprop_35_godInstantiated /
mprop_29_noContingent; 1p16c3b unchanged in signature); the
`SingleSubstance` model discharges the new field and `TwoSubstance`
(never a `CausalAxioms` carrier) required no migration. The
hypothesis-free 'non vero transiens' half
(`prop_18_noTransientEffect`) is proved from P15 alone (row 1p18b).

**M1 gate ruling (D6, 2026-12-10, owner)**: the fired trigger is
confirmed — the §6(a)–(d) promotion of the A31-candidate is
**scheduled for M2 start** (not executed at M1). Until then
`hcover` remains the explicit §5 hypothesis everywhere it is
consumed. *(Superseded by the M2 execution above; kept for the
record — the ruling scheduled it, D9 executed it.)*

**Task 14 note (fold-in)**: the A31-candidate's **promotion trigger
has fired** — a downstream theorem (P29's determinism content, row
1p29) needs the coverage *unconditionally*; see GAP-31's Task 14
note and the §6 promotion protocol. GAP-31's pricing decision above
("priced *from the antecedent* so as not to preempt P29") therefore
cross-references a fired trigger, not a pending one: P29 now pays
for the coverage where its own statement requires it. The promotion
itself (a `CausalAxioms` field per §6(a)–(d)) is **deferred** —
`hcover` remains an explicit §5 hypothesis in every theorem that
consumes it. *(Historical: the deferral ended at M2 start with the
D9 execution recorded above.)*

---

## GAP-25 — Unchangeability of God and his attributes (P20 Corollary II)

**Location**: `Ethica/Pars1/Propositions2.lean`, comment block after
`prop_20c1_existenceEternal`; registry row 1p20c2.

**Issue**: Corollary II — *Sequitur IIÉ Deum sive omnia Dei attributa
esse immutabilia* — is the unchangeability claim: God and all his
attributes cannot be changed. The *demonstratio* runs a modus
tollens through P20: if they could be changed *in respect to
existence*, they would have to be changed *in respect to essence*
(since per P20 existence and essence are one and the same) — that is,
be changed from true to false, which is absurd. Mechanising this
needs a *mutation-in-respect-to* relation
(`changesInRespectTo : Thing → Thing → Prop`, or the modal-layer
world-relative reading: God's existence- and essence-status is
invariant across worlds) which the base `EthicaWorld` lacks, and no
committed axiom connects any such relation to `Eternal` /
`involvesExistence`. Note the candidate encoding
`∀ w, Eternal (god)` at the modal layer would be a *modal
restatement*, not the corollary's content: P19/P20 already give
God's existence as world-invariant under A18 + A32, so the cheap
route proves what was already proved rather than unchangeability.

**Resolution path**: a change/duration layer (Pars II territory —
duration *duratio* is Spinoza's own contrast to *aeternitas* in the
D8 explanation), or a modal-layer mutation relation
(`mutatesInRespectTo x respect w w'`) with an axiom tying
essence/existence-invariance to it (a fresh Section III commitment —
a relocation, not an elimination). Not attempted here.

**Status**: ⏳ open; registry row 1p20c2 (deferred, GAP-25). The
corollary's P20 dependency is mechanised (`prop_20_existenceEssence`),
so the corollary is one primitive short of provable.

---

## GAP-26 — The 'infinita' half of P21–P23 (GAP-8a/18 family)

**Location**: `Ethica/Pars1/Propositions3.lean`, `prop_21_immediateShell`,
`prop_21_eternal`, `prop_22_mediateShell`, `prop_22_eternal`,
`prop_23_extensional`; the GAP-26 citations on registry rows
1p21 / 1p22 / 1p23.

**Issue**: P21–P23 all predicate *infinitas* ("semper et infinita
existere debuerunt"; "debet quoque et necessario et infinitum
existere"; "modus qui et necessario et infinitus existit"). The
project has no machinery in which "x is infinite" can be *stated*
for a mode: `finitumInSuoGenere` (Def. II) is relativised through
`sameNature`, which the GAP-2 closure derives from `Attribute` —
hence substance-only — so `¬ finitumInSuoGenere x` is vacuously true
for every mode (information-free, the Prop. IV both-modes case), and
`absolutelyInfinite` (Def. VI) is God's predicate, not a mode's. The
*eternal* halves are mechanised (under GAP-27's hypotheses); the
*infinite* halves have **no encoding at all** — deliberately
unencoded rather than encoded-vacuously.

**Reading**: the missing machinery is the same counting /
cardinality framework GAP-8a (Def. VI's *infinitis attributis*,
1p9) and GAP-18 (P16's *infinita infinitis modis*) await; P21–P23's
"infinita" is the third member of that family (a mode's infinitude
in suo genere). Bennett 1984 §19 reads P21's infinitude clause as
appeal to the attribute's infinity (P11), itself a cardinality
commitment.

**Resolution path**: at the categorical/cardinality layer
(GAP-8a/GAP-18's shared prerequisite), a mode-appropriate
infinity-in-its-kind predicate (e.g. a `hasAttribute`-relativised
`finitumInSuoGenere` over the modal layer's attribute relation, or
a `Set.Infinite`-style encoding of the mode's degree-of-kind), then
prove `sequiturAbsolutaNatura x → InfiniteInKind x` under
persistence-style commitments (cf. GAP-27) or a cardinality axiom.

**Status**: ⏳ open. The infinite halves are GAP'd, not faked;
registry rows 1p21 / 1p22 / 1p23 (partial, GAP-26 + GAP-27/28 as
applicable). Cross-references: GAP-8a, GAP-18. Task 16: see the
consolidated counting-framework assessment below (decision row D5).
**M1 gate ruling (D5, 2026-12-10, owner)**: deferred to M2 —
deferred, not closed; status unchanged.

---

## GAP-27 — Eternity-of-consequences persistence bridge (P21/P22 eternal halves; A33-candidate)

**Location**: `Ethica/Pars1/Propositions3.lean`, `prop_21_eternal`,
`prop_22_eternal` (explicit `hpersist` / `hpersistMed` hypotheses);
registry rows 1p21 / 1p22.

**Issue**: P21's second *demonstratio* point and P22's
"eodem modo" companion conclude eternity by reductio: the attribute
exists necessarily and immutably (P11 + P20 Corollary II), so beyond
the hypothesised duration-limits of its follower the attribute
would exist *without* it — "atqui hoc est contra hypothesin;
supponitur enim ex data cogitatione necessario sequi ideam Dei".
The suppressed premise is the *persistence* step: what necessarily
follows from an eternally-existing divine nature itself involves
existence (`sequiturAbsolutaNatura x / sequiturModificato x →
involvesExistence x`). Nothing in the committed register links
either follows-from primitive to `involvesExistence` (A27 runs the
other way, and for a different antecedent), so the eternal halves
are proved under the explicit §5 hypotheses `hpersist` (immediate)
and `hpersistMed` (mediate) — kept separate so a caller believing
only one side need not pay for the other.

**Reading**: the persistence step is the classical
"what necessarily follows from the eternal cannot lapse"
commitment — Spinoza's necessitarianism core, but assumption-like
as a *premise*: the commentary literature (Bennett 1984 §19 on the
P21 reductio; Curley's glosses on P21–P23) treats the step as
suppressed, not derived. Hence §5 explicit hypotheses preferred
over a Section III promotion, per the task discipline.

**Promotion path**: if a downstream theorem (e.g. P28's
finite-mode machinery, or the P29/P33 arc) needs the persistence
commitment unconditionally, promote `hpersist`/`hpersistMed` to a
`CausalAxioms` field as **A33** ("what follows from an attribute of
God, immediately or as modified, involves existence"), following
the §6 promotion protocol. Until then it stays an explicit
hypothesis.

**Task 13 note**: P28's exclusion step (`prop_28_excludes`, row
1p28b) is the first load-bearing consumer of *both* persistence
hypotheses — they are threaded through as explicit hypotheses, not
promoted; the caller pays per-use, and the promotion trigger
(unconditional need) has not fired.

**Demote-path note (parity with A27's precedent)**: no
modal-translation route exists on causal-layer vocabulary — the
modal layer translates `Cause` (A21) but has no counterpart for
`sequiturAbsolutaNatura` / `sequiturModificato` (same verdict as
A27's demote-path note), so there is nothing for the persistence
bridge to translate into; at most a PSR-flavoured candidate could
be formulated, and that would relocate the commitment, not reduce
it. Attempt-analysis recorded, not mechanically attempted; no
counter-model required at this stage.

**Status**: ⏳ open (§5 hypotheses; A33-candidate). Registry rows
1p21 / 1p22 (partial, GAP-27 + GAP-26).

---

## GAP-28 — P23's extensional coverage (A34-candidate)

**Location**: `Ethica/Pars1/Propositions3.lean`,
`prop_23_extensional` (explicit `hextcover` hypothesis); registry
row 1p23.

**Issue**: P23's *demonstratio* routes Def. V (the mode is in
another) → P15 (in God alone, conceived through God alone) → the
Def. VIII identification ("in infinitatem et necessitatem
existentiæ sive (quod per definitionem 8 idem est) æternitatem
exprimere") → therefore the mode follows from an attribute's
absolute nature, immediately (P21) or mediately (P22). The leap is
from *conceived-through-God* (conceptual coverage — mechanised) to
*follows-from-an-attribute* (ontological follows-from coverage) —
nothing in the register licenses that transfer, so P23's content is
the explicit `hextcover` hypothesis
(`∀ x, Mode x → Eternal x → sequiturAbsolutaNatura x ∨
sequiturModificato x`) per §5, and the theorem is the shell
packaging of it (definitional, GAP-17 shells). Same shape as
GAP-24's coverage bridge (InGod → caditIntellectumInfinitum), at
one level down.

**Reading**: the extensional coverage claim is structural to the
infinite-mode shells' extensional reading (it is *why* the shells
may be read extensionally), but as a *premise* it is
assumption-like — the commentary (Bennett 1984 §19; Curley) reads
P23's demonstratio as gesturing past exactly this step. Hence §5
hypothesis preferred over a Section III promotion.

**Promotion path**: if the P28 scholium or the P33 arc needs the
coverage unconditionally, promote `hextcover` to a `CausalAxioms`
field as **A34** ("every mode whose existence is eternal follows
from an attribute of God, immediately or as modified"), following
the §6 promotion protocol.

**Demote-path note (parity with A27's precedent)**: no
modal-translation route exists (no modal counterpart of the
follows-from primitives; same verdict as GAP-27 / A27); a PSR
candidate would relocate, not reduce. Attempt-analysis recorded,
not mechanically attempted.

**Status**: ⏳ open (§5 hypothesis; A34-candidate). Registry row
1p23 (partial, GAP-28 + GAP-26). The antecedent's *infinitus*
conjunct is GAP-26; the *necessario existit* conjunct is mechanised
via the Def. VIII identification as `Eternal x`.

---

## GAP-29 — Def. I's in-se bridge for `causaSui` (P24; A35-candidate)

**Location**: `Ethica/Pars1/Propositions4.lean`, `prop_24` (explicit
`hD1inSe` hypothesis, §5 form); registry row 1p24.

**Issue**: P24's *demonstratio* is one line — *Patet ex definitione
1. Id enim cujus natura (in se scilicet considerata) involvit
existentiam, causa est sui et ex sola suæ naturæ necessitate
existit* — Def. I alone. Its force against produced things is a
suppressed Def.-I reading: a thing whose essence, *considered in
itself*, involves existence is *causa sui*, hence in se (Def. III);
a produced thing is a mode — in alio (Def. V) — and A1ₑ makes the
halves exclusive. The register commits `causaSui x :=
involvesExistence x` (Def. I, first clause) and only A13's direction
(`Substance → involvesExistence`); nothing links `involvesExistence`
back to `inItself`, so a mode with an existence-involving essence is
a model of the stated register. Def. I's parenthetical "(in se
scilicet considerata)" is exactly the commitment the encoding needs
made explicit.

**Resolution path**: commit the in-se bridge
`∀ x, causaSui x → inItself x` as an A35-candidate (Def. I's
*self*-cause read through A1ₑ: what is caused by nothing other than
itself is in itself), or derive it at the modal layer from the A18
necessity reading. Either is a fresh Section III commitment — a
relocation, not an elimination.

**Demote-path note (parity with A27's precedent)**: no
modal-translation route exists on base-layer vocabulary —
`involvesExistence` has the A18 counterpart, but the bridge to
`inItself` is ontological, not modal; a PSR-flavoured candidate
would relocate, not reduce. Attempt-analysis recorded, not
mechanically attempted.

**Status**: ⏳ open (§5 hypothesis; A35-candidate). Registry row
1p24 (partial, GAP-29); the corollary consumes the same hypothesis
(row 1p24c).

---

## GAP-30 — Essence-cause vocabulary / order of essences vs order of existences (P25; A36-candidate)

**Location**: `Ethica/Pars1/Propositions4.lean`, `prop_25` (explicit
`hessbridge`), `prop_25_essenceCause` (explicit `hA4ess` + `hconc`);
registry rows 1p25 / 1p25b / 1p24c; vocabulary row
ont-causeOfEssence.

**Issue**: P25's second half — God is the efficient cause not only
of the existence of things but also of their essence — has no object
to attach causation to: essences are not Things in the universe (the
encoding has no essence-objects), so "c causes x's essence" cannot
be a `Cause c e` instance between things. The new `CausalWorld` field
`causeOfEssence : Thing → Thing → Prop` (vocabulary, not an axiom;
field doc in `Causation.lean` carries the flattening caveats) carries
the *mode-of-causation* reading over the same thing-pair, but no
committed axiom constrains it. Two routes are priced separately:
- the scholium's route (row 1p25): P16 delivers that essence as well
  as existence is concluded from the divine nature (*"ex data natura
  divina tam rerum essentia quam existentia debeat necessario
  concludi"*); converting that order-of-reasons fact into
  essence-*causation* is the essence-side identification `hessbridge`
  (`sequiturAbsolutaNatura x → causeOfEssence (god hexists) x`) —
  the same shape as GAP-21's efficient-cause bridge, one level up
  (order of essences vs order of existences);
- the *demonstratio*'s own route (row 1p25b): ¬cause-of-essence →
  (A4) the essence can be conceived without God → (P15) absurd. The
  A4-flavoured essence bridge (`hA4ess`) is uncommitted, and the
  reductio's P15 step needs the conceivability half of P15 — GAP-19
  (the base layer mechanised only the esse half, row 1p15b). The
  `hconc` hypothesis prices that half in the *intelligibility*
  vocabulary (`∀ x, intelligibleThrough x (god hexists)`) — a third
  reading of P15's conceivability half recorded in GAP-19 (Task 12
  review fold-in), beyond GAP-19's modal `conceivableWithout`
  resolution path.

**Resolution path**: essence-objects or a parameterised cause
relation at a dedicated essence layer (Pars II
definition/essence machinery), or commit the A36-candidate pair
(`hessbridge` + `hA4ess`) as Section III fields. Either is a
relocation, not an elimination. The corollary's refinement (*"modi
quibus Dei attributa certo et determinato modo exprimuntur"* — modes
as attribute-expressions) additionally awaits the modal-layer
attribute-of-modes `hasAttribute` machinery (GAP-16's machinery
note; cf. GAP-2's forward note).

**Demote-path note (parity with A27's precedent)**: no
modal-translation route exists for the essence-side bridge (no
modal counterpart of `causeOfEssence`; same verdict as GAP-27/28);
a PSR candidate would relocate, not reduce. Attempt-analysis
recorded, not mechanically attempted.

**Status**: ⏳ open (§5 hypotheses; A36-candidate). Registry rows
1p25 (partial) / 1p25b (partial) / 1p24c (partial, shared with
GAP-29).

---

## GAP-31 — Determination-coverage bridge for P26/P27 (A37-candidate)

**Location**: `Ethica/Pars1/Propositions5.lean`, `prop_26_determinedByGod`
and `prop_27_noUndeterminedEffect` (explicit `hdetcover` hypothesis,
§5 form); registry rows 1p26 / 1p26b / 1p27.

**Issue**: P26's first half — whatever is determined (to act) was
necessarily so determined by God — routes God's universal efficient
causation (P16 Corollary I machinery: A27 + the GAP-21 `hbridge`)
onto the determined thing. But P16c1's quantifier runs over
`caditIntellectumInfinitum`, while "x is determined" is read in the
`Cause` vocabulary (`∃ c, Cause c x`). Connecting the two domains
needs the coverage bridge `hdetcover : ∀ x, (∃ c, Cause c x) →
caditIntellectumInfinitum x` — "whatever is causally determined
falls within the sphere of the infinite intellect". Same shape as
GAP-24's `hcover` (`InGod hexists x → caditIntellectumInfinitum x`),
but priced **from the antecedent**: priced from `InGod` + P15 it
would make the coverage unconditional (P15 holds of every thing),
collapsing P26's first half into P29's stronger claim
("omnia ex necessitate divinæ naturæ determinata") before its own
row is mechanised.

**Reading**: the coverage leap — a thing's causal determination is
the kind of fact the infinite intellect's sphere captures — is
P16's own gloss read over the determination vocabulary; the
commentary (Bennett 1984 §19 on P16; Curley's glosses) treats
exactly this quantifier-routing as the interpretive commitment.

**Resolution path**: commit the A37-candidate as a `CausalAxioms`
field, or derive it at the modal layer (a world-relative reading of
P16's gloss over `causeAt`). Either is a fresh Section III
commitment — a relocation, not an elimination.

**Demote-path note (parity with A27's precedent)**: no
modal-translation route exists for the determination-coverage bridge
(the modal layer translates `Cause` via A21 but has no
determination-coverage counterpart); a PSR candidate would
relocate, not reduce. Attempt-analysis recorded, not mechanically
attempted.

**Task 14 note**: the review's finding is now realized. P29's
determinism-content (`prop_29_allDeterminedByDivineNature`, row 1p29)
is exactly what the *unconditional* coverage would have delivered —
so the GAP-24 `hcover` bridge (InGod → caditIntellectumInfinitum,
A31-candidate) is priced **unconditionally** at row 1p29, composed
with P15 + A27 and the GAP-21 `hbridge` — with the fold-in
clarification that promotion of the A31-candidate to a
`CausalAxioms` field is **deferred** until the §6(a)–(d) protocol
executes (`hcover` remains an explicit §5 hypothesis). This confirms the pricing
decision above: had `hdetcover` been unconditional, it would have
preempted P29 before its own row was mechanised; instead P29 now pays
for the coverage where its own statement requires it. The
A31-candidate's promotion trigger has fired (a downstream theorem
needs the coverage unconditionally) — see GAP-24 and the §6
promotion protocol.

**Post-P29 derivability note (Task 14 fold-in)**: with the GAP-24
`hcover` priced unconditionally at row 1p29, the A37-candidate
(`hdetcover`) is now **derivable**: under P15's monism every thing
is in God, so the antecedent `∃ c, Cause c x` is dead — P15 + the
unconditional `hcover` + A27 + the GAP-21 `hbridge` deliver
`Cause (god hexists) x` for every `x` (exactly row 1p29's second
conjunct), which subsumes `hdetcover`'s conditional content. The
derivability is recorded, NOT executed: rows 1p26 / 1p26b / 1p27
keep their antecedent-priced form (a follow-up may re-price them;
doing so now would churn the §5 discipline for no mechanisation
gain).

**Status**: ⏳ open (§5 hypothesis; A37-candidate). Registry rows
1p26 / 1p26b / 1p27 (partial, GAP-31 + GAP-21). **M1 gate ruling
(D7, 2026-12-10, owner)**: **keep** the antecedent-priced form —
the post-P29 derivability above stays recorded, no proof rewrites;
revisit only if a downstream theorem blocks on this form. **M2 note
(2026-12-10)**: the A31 sibling of the `hcover` pattern *was*
promoted at M2 start (DECISIONS D9 — its trigger had fired); the
A37-candidate itself stays §5-priced per this ruling, which is
unaffected by the promotion.

**§5-discharge sweep (2026-12-20): discharge REVERTED.** The sweep
proved `hdetcover` inline (from `CausalAxioms.ax_inGod_under_infinite_intellect`
+ `prop_15_omneInDeo`; the engine, not the proof, was sound) and
removed it from `prop_26_determinedByGod`,
`prop_26_notSelfDetermining` and `prop_27_noUndeterminedEffect` — but
that silently overrode owner decision **D7** above ("keep the
antecedent-priced form; no proof rewrites"). Review flagged the
override; the discharge is **reverted** (the three theorems keep
`hdetcover`, registry rows 1p26/1p26b/1p27 keep GAP-31). D7 stands.
If the owner wants the discharge applied, it is a one-line re-ruling;
the availability is recorded at GAP-70.

---

## GAP-32 — P28's finite-mode route: coverage, identification, and the Init.WF regress machinery

**Location**: `Ethica/Pars1/Propositions5.lean` — `prop_28_finiteIsMode`
(explicit `hfinnotgod`), `prop_28_onestep` / `prop_28_regress` /
`prop_28_notWellFounded` (explicit `hfincover` + `hfinroute`);
registry rows 1p28 / 1p28a / 1p28b / 1p28c / 1p28d; vocabulary rows
ont-finitaDeterminateExistens / ont-sequiturModificationeFinita.

**Issue**: P28 is the finite-mode causal chain — the row the review
§3.1 soundness fix protects (A4ₛ / A5ₛ substance-restricted so that
mode-causation stays unconstrained; P28 is where that unconstrained
space is priced). What the register delivers on its own:

- the *mode-classification* step and the *exclusion* step are
  derivable (rows 1p28a / 1p28b): a finite thing is a mode (P4 +
  P14, under `hfinnotgod`), and a mode follows neither from an
  attribute's absolute nature (P21's contrapositive) nor from an
  attribute as modified in P22's sense (P22's contrapositive) — P24
  (`¬ involvesExistence`, GAP-29's `hD1inSe`) composed with the
  GAP-27 persistence hypotheses `hpersist` / `hpersistMed` (A33-candidate).
  This is why the finite side gets its own follows-from primitive
  (`sequiturModificationeFinita`) rather than reusing
  `sequiturModificato` — that primitive's modification is
  infinite-and-eternal by intended reading, and sharing it would
  block P28's finite modes with P21/P22's own machinery;
- the residual commitments are **three** fresh §5 hypotheses, kept
  separate per the `hpersist`/`hpersistMed` pattern:
  * `hfinnotgod` — finiteness excludes God (Def. VI's "absolute
    infinity" applied to the new unconstrained
    `finitaDeterminateExistens` field) — A38-candidate;
  * `hfincover` — the finite-mode coverage: every finite thing
    follows from an attribute of God through some finite
    modification — the finite-side sibling of GAP-28's `hextcover`
    (A34-candidate) and GAP-24's `hcover` (A31-candidate) —
    A39-candidate;
  * `hfinroute` — the finite-side order-of-reasons → causes bridge:
    a finite-modification follower is *caused* by the finite
    modification (`sequiturModificationeFinita x y → Cause y x`) —
    the GAP-21 `hbridge` shape (A28-candidate) one level down, the
    demonstratio's own identification "hæc causa sive hic modus" —
    A40-candidate.

**Attempt-analysis (the regress machinery, Task 13)**: the one-step
form is the load-bearing §5 pricing; everything beyond it is
*proved*, in Lean CORE's `Init.WF` (no Mathlib):

- the *infinite-descent chain* (`prop_28_regress`,
  `∃ f : Nat → Thing, f 0 = x ∧ ∀ n, finitaDeterminateExistens (f n)
  ∧ Cause (f (n+1)) (f n)`) is a corollary of the one-step by
  `Nat.rec` + `Classical.indefiniteDescription`
  (`wf_descent_chain`, row 1p28e) — every link is the one-step
  commitment applied again (the demonstratio's "per eandem
  rationem"), so the regress adds **no new commitment**;
- the *non-well-foundedness* form (`prop_28_notWellFounded`,
  `¬ WellFounded (fun a b => finitaDeterminateExistens a ∧ Cause a b)`)
  follows from the chain through `Acc`'s own induction principle
  (`wf_chain_refutes_acc`, row 1p28f). Mechanical finding: the
  chain, not mere predecessor-existence, is what refutes
  accessibility — `∀ a, ∃ b, Rc b a` alone does NOT contradict
  `Acc` (accessibility is inductively defined and is
  refutation-resistant without a ¬`Acc` seed: from `h : Acc R a` and
  `R b a` one derives `Acc R b`, never `False`). The chain refutes
  it because the chain *is* the object over which `Acc`'s induction
  is discharged: at the chain's origin the induction hypothesis
  applied to the successor yields the negation of the chain's own
  existence. Hence option (a)'s `¬ WellFounded` encoding is *proved*,
  not asserted, with the chain form (row 1p28c) as the load-bearing
  intermediate;
- a counter-model is NOT required at this stage (the task prices
  the one-step as a §5 hypothesis, and the chain/WellFounded forms
  consume exactly the same hypotheses).

**Reading**: Spinoza's own demonstratio prices the finite-side
coverage and the causa/identification silently; Bennett 1984 §19 and
Curley both flag the "quatenus modificatum est modificatione quæ
finita est" step as where P28 exceeds what the stated register
delivers. The otherness clause ("ab *alia* causa") is additionally
flattened: `Cause` is not assumed irreflexive, so `y ≠ x` is not
derivable (the GAP-22 family).

**Resolution path**: promote `hfinnotgod` / `hfincover` / `hfinroute`
to `CausalAxioms` fields as A38/A39/A40 following the §6 promotion
protocol, or derive them at the modal layer / a
`hasAttribute`-relativised finiteness layer (the GAP-26 family's
resolution path). Either is a relocation, not an elimination.

**Demote-path note (parity with A27's precedent)**: no
modal-translation route exists for the finite-side follows-from
primitive (same verdict as GAP-27/28); a PSR candidate would
relocate, not reduce. Attempt-analysis recorded (above), not
mechanically attempted for the §5 hypotheses themselves.

**Status**: ⏳ open (§5 hypotheses; A38/A39/A40-candidates). Registry
rows 1p28 / 1p28a / 1p28b / 1p28c / 1p28d (partial, GAP-32;
1p28b additionally GAP-27 + GAP-29).

---

## GAP-33 — P29's contingency half ("nullum datur contingens")

**Location**: `Ethica/Pars1/Propositions6.lean`, the header of
`prop_29_allDeterminedByDivineNature`; registry row 1p29.

**Issue**: P29's first half — "In rerum natura nullum datur
contingens" — and the demonstratio's running modal contrast
("impossibile, non vero contingens") need *contingency/necessity*
modal vocabulary: a contingency predicate (or its necessitation
dual) over things. The base layer has no such vocabulary: `Eternal`,
`involvesExistence`, and the `Cause` cluster do not distinguish
contingent from necessary existence-status; the modal layer of
GAP-7 (`ModalEthicaWorld`, `existsAt`, the substantive A3) is the
natural home. The demonstratio itself concludes the *equivalence* —
"omnia ex necessitate divinæ naturæ determinata sunt … nullumque
datur contingens" — so the determinism claim (mechanised, row 1p29)
is the load-bearing content; the contingency half is deliberately
NOT faked.

**Resolution path**: at the modal layer, define the contingency
status (e.g. `Contingens x := ∃ w, existsAt x w ∧ ∃ w', ¬ existsAt
x w'`, or a necessitation predicate tied to A3's substantive form)
and derive the modal reading of the determinism claim — a fresh
modal-layer commitment or a relocation of the GAP-7 machinery's
use, not an elimination.

**Status**: 🟡 **partially closed via the modal layer** (Task 16).
The modal layer now HAS the contingency vocabulary the gap asked
for: `Contingens x := (∃ w, existsAt x w) ∧ (∃ w, ¬ existsAt x w)`
(`ModalForm.lean`, row ont-Contingens — the P33 Scholium I
world-quantifying reading of "contingens"), and the no-contingency
fragment falls out of the P29 §5 pricing: `prop_29_noContingent`
(`ModalForm.lean`, row mprop_29_noContingent) proves `¬ Contingens x`
for every thing, via `prop_35_modal` (everything exists at every
world). This is modal collapse — and it is Spinoza's own
necessitarianism ("omnia ex necessitate divinæ naturæ"). Still open
within GAP-33: (a) the scholium's finer two-mode distinction —
necessary *ratione suæ essentiæ* vs *ratione causæ* — is not encoded
(the single `Contingens` predicate does not carry the
per-essence/per-cause split); (b) the scholium's epistemic reading
of "contingens" ("respectu defectus nostræ cognitionis") awaits the
idea/ideatum machinery — GAP-34's family. Registry row 1p29 (partial,
GAP-21 + GAP-24 + GAP-33); the determinism half plus the modal
no-contingency fragment are mechanised.

---

## GAP-34 — P30's comprehension-reality bridge (A6; row 1a6)

**Location**: `Ethica/Pars1/Propositions6.lean`, `prop_30_nothingButGod`
(doc comment); registry row 1p30; placeholder row 1a6.

**Issue**: P30's demonstratio opens with A6 — *idea vera debet
convenire cum suo ideato … id quod in intellectu objective
continetur, debet necessario in natura dari* — the
comprehension-reality bridge: whatever is contained in the intellect
(objectively) must be given in nature. The register then had no
comprehension predicate (no idea/ideatum relation, no "objectively
contained in" relation) — `objContinetur` and A45 were built later (the
M3 note below; D17), and the relation-inventory entry `comprehendit` is
now homed there (the M4 note below) — and row 1a6 is a `True` placeholder (Pars
II idea/ideatum machinery). Under P15's monism the nature-side
classification ("in natura non nisi una substantia datur nempe Deus
nec ullæ aliæ affectiones quam quæ in Deo sunt") holds of
*everything*, so the mechanisable content is the classification
itself (`∀ x, x = god hexists ∨ Mode x`, stated unconditionally per
the P27 dead-antecedent precedent); the comprehension half — and the
finitus/infinitus intellect distinction — awaits the A6 machinery.

**Resolution path**: Pars II idea/ideatum machinery (A6's
substantive form) with an objective-content relation over the
intellect's ideas; the intellect-as-mode classification (GAP-16) is
the adjacent prerequisite. The GAP-16 family and row 1a6 carry the
same territory.

### M3 Task 1 (D15) — the comprehension build: what closed, what remains

**Built** (commit `feat(m3): D15 — objective containment + A6`):
`objContinetur` as a base-layer `EthicaWorld` vocabulary field (row
`ont-objContinetur`) and **A6 as the Section III commitment A45**
(`Pars2Comprehension.ax6_ideaAgreesWithIdeatum`,
`∀ i x, Idea i → (objContinetur i x ↔ ideaOf i x)`), with
`docs/auxiliary_axioms.md` §III.E as its register entry.

**Closed**: the *agreement* half — the register can now say that an
idea's objective content is its ideatum, and two theorems consume it
for real (`prop_238_commonNotionsAdequate`, `prop_243_trueIdeaKnowsItself`
each derive an `objContinetur` conjunct). Row 1a6: blocked → **partial**
(the Pars I placeholder field stays `True`; Pars I has no idea
vocabulary).

**Absorbed, not closed** (recorded finding): A6's P30 gloss *"id quod
in intellectu objective continetur, debet necessario in natura dari"*
is **monism-absorbed**. Its nature-side predicate would be `InGod`,
which `prop_15_omneInDeo` proves of *every* thing; a field carrying
the clause could be discharged by P15 alone, i.e. it would be fake
content. Under P15's monism A6's reality-direction is a theorem, and
only its agreement-direction carries content. The `vera` qualifier
stays unencoded for the same reason (no truth predicate at Pars I; the
Pars II `Vera`, D24, exists but is not used here).

**Remains open, and is NOT A6's to close** (the key negative result,
text-anchored): **adequacy transfer**. D4's EXPLICATIO —
*"Dico intrinsecas ut illam secludam quæ extrinseca est nempe
convenientiam ideæ cum suo ideato"* (`texts/ethica2_la.txt`,
DEFINITIONES IV) — defines an adequate idea by its INTRINSIC
denominations **while explicitly excluding the idea–ideatum
agreement**, which is precisely A6's content. A6's own content is the
agreement biconditional, and adequacy's intrinsic denominations are not
in its scope — so no A6 consequence derives them; the two re-route
targets (2p38's adequate idea of a
common property, 2p43's adequate idea-of-idea) keep their adequacy
steps priced, now as single narrow hypotheses named at their theorem
docs (GAP-43's `hcommIntrinseca`, GAP-44's `htransfer`), with the
existence/ideatum/containment halves DERIVED. **Idea individuation by
ideatum** (2p4's old `hideaObj`) is now committed separately as the
Section III principle **A46** (`Pars2Individuation.ax46_ideaIndividuatur`,
row `aux46`, D25; anchored 2p4/2p8s, witnessed in
`Ethica/Pars2/Models/IndividuationWitness.lean`) — relocated, not
derived from A6 (`convenire` is not identity). Also open: the Pars I
consumers (1p30, 2p11n) still do not route through the relation (P30's
antecedent is dead under P15).

**Status**: 🟡 **partial** — agreement half committed (A45);
individuation relocated to A46 (D25); adequacy transfer remains priced
(GAP-43, GAP-44, GAP-38).
Registry rows: 1a6 (partial), 1p30 (partial, GAP-16 + GAP-34), 2p38 /
2p43 (partial; notes updated).

### M4 note (D26) — the relation-inventory entry `comprehendit` is HOMED, not a missing field

The inventory's `comprehendit` entry closed as HOMED (no field, no axiom):
*comprehendere* is the register's containment verb, and P30's own
demonstratio supplies the substitution — *"id quod in intellectu objective
continetur"* is `objContinetur`, the base-layer field built in the M3 note
above. The other occurrences are homed by the containment vocabulary's
other fields: 1p8s *"in alio comprehenditur"* → `inAnother` /
`conceivedThroughAnother` (Mode), 1p35d *"in ejus essentia … comprehendi"*
and 2p8 *"in Dei attributis comprehenduntur"* → `InGod`, 2p7s / 2p40s
*"sub … attributo comprehenditur"* → `Attribute`, 2p8 *"in Dei infinita
idea comprehendi"* → `ideaOf`, 2p8s *"in circuli idea comprehenditur"* →
`objContinetur`; 3p59's *"una comprehenderem"* is meta-linguistic. The
"Issue" paragraph above ("the register has no comprehension predicate")
and the P30 theorem doc's same sentence predate `objContinetur` and are
corrected in place. **Nothing in this gap's pricing changes**: the
comprehension half of P30 stays unmechanised because its antecedent is
dead under P15 (the absorbed finding), and the status stays partial.

---

## GAP-35 — P33's counterfactual ("could not have been produced otherwise")

**Location**: `Ethica/Pars1/Propositions7.lean`, `prop_33_noSecondGod`
(doc comment); `Ethica/Pars1/ModalForm.lean`
`prop_33_productionAtEveryWorld`; registry rows 1p33 / mprop_33.

**Issue**: P33's statement — *res nullo alio modo neque alio ordine
a Deo produci potuerunt quam productæ sunt* — is genuinely
counterfactual: the demonstratio reasons "si res alterius naturæ
potuissent esse vel alio modo ad operandum determinari ut naturæ
ordo alius esset, ergo Dei etiam natura alia posset esse quam jam
est" and terminates in the P14c1 uniqueness reductio. The
conditional itself ("things could have been otherwise") exceeds
both layers: the base layer has no counterfactual connective and no
production-order relation, and the modal layer (S5 with
`existsAt` / `causeAt` and world-invariant classification
predicates) has no "divine nature otherwise" object to quantify
over — the divine nature is not world-relative at this layer, so
"God's nature different at another world" is not even statable.
The *order*-clause ("neque alio ordine") additionally needs a
production-order vocabulary (the GAP-22 family's territory).

**What is mechanised instead** (disclosed, not faked):
- the demonstratio's *terminal* step — no second god: any `IsGod`
  coincides with the named God (P14 Corollary I via the named
  witness; `prop_33_noSecondGod`, row 1p33);
- the *necessity* premises — rows 1p16 / 1p29 (the follows-from and
  divine-causation machinery);
- the S5 *fragment* — production by a world-universal cause holds
  at every world (`prop_33_productionAtEveryWorld`, row mprop_33,
  via A21) — so no world realizes an alternative production *by a
  world-universal cause*.

**Resolution path**: modal-layer counterfactual machinery — either
(a) a counterfactual conditional operator over `ModalEthicaWorld`
accessibility (with the divine nature made world-relative as an
object, which requires re-relativising predicates the layer
deliberately keeps world-invariant — a Della-Rocca-line cost), or
(b) an S5 quantification over *alternative divine productions*
(`∃ w, ∃ x, existsAt x w ∧ ¬ ∃ c, causeAt c x w` is refutable via
A21 + a world-universal cause, but "same x, different order" needs
a production-order relation). Either is a fresh commitment — a
relocation, not an elimination.

**Status**: ⏳ open. Registry row 1p33 (partial, GAP-35) and row
mprop_33 (partial, GAP-35); scholia quoted-not-formalised (rows
1p33s1 / 1p33s2).

---

## GAP-36 — P36's essence→effect productivity bridge (A41-candidate)

**Location**: `Ethica/Pars1/Propositions7.lean`,
`prop_36_effectFollows` (explicit `hproductivity` hypothesis, §5
form); registry row 1p36.

**Issue**: P36's demonstratio — *quicquid existit, Dei naturam
sive essentiam certo et determinato modo exprimit (per
corollarium propositionis 25) hoc est (per propositionem 34)
quicquid existit, Dei potentiam quæ omnium rerum causa est, certo
et determinato modo exprimit adeoque (per propositionem 16) ex eo
aliquis effectus sequi debet* — needs the step from "x is a
determinate expression of the divine nature/power" to "some effect
follows from x". This is the general definitional-consequence
principle (the GAP-17 crunch behind A27) applied *one level down*:
not from the divine nature to what follows from it (A27's
committed form), but from a thing's own determinate expression to
what follows from *it*. The base layer cannot deliver it: the
sequitur-family primitives run from God's nature/attributes to x,
never from x onward, and no axiom makes every existing thing
productive. The "expression" half itself ("certo et determinato
modo exprimuntur", P25c's refinement) awaits the hasAttribute
machinery — GAP-16.

**Mechanised form**: `hproductivity : ∀ x, sequiturAbsolutaNatura
x → ∃ y, Cause x y` — the follows-from fact (delivered
unconditionally by the P29 machinery: P15 + the GAP-24 `hcover` +
A27) upgraded to x's own effectivity, read in the `Cause`
vocabulary ("x causes some y"). The "existit" antecedent is
absorbed per the P27/P30 precedent (under P15's monism every thing
is in scope), with disclosure.

**Resolution path**: commit the A41-candidate as a `CausalAxioms`
field, or derive it at the modal layer (a world-relative reading
of "from x, effects necessarily follow" — via A21: `∀ w, ∃ y,
causeAt x y w` from a world-universal production reading of x's
expression). Either is a fresh Section III commitment — a
relocation, not an elimination.

**Demote-path note (parity with A27's precedent)**: no
modal-translation route exists for the productivity bridge (the
modal layer has no "expression of" relation); a PSR candidate
would relocate, not reduce. Attempt-analysis recorded, not
mechanically attempted.

**Status**: ⏳ open (§5 hypothesis; A41-candidate). Registry row
1p36 (partial, GAP-36; the GAP-24 coverage it composed with was
promoted to the A31 field at M2 start — DECISIONS D9 — and is no
longer a gap of the row).

---

## GAP-37 — Pars II stated-axiom encoding shortfalls (A1'/A2'/A3'/A4'/A5')

**Location**: `Ethica/Pars2/Ontology.lean` — the `Pars2Axioms` class
(fields `ax21`–`ax25`); registry rows 2a1–2a5.

**Issue**: Pars II's five stated axioms are encoded as typeclass
fields (stated axioms, not Section III commitments), but four halves
exceed the base vocabulary and are quoted-and-disclosed rather than
mechanised, following the honest-labelling rule:
- **2a1** second half — *"ex naturæ ordine tam fieri potest ut hic et
  ille homo existat quam ut non existat"*: a *possibility* claim
  about the order of nature; no possibility operator at this layer
  (the modal layer's world machinery is the natural resolution
  path).
- **2a2** — *"Homo cogitat"* is encoded as the composite individual
  being a mode of thinking; the mind/body decomposition that would
  split the thinking-half off the composite is downstream (2p11–2p13).
- **2a3** second half — *"At idea dari potest quamvis nullus alius
  detur cogitandi modus"*: same possibility-shape as 2a1's second
  half. Also NOT carried: the intentionality of the required idea
  (*"idea rei amatæ"* — of the thing loved), which is the idea/ideatum
  machinery (GAP-34's family).
- **2a4** — the *sentimus* half ("we feel/perceive") is absorbed into
  the statement's evidential force; the perceiver machinery is
  2p12–2p19 territory (and GAP-34's family).
- **2a5** — *sentimus* and *percipimus* are carried by the single
  `percipitur` primitive (two verbs read as one felt-perception
  relation).

**Resolution path**: the possibility-claims (2a1/2a3 second halves)
wait for a Pars II modal/possibility layer; the intentionality and
perceiver halves wait for the idea/ideatum machinery (GAP-34) and the
2p11–2p13 mind/body arc. All are disclosures, not silent drops.

**Status**: ⏳ open (disclosure register for the Pars II axiom
encodings). Registry rows 2a1–2a5 (partial, GAP-37). Pars II
propositions are NOT yet mechanised; this GAP prices the encoding
shortfalls of the ontology module itself.

---

## M2 composition note — the Pars II / Pars I hub (DECISIONS D10)

Pars II propositions compose with Pars I machinery through a single
hub class, `Pars2CausalWorld (Thing) extends CausalWorld Thing,
Pars2World Thing` (`Ethica/Pars2/Composition.lean`). Why: theorems
like 2p10 and 2p7 need both worlds, and two *ambient* instances would
give two non-defeq `EthicaWorld` paths — the diamond class
`ModalForm.lean` documents (which is why the modal layer had to
re-elaborate consumed theorems inside its callers). The hub makes the
sharing structural: Lean 4.13's structure flattening dedupes the
common `EthicaWorld` ancestor, so the hub keeps ONE `EthicaWorld` path
(through the `CausalWorld` parent) and the two parent projections are
defeq — kernel-witnessed by `rfl` in `Composition.lean` and in the
construction model `Ethica/Pars2/Models/HubUnit.lean` (built over the
`SingleSubstance` world). The documented fallback (instance-quantified
`Pars2Axioms` halves per the A31 precedent) was priced and NOT needed.

Defeq discipline at consumers: theorems written at bare
`[CausalWorld Thing]` strength (e.g. `prop_29_allDeterminedByDivineNature`)
apply under the hub with their instance paths unified at the call site
— 2p5/2p6 (`Propositions.lean`) are the first load-bearing users; 2p7
(`prop_27_parallelism`) is the third — its hub-consumed derivation
(`prop_23_ideasOfFollowers`, P15 + the A31 field) sits inside the
parallelism's packaged idea-existence halves. A
drift-guard pair at the bottom of `Composition.lean` (the MIN-1
guard) pins `InGod` to its raw unfolding (`Iff.rfl`) and to the A31
field's antecedent, so any `InGod`/world reshape breaks the build
instead of silently decoupling the A31 field.

---

## GAP-38 — Pars II P2p1–P2p6 demonstratio leaps (§5 pricings)

**Location**: `Ethica/Pars2/Propositions.lean` —
`prop_21_thoughtAttribute`, `prop_22_extensionAttribute`,
`prop_23_ideasOfFollowers`, `prop_24_divineIdeaUnique`,
`prop_25_formalBeingCausedByGod`, `prop_26_modesCausedByGod`; registry
rows 2p1–2p6 (scholia/corollary rows 2p1n / 2p3n / 2p6c are
quoted-not-formalised). Composition rides the D10 hub.

**Issue**: the demonstratios of Pars II's first six propositions leap
where the committed register has no machinery:

- **2p1 / 2p2** — *"Competit ergo Deo (per definitionem 5 partis I)
  attributum cujus conceptum singulares omnes cogitationes
  involvunt"*: the demonstratio lifts "singular thoughts express the
  divine nature in a certain and determinate way" (the P25c route) to
  an *attribute* of God. The lift needs the attribute-of-modes
  `hasAttribute` machinery (GAP-16's machinery note) plus the
  commitment that the attribute is perceived by the intellect as
  constituting the essence (Def. IV of Pars I). Priced as the §5
  hypotheses `hexpr` / `hext` (`∃ a, Cogitatio/Extensio a ∧
  intellectPerceivesAsEssence (god hexists) a`); the `Substance`
  half of `Attribute` is derived from `IsGod.1`, so the theorems pair
  the priced half with a derivable one — not restatements. NOT
  carried: the D6-of-Pars-I half (*"quod Dei æternam et infinitam
  essentiam exprimit"* — the `expressesEternalEssence` tie), same
  GAP-16 territory.
- **2p3** — the demonstratio's *"formare potest"* possibility step and
  its P35 possibility→actuality bridge (*"omne id quod in Dei
  potestate est, necessario est"*) are compressed into the §5
  idea-forming bridge `hideaform` (`∀ x, caditIntellectumInfinitum x →
  ∃ i, Idea i ∧ ideaOf i x`), whose antecedent is *provable* (P15 +
  the A31 field), so the theorem delivers ideas of every thing in God
  (`prop_15_omneInDeo` for the "non nisi in Deo" half). The
  possibility operator itself is GAP-37's family; the essence half
  (*"tam ejus essentiæ"*) is not statable — essences are not Things
  (GAP-30's machinery note). The "omnium quæ … sequuntur" scoping is
  dead under P15 + A31 and absorbed per the P27/P30 precedent
  (disclosed in the theorem's doc comment).
- **2p4** — the uniqueness content (*"unica tantum esse potest"*)
  was priced as the §5 individuation bridge `hideaObj` (ideas are
  individuated by their ideata — A6 territory, GAP-34's family).
  **M3 individuation build (D25)**: the Latin has **no verb**
  *individuat* (the relation-inventory regex matched the noun
  *individuum*; see `docs/relation-inventory.md` and A46's text
  finding); what 2p4 presupposes is a principle, now the Section III
  class field **A46** `Pars2Individuation.ax46_ideaIndividuatur`
  (`∀ i j x, Idea i → Idea j → ideaOf i x → ideaOf j x → i = j`; row
  `aux46`), anchored in 2p4's *unica* and 2p8s's *distinguantur*. The
  `hideaObj` hypothesis is **gone from the signature** — the theorem
  now takes `[Pars2Individuation Thing]` and DERIVES the uniqueness
  conjunct from A46. It is NOT derived from the prior register
  (`ideaOf` is unconstrained; `convenire` is not identity), so the
  content still rests on a named commitment, now visible and
  witnessed instead of anonymous. The demonstratio's own cited steps
  are mechanised (row 1p30's classification; 1p14c1 via
  `prop_14_onlyGodIsSubstance`), but neither distinguishes *ideas*;
  the in-God halves are provable (P15) and stated alongside. Witness:
  `Ethica/Pars2/Models/IndividuationWitness.lean` (`Idea` has two
  distinct members, `ideaOf` two distinct fibres, the principle holds,
  2p4 fires at an arbitrary idea of God; rows `cm2p4_*`). The theorem
  remains `partial` (route/difference and the cardinality clause
  *infinita infinitis modis*, GAP-18's family, not encoded).
- **2p5 / 2p6** — the *"quatenus"* causal attribution (*"Deum quatenus
  tantum ut res cogitans … pro causa agnoscit"* / *"quatenus tantum
  sub illo attributo … pro causa habent"*) needs attribute-indexed
  causation: GAP-18's resolution path (b) (a parameterised
  consequence/attribution relation) plus the hasAttribute machinery
  (GAP-16). Mechanised: the *caused-by-God* half, delivered by
  consuming the P29 machinery (`prop_29_allDeterminedByDivineNature`)
  **through the composition hub** — the composition's first
  load-bearing defeq test. The ideatum-cause half of 2p5 (*"non ipsa
  ideata … pro causa efficiente agnoscunt"*) awaits the idea/ideatum
  machinery (GAP-34); the *second* demonstratio's genus tie
  (*"esse formale idearum modus est cogitandi (ut per se notum)"*) is
  deliberately not axiomatised (the `Idea` field doc's disclosure).

**Resolution path**: the hasAttribute machinery (GAP-16's) closes the
2p1/2p2 expressibility pricing and the 2p5/2p6 attribution halves; the
idea/ideatum machinery (GAP-34) closes 2p3's formability; 2p4's
individuation is now the Section III principle A46 (D25, row `aux46`)
— relocated from a §5 hypothesis into a named witnessed field, not
derived from the prior register; the parameterised causal attribution
(GAP-18(b)) closes the quatenus halves. Each is a relocation into named
machinery, not an elimination.

**Status**: ⏳ open (§5 hypotheses; GAP-38). Registry rows 2p1–2p6
(partial, GAP-38; 2p4 additionally GAP-34; 2p3 additionally GAP-30);
rows 2p1n / 2p3n / 2p6c deferred (quoted, the 1p19n pattern).

---

## GAP-39 — 2p7's order-bridge (the parallelism pricing)

**Location**: `Ethica/Pars2/Propositions.lean`,
`prop_27_parallelism`; registry rows 2p7 / 2p7c / 2p7n; counter-model
bench `Ethica/Pars2/Models/ParallelismBench.lean`. Composition rides
the D10 hub.

**Issue**: 2p7 (*"ordo et connexio idearum idem est ac ordo et
connexio rerum"*) is the parallelism theorem, and its *demonstratio*
is one line: *"Patet ex axiomate 4 partis I. Nam cujuscunque causati
idea a cognitione causæ cujus est effectus, dependet."* — verified at
the PROPOSITIO VII marker of `texts/ethica2_la.txt`: the demonstratio
cites **Axiom 4 of Pars I**, not an axiom of Pars II (A4ₛ is already
committed: `Cause c e → intelligibleThrough e c`). The demonstratio's
step lifts the effect's cognitive dependence from things to the
*ideas* of the things; nothing in the committed register performs
that lift, and the proposition's "idem est" additionally asserts the
*coincidence* of the two orders (the scholium's *"unum eundemque
ordinem sive unam eandemque causarum connexionem"*), not just one
preservation direction. There is no idea-side order relation in the
register beyond `intelligibleThrough` applied between ideas (ideas
are Things — modes of thinking), so the bridge must be priced.

**Pricing (options considered, recorded in the theorem's doc
comment)**:

(a) *Trivial definitional idea-order* (`IdeaOrdo i j := ∃ c e, Cause
    c e ∧ ideaOf i e ∧ ideaOf j c`) — the theorem would be a
    tautology; rejected as information-free.
(b) *Forward bridge only* — exactly what the demonstratio's A4-read
    licenses, but it under-delivers "idem est" (the scholium states
    the coincidence); recorded as the fallback, not chosen.
(c) *Biconditional bridge as TWO separate §5 hypotheses* —
    `hideaord` (forward: `∀ c e i j, Cause c e → ideaOf i e → ideaOf
    j c → intelligibleThrough i j`) and `hideaordConv` (converse:
    `∀ c e i j, Idea i → Idea j → ideaOf i e → ideaOf j c →
    intelligibleThrough i j → Cause c e`) — kept separate per the
    `hpersist`/`hpersistMed` precedent, so a caller believing only the
    demonstratio's direction need not pay for the converse.
    **CHOSEN** — it encodes exactly the proposition's content with
    the converse's price visible at the typing surface. *Post-sweep
    (2026-12-20, GAP-70/D50)*: the converse `hideaordConv` was
    discharged as redundant (the theorem already assumes `hcause :
    Cause c e`) and is kept only as the lemma `hideaordConvB`; the
    forward `hideaord` stays priced (this option's substance).
(d) *New vocabulary field* (an `IdeaOrdo` relation plus constraint) —
    rejected: a vocabulary-then-axiom two-step adding typing surface
    without reducing the commitment; `intelligibleThrough` is already
    the register's conceptual-dependence relation and ideas are
    Things, so the idea-side relation needs no new primitive.
(e) *Section III axiom* on `CausalAxioms` (the A27-precedent route) —
    rejected on both legs of the A27 test: not structural (the
    demonstratio itself consumes only the A4-read forward half), and
    a class field would commit every causal world to the parallelism
    unconditionally, over-claiming beyond the text.

No promotion trigger has fired and none is anticipated inside the
mechanised arc: the bridges travel as §5 hypotheses (GAP-39), per the
hypothesis-premise discipline.

**Demote-path note (parity with the A27 precedent)**: no
modal-translation route exists on Pars II vocabulary — the Pars I
modal layer translates `Cause` (A21) but has no Pars II idea-layer
counterpart, and any Pars II possibility operator (the natural modal
reading of a "same order" claim) is GAP-37's family. A PSR-flavoured
candidate would relocate the commitment, not reduce it.
Attempt-analysis recorded, not mechanically attempted.

**Not carried (disclosed)**: the scholium's IDENTITY half —
*"modus extensionis et idea illius modi una eademque est res"* (a
mode of extension and the idea of that mode are one and the same
thing; note the canonical "idea corporis et corpus" phrasing is NOT
in the source files) — is NOT derivable from the register
(kernel-witnessed by `pointwiseIdentityFails`; the identity reading is
the stronger ontological reading of the scholium — interpretive, not
kernel-checked): witnessed by
`ParallelismBench.lean`, a two-element world satisfying the full
register (Pars1Axioms + CausalAxioms + Pars2Axioms on the hub) AND
the priced `hideaord` bridge (the converse was discharged in the
sweep), on which the parallelism theorem applies
non-vacuously (`parallelismInstance`) while the pointwise identity
fails (`pointwiseIdentityFails`: the mode `false` and its idea `true`
are distinct things). The missing machinery is exactly `ideaOf`'s
unconstrained individuation — GAP-34's family (row 1a6, A6
territory). The idea-level *causal* reading of the order (each idea
caused by another idea — 2p9's "ordo et connexio idearum idem est ac
ordo et connexio causarum") is deliberately not the 2p7 encoding; it
needs the 1p28 chain plus the 2p5/2p6 attribution machinery and is
row 2p9's route.

**Modal disposition**: stated non-modal, explicitly (theorem doc
comment): "idem est" is an identity-of-order claim, the demonstratio
derives it from A4's epistemic dependence, and no
necessity/possibility operator occurs; the Pars I modal layer's A21
already makes the thing-side world-invariant, so any modal reading
would be the necessitarian collapse (GAP-33's family), not new
content. No ModalForm fragment added.

**Status**: ⏳ open (§5 hypotheses; GAP-39). Registry rows 2p7 / 2p7c
(partial, GAP-39); row 2p7n deferred (quoted, the 1p19n pattern);
counter-model bench rows cm2p7_parallelismInstance /
cm2p7_pointwiseIdentityFails (kernel-checked).

---

## GAP-40 — the human-mind arc (2p8–2p13): demonstratio leaps, the identity-vs-representation reading, and the non-existence scope

**Location**: `Ethica/Pars2/Propositions.lean` —
`prop_28_ideasOfSingularThings`, `prop_29_ideaExistingCausedByGod`,
`prop_29c_objectCognition`, `prop_210_substanceNotEssenceOfMan`,
`prop_210c_homoIsModeInGod`, `prop_211_humanMindConstitutedByIdea`,
`prop_211c_mindWithinInfiniteIntellect`,
`prop_212_objectPerceived`, `prop_213_mindObjectIsBody`; registry
rows 2p8–2p13 (+ corollaries/scholia rows 2p8c / 2p8n / 2p9c /
2p10n / 2p10cn / 2p11n / 2p12n / 2p13c / 2p13n). Composition rides
the D10 hub; new vocabulary `Mens` (row ont2-Mens).

**Issue**: the human-mind arc's demonstratios leap where the committed
register has no machinery:

- **2p8** — the distinguishing subject, ideas of things that DO NOT
  EXIST (*"non existentium"*), has no existence predicate to negate:
  all Things are; the corollary's duration-existence machinery
  (*"earum ideæ etiam existentiam … involvent"*) is D5's territory.
  The scope is NOT a dead antecedent (nothing absorbs it) — it is
  unstatable and disclosed. What IS encoded is derived: both
  containment halves (the idea half via 2p3's `hideaform` machinery
  through the hub; the formal-essence half via P15).
- **2p9** — the *"quatenus"* chain ("not quatenus infinite but
  quatenus affected by another idea … and so on to infinity") needs
  idea-indexed causal attribution (GAP-18(b)) plus the idea/ideatum
  machinery (GAP-34); mechanised: the caused-by-God half (the P29
  route through the hub, the 2p5/2p6 pattern). The infinite regress
  clause additionally needs the 1p28 chain lifted to ideas.
- **2p10** — "esse substantiæ" is not a Thing (GAP-30's machinery
  note); the mechanisable content is exactly the demonstratio's own
  reductio consequence, delivered from the two committed fields
  (A13 + 2a1): `∀ x, Homo x → ¬ Substance x`. The corollary's mode
  half is derived (P15 disjunct elimination + 2a1 + A9); the
  constitution phrasing (*"constitui a certis … modificationibus"*)
  is quoted.
- **2p11 / 2p13 — the identity-vs-representation reading, named**.
  Kernel fact and textual fact first, in separate sentences:
  (i) KERNEL FACT: the identity reading — the human mind IS the idea
  of its body — is not derivable from the register; kernel-witnessed
  by `pointwiseIdentityFails` in `Models/ParallelismBench.lean` (a
  full-register world where a thing and its idea are distinct).
  (ii) TEXTUAL FACT: the identity phrasing does not occur in the
  source files at 2p8–2p13 (the string *"mens humana idea corporis
  humani est"* is absent from `texts/ethica2_la.txt` at these
  markers — verified); 2p13 states the OBJECT relation
  (*"objectum … est corpus … et nihil aliud"*), 2p11 the constitution
  (*"primum quod actuale mentis humanæ esse constituit"*); the
  nearest textual anchors of the identity claim are 2p7s'
  *"una eademque est res"* and the downstream 2p21–2p23 idea-ideæ
  arc. (iii) ENCODED READING: what these demonstratios support is
  the constitution/representation reading — encoded via D2's
  `pertinetEssentiae i m` (2p11) and the object-uniqueness clause
  (2p13). The identity reading is NOT encoded; it is this gap's
  named open reading, and the missing machinery is exactly the
  `ideaOf` individuation — GAP-34's family (row 1a6, A6 territory).
  Pricing options for 2p11's bridge (recorded in the theorem doc):
  (a) identity encoding — rejected (not supported by the
  demonstratio; statable only as a hypothesis with the identity read
  into it); (b) constitution encoding via D2 — CHOSEN; (c) object-only
  encoding — rejected (under-delivers *"esse constituit"*).
- **2p11 (§5 hypothesis `hconstituiturIdea`)** — the demonstratio's
  leap (A2' modes of thinking → A3' idea-priority → the idea of a
  singular existing thing constituting the mind's being) needs the
  idea/ideatum machinery plus the D2 constitution tie; the two
  exclusion steps ride 2p8c's duration machinery and the
  infinite-mode machinery.
- **2p12 (§5 hypothesis `hmindpercipit`)** — the perceiver bridge
  (from "God's cognition quatenus constituting the mind" to "the mind
  perceives") is exactly the idea/ideatum + perception-as-idea
  machinery GAP-34's family prices (the A4'' disclosure already
  named it 2p12–2p19 territory). Options: (a) derive from 2p7's
  bridges + 2p9c — rejected (needs the idea/ideatum agreement;
  absent; would be a priced bridge in hypothesis clothing);
  (b) the perceiver bridge as one §5 hypothesis — CHOSEN; (c) a
  Section III axiom on `CausalAxioms` — rejected on the A27-precedent
  test (not structural; would over-commit every causal world).
- **2p13 (§5 hypothesis `hmindobject`)** — both demonstratio steps
  exceed the register: the positive half needs the idea/ideatum
  machinery to fix WHICH body is the mind's object; the *"nihil
  aliud"* half needs the P36-route + A5' chain lifted into the idea
  layer.

**Resolution path**: the idea/ideatum + individuation machinery
(GAP-34) closes 2p11's constitution pricing, 2p12's perceiver bridge
and 2p13's object-fixing; the existence-in-duration machinery (D5's
duration family) closes 2p8's non-existence scope; the
attribute/idea-indexed causal attribution (GAP-18(b)) closes 2p9's
quatenus chain. The identity reading, once GAP-34's machinery
exists, would still need its own pricing — it is not implied by
order-parallelism (kernel-witnessed) and not stated at these markers
(textually verified).

**Status**: ⏳ open (§5 hypotheses; GAP-40). Registry rows 2p8–2p13
(partial, GAP-40; 2p8's idea half additionally rides GAP-38's
`hideaform` pricing); rows 2p8c / 2p8n / 2p10n / 2p10cn / 2p11n /
2p12n / 2p13c / 2p13n deferred (quoted, the 1p19n pattern; 2p13c
Latin anchor only — Elwes omits the corollary).

---

## GAP-41 — the physical postulates' machinery (motion/rest, individuation, ratios; the POSTULATA encodings)

**Location**: `Ethica/Pars2/Postulata.lean` — the `Pars2Postulata`
class (fields `ax2post1`–`ax2post6`); registry rows 2post1–2post6;
vocabulary rows ont2-CorpusHumanum / ont2-parsCorporis /
ont2-Fluidum / ont2-Molle / ont2-Durum / ont2-afficiturExterno /
ont2-indigetAdConservandum / ont2-ExternumAd / ont2-impingit /
ont2-movetPotest / ont2-disponitPotest.

**Issue**: the six POSTULATA (stated after P2p13 — the text's own
pointer *"Postulata vide post 13 propositionem"*; registered as
stated postulates, kind `axiom`, rows 2post1–2post6 — NOT Section III
commitments, no `auxiliary_axioms.md` entry) are the physical-basis
commitments of the mind = idea-of-its-body reading, and their
encoding choices flatten the text everywhere the base layer lacks
mechanics:

- **post. 1** — *"plurimis (diversæ naturæ) individuis quorum
  unumquodque valde compositum est"*: "very many" → two distinct
  witnesses (the 2a4 two-witness precedent); "diverse nature" →
  distinctness (a nature-comparison over modes is absent —
  `sameNature` is substance-only, GAP-2's scope); "each one
  extremely complex" → unencoded (no recursive composition
  operator). The composition relation `parsCorporis` travels as
  vocabulary: D7's aggregate clause is deliberately unanalysed at
  this layer, and individuating an aggregate (what makes the parts
  ONE body) is exactly the missing machinery — D7's own second
  sentence is the resolution path.
- **post. 2** — the three kinds (fluid / soft / hard) travel as
  primitives; the motion/rest mechanics behind them (Lemma 3's
  territory: the parts whose motion-to-rest ratio is smallest are
  the hard ones) are absent — no motion/rest, speed/ratio
  vocabulary exists at this layer.
- **post. 3** — *"plurimis modis"* → two distinct affector
  witnesses; the *"et consequenter"* parts-to-whole derivation is
  not mechanised (the body-level affection is stated alongside the
  part-level one, not derived).
- **post. 4** — *"plurimis aliis corporibus"* → two distinct
  witnesses; *"continuo quasi regeneratur"* (continual
  regeneration) → unencoded (preservation-over-time is duration
  territory, D5's family).
- **post. 5** — the impinging relational core is carried
  (`impingit`); the surface-change and imprint machinery (*"ejus
  planum mutat et veluti … vestigia imprimit"* — the mechanical
  imagery the downstream 2p17c corollary runs on) is unencoded;
  *"sæpe"* (often) is unencoded (iteration/frequency machinery
  absent). This is the postulate whose physical-individuation
  content most exceeds the layer.
- **post. 6** — *"potest"* (can) → the capability reading (the
  modal reading waits for a Pars II possibility layer — GAP-37's
  family); *"plurimis modis … plurimisque modis"* → two distinct
  witnesses.

**Resolution path**: a Pars II physical layer — motion/rest and
speed primitives (post. 2/5/6's mechanics), a composition /
aggregate-individuation operator (D7's aggregate clause, post. 1),
and iteration/frequency machinery (post. 5's *sæpe*) — would close
the field-level shortfalls; the possibility reading of post. 6's
*potest* waits for the Pars II modal/possibility layer (GAP-37's
family). Each is a relocation into named machinery, not an
elimination.

**Constructibility note (M2 Task 5 — witness landed)**:
`Ethica/Pars2/Models/PostulateWitness.lean` is the satisfiability
witness: a SEVEN-element world (`god`; the human `body`; the three
post. 2 kinds `fluid`/`soft`/`hard`; two distinct external bodies
`ext1`/`ext2`) on which all six postulate fields are discharged
NON-VACUOUSLY (every "plurimis" gets distinct witnesses, the 2a4
two-witness precedent; post. 2's three kinds are three DISTINCT
parts) over the FULL committed register (`Pars1Axioms` +
`CausalAxioms` + `Pars2Axioms` on the D10 hub — the
`ParallelismBench` pattern; the ≥3-element requirement itself
kernel-checked by `postulateWitness_threeElements`). Kernel-checked
rows: `model-pars2PostulateWitness` / `cm2post_witnessFullStack` /
`cm2post_witnessThreeElements` (the fullStack theorem is named
`witness_fullStack` in Lean — short enough that the axiom audit's
`#print axioms` line does not wrap).
**Airtight caveat (disclosed)**: the set is satisfiable TODAY; a
future constraint on the still-unconstrained vocabulary could still
make it jointly inconsistent — rerun this witness after any such
change. The witness satisfies the ENCODED postulate fields, not the
text's full content (motion/rest mechanics, recursive composition,
surface-change machinery — the flattening disclosures above are
unaffected).

**Status**: ⏳ open (stated-postulate flattening disclosures;
GAP-41). Registry rows 2post1–2post6 (partial, GAP-41); model rows
`model-pars2PostulateWitness` / `cm2post_*` (kernel-checked
witness); vocabulary rows ont2-* as listed above.

---

## GAP-42 — the mind's self-knowledge arc (2p19–2p23): the affection/idea-of-idea pricings

**Location**: `Ethica/Pars2/Propositions.lean` —
`prop_219_mindKnowsBodyOnlyThroughAffections`,
`prop_220_ideaOfMindInGod`, `prop_221_ideaOfMindUnitedToMind`,
`prop_222_mindPerceivesAffectionIdeas`,
`prop_223_mindKnowsItselfThroughAffectionIdeas`; registry rows
2p19–2p23 (+ scholium row 2p21n). Composition rides the D10 hub;
the `afficitur`/`percipitur` machinery (the A4''/A5' vocabulary,
GAP-37's disclosure register) is load-bearing here for the first
time.

**Issue**: the 'mind knows the body through affections' cluster's
demonstratios leap where the committed register has no machinery:

- **2p19** — the demonstratio opens with the IDENTITY premise (*mens
  humana est ipsa idea sive cognitio corporis humani (per
  propositionem 13 hujus)*). Textual fact, then kernel fact, in
  separate sentences: (i) this is the FIRST marker downstream of the
  2p8–2p13 arc carrying the identity phrasing verbatim (Elwes: "the
  human mind is the very idea or knowledge of the human body"),
  attributed to 2p13 — GAP-40's textual survey covered only 2p8–2p13,
  where the phrasing is indeed absent; (ii) the identity is not
  derivable from the register — kernel-witnessed by
  `pointwiseIdentityFails` (`Models/ParallelismBench.lean`). The
  identity travels as GAP-40's named open reading (GAP-34's family
  the prerequisite), NOT as an encoding. Priced: §5 `hmediata` — the
  mind's perception of its object body routes exactly through a
  perceived affection (the demonstratio's "percipit ergo eatenus
  tantum" boundary, read as the biconditional `percipitur c ↔ ∃ f,
  afficitur c f ∧ percipitur f`); the perception half is DERIVED
  (2p12's machinery reused). Flattening: "mens … corpus cognoscit"
  read in the `percipitur` vocabulary (no binary knows-predicate; the
  A4'/A5' perceiver scope IS the mind's perceiving); the one-affection
  existential flattens "per ideas affectionum" (collective,
  idea-indexed); "nec ipsum existere scit" unstatable (no existence
  predicate — 2p8's precedent).
- **2p20** — DERIVED, not priced: the idea of the mind in God is 2p3's
  machinery applied to the mind itself (the mind is a Thing; P15 +
  the A31 field put it in the sphere — the dead-antecedent absorption
  precedent). The "eodem modo sequitur et refertur" clause is
  flattened to the shared-cause half (both the mind's idea and the
  mind caused by God — the P29 machinery); the attribute/idea-indexed
  mode of reference is GAP-18(b) + GAP-34's machinery, disclosed.
  This is the first delivery of the idea-ideæ machinery (2p21n's
  "idea ideæ" territory).
- **2p21** — the union relation IS the object-relation (the
  demonstratio's own identification: the mind is united to the body
  because the body is the mind's object). Mechanised: the two unions
  juxtaposed — the mind's constituting idea pertains to `m` with
  object `b` (2p11's `hconstituiturIdea` + 2p13's `hmindobject`
  pricings, GAP-40, reused), and the idea OF the mind has object `m`
  (derived, 2p20's machinery). The "eodem modo" as a relation BETWEEN
  the two unions is not further mechanisable (the union is the object
  tie itself — disclosed); the scholium's identity claim (*mentis
  idea et ipsa mens una eademque est res*) is quoted-not-formalised
  (row 2p21n) with the kernel fact (`pointwiseIdentityFails`) and the
  regress note ("sic in infinitum" — derivable level-by-level from
  2p20's machinery, not stated).
- **2p22** — the idea-ideæ perceiver bridge priced: §5
  `hmindpercipitIdeas` — the mind perceives the IDEA of each
  affection it perceives. Derived alongside: the idea `k'` of the
  affection (2p3's machinery applied to the affection) and the
  idea-of-idea `k''` of `k'` (the same machinery one level up; the
  regress is derivable level-by-level, two levels stated), both in
  God. Flattening: "in ipsa mente" read as the mind PERCEIVING the
  idea (the proposition's own verb); the `pertinetEssentiae` reading
  of idea-membership is the resolution-path alternative.
- **2p23** — the self-knowledge mediation priced: §5 `hselfpercipit` —
  the mind's self-perception routes exactly through the perceived
  affection-ideas (biconditional; the demonstratio's "eatenus tantum
  se ipsam novit"). The theorem DERIVES the perceived witness (via
  2p22's machinery), not merely assumes it, and packages the derived
  halves (the mind in God, P15; the idea of the mind in God and
  caused by God — 2p20's machinery + the P29 route). The
  demonstratio's negative half (the mind's own knowledge NOT referred
  to God quatenus constituting the mind's essence) is the unstatable
  quatenus attribution (GAP-18(b)), carried only through the bridge's
  shape; 2p16's nature-involving step (a downstream row, not
  mechanised at this date — NOW mechanised as `prop_216_…`, PACKAGING,
  GAP-66, row 2p16) is consumed only through the bridge (the 2p23
  bridge is unchanged by that row).

**Pricing discipline** (options recorded in the theorem docs): the
demonstratios' own routes (2p7's bridges + 2p9 + 2p20's same-manner
clause) were priced and REJECTED as derivations — each needs the
idea/ideatum agreement (GAP-34) or 2p16 (a downstream row; now row
2p16, GAP-66), so the "derivation" would be a priced bridge in
hypothesis clothing (the
2p12 option-(a) precedent); the Section III axiom option was rejected
on the A27-precedent test (per-mind, not structural). The §5
hypotheses travel per-theorem, kept separate (the
`hpersist`/`hpersistMed` precedent).

**Resolution path**: the idea/ideatum agreement + individuation
machinery (GAP-34) closes `hmediata`/`hmindpercipitIdeas`/
`hselfpercipit`; the attribute-indexed causal attribution (GAP-18(b))
closes the eodem-modo clauses; 2p16/2p17's mechanisation (the next
Pars II arc) replaces the 2p23 bridge's downstream half. Each is a
relocation into named machinery, not an elimination.

**Demote-path note (parity with the A27 precedent)**: no
modal-translation route exists on Pars II vocabulary (no Pars II
possibility layer — GAP-37's family); a PSR-flavoured candidate would
relocate, not reduce. Attempt-analysis recorded, not mechanically
attempted.

**Status**: ⏳ open (§5 hypotheses; GAP-42). Registry rows 2p19–2p23
(partial, GAP-42; 2p19/2p22/2p23 additionally ride GAP-38's
`hideaform` and GAP-40's `hmindpercipit` pricing; 2p20/2p23
additionally GAP-21's `hbridge` route); row 2p21n deferred (quoted,
the 1p19n pattern).

---

## GAP-43 — the common-notions arc (2p38–2p41): adequacy-bridge and kinds-classification pricings

**Location**: `Ethica/Pars2/Propositions.lean` —
`prop_238_commonNotionsAdequate`, `prop_239_commonHumanBodyAdequate`,
`prop_240_adequateFollowers`, `prop_241_kindsFalsityVerity`; registry
rows 2p38–2p41 (+ corollary/scholium rows 2p38c / 2p39c / 2p40n1 /
2p40n2); the three-kinds vocabulary rows (ont2-cognitioPrimiGeneris /
ont2-cognitioSecundiGeneris / ont2-cognitioTertiiGeneris, anchored to
the 2p40 scholium II as the definitional source — the NaturaNaturans
precedent). Composition rides the D10 hub; new Pars II vocabulary
`communeOmnibusPartiToti`, `communeHumanoExterno`, `sequiturExIdea`,
`cognitioPrimiGeneris`, `cognitioSecundiGeneris`, `cognitioTertiiGeneris`
(rows ont2-communeOmnibusPartiToti / ont2-communeHumanoExterno /
ont2-sequiturExIdea and the three kinds).

**Issue**: the common-notions arc's demonstratios leap where the
committed register has no machinery:

- **2p38** — the demonstratio's route is 2p7c (*"ejus idea … erit
  necessario in Deo adæquata"*) + 2p11c: 2p7c's adequacy machinery is
  GAP-34's territory (2p7's corollary is a downstream row, not
  mechanised) and the adequate-perception half rides GAP-40's
  `hmindpercipit` territory. Priced: §5 `hcommAdequata` — for a common
  property (`communeOmnibusPartiToti`) with a pertaining idea in a
  human mind, the mind perceives it and the idea is adequate.
  **M3 Task 1 (D15) re-route — tried and REPLACED, not retired**:
  2p7c is in fact already mechanised (`prop_27c_objectiveSequence`,
  row 2p7c) but delivers a formal→objective ORDER claim, whereas the
  demonstratio cites it for *"ejus idea … erit necessario in Deo
  adæquata"* — **the adequacy is not in the corollary's text**.
  Adequacy cannot be supplied by A6 either (D4's EXPLICATIO excludes
  the idea–ideatum agreement from adequacy — see GAP-34's M3 note), so
  the single M2 bridge is now TWO strictly narrower §5 hypotheses,
  `hcommIntrinseca` (the intrinsic-denomination step) +
  `hcommPercipitur` (the perception step), with the idea's existence,
  idea-hood, ideatum and its objective containment with `A` DERIVED
  (the last from A45). The real ground of the adequacy is the
  *commonness* of `A` — `communeOmnibusPartiToti`'s content. The
  NEGATIVE half (*"nec A alio modo potest concipi"*) is unstatable (no
  inadequate-conception predicate; `percipitur` is positive — the
  2p8-scope precedent). The corollary's common-notion EXISTENCE half
  rides Lemma 2 of the physical interlude (GAP-41's family) — row
  2p38c deferred.
- **2p39** — the same 2p7c adequacy leap plus 2p16's
  property-involving step (*"idea hujus affectionis proprietatem A
  involvet"*), both downstream rows; *"in mente adæquata"* read via
  `pertinetEssentiae` (the 2p11 constitution encoding; the 2p22
  percipitur alternative disclosed at GAP-40's named reading
  territory). Priced: §5 `hcommHumAdequata`. The corollary's aptitude
  comparison is reality-measure territory (the 2p13n precedent, row
  1p9 / D5's family) — row 2p39c deferred.
- **2p40** — the demonstratio is *"Patet"* (compressed): the
  adequacy-preservation across the idea-follow-relation
  (`sequiturExIdea`, new vocabulary, unconstrained — no axiom forces a
  follow-relation on ideas to preserve anything) is exactly the
  idea/ideatum machinery GAP-34's family prices. Priced: §5
  `hadequatSequuntur`. The demonstratio's divine-intellect clause's
  quatenus-constituting half is the unstatable quatenus attribution
  (GAP-18(b)); the unconditioned caused half is the P29 machinery (the
  2p20 precedent). Scholia I/II quoted (rows 2p40n1 / 2p40n2);
  scholium II's definitional content IS the three-kinds vocabulary.
- **2p41** — the kinds-classification packaging: first-kind knowledge
  is an idea that is NOT adequate, second/third kinds are adequate
  ideas (the demonstratio's own definitional move from the scholium's
  source-definitions to adequacy statuses). Priced: §5 `hkindsPrimi` /
  `hkindsSecTert` (kept separate per the `hpersist` precedent);
  *"unica falsitatis causa"* / *"necessario vera"* NOT faked — no
  falsity/verity predicate at this layer (2p34/2p35 ride A6, GAP-34's
  territory).

**Resolution path**: the idea/ideatum + adequacy machinery (GAP-34)
closes the 2p38/2p39 adequacy bridges and the 2p41 classification;
2p16's mechanisation closes the 2p39 property-involving half (2p16 is
now mechanised, row 2p16, GAP-66 — PACKAGING with its two bridges; the
2p39 property-involving step still needs its own bridge); GAP-18(b)
closes the quatenus half of 2p40's demonstratio; a constrained
follow-relation on ideas would relocate 2p40's bridge into named
machinery. Each is a relocation, not an elimination.

**Status**: ⏳ open (§5 hypotheses; GAP-43) — 2p38's bridge narrowed by
the M3 comprehension build (see its bullet). Registry rows 2p38–2p41
(partial, GAP-43; 2p38/2p39 additionally GAP-34 + GAP-40; 2p40
additionally GAP-38's `hideaform` route + GAP-21's `hbridge` route;
2p41 additionally GAP-34); rows 2p38c / 2p39c / 2p40n1 / 2p40n2
deferred (quoted, the 1p19n pattern).

---

## GAP-44 — the closing arc (2p43–2p49): idea-of-idea adequacy, contemplation vocabulary, involvement of God's essence, the will, and the affirmation

**Location**: `Ethica/Pars2/Propositions.lean` — `prop_243_trueIdeaKnowsItself`,
`prop_244_reasonNecessity`, `prop_244c1_imaginationContingency`,
`prop_244c2_subSpecieAeternitatis`, `prop_245_ideaInvolvesDeiEssentia`,
`prop_246_cognitionOfDeiEssentiaAdequate`, `prop_247_mindKnowsDeiEssentiam`,
`prop_248_noFreeWill`, `prop_249_volitioIsIdea`,
`prop_249c_willIntellectSame`; registry rows 2p43–2p49 (+ corollaries
2p44c1 / 2p44c2 / 2p49c; scholia 2p43n / 2p44n / 2p47n / 2p48n / 2p49n,
quoted-deferred). New Pars II vocabulary (all `Pars2World` fields in
`Ethica/Pars2/Ontology.lean`, all vocabulary-not-axiom, rows
ont2-necessarioContemplatur / ont2-contingenterContemplatur /
ont2-subSpecieAeternitatis / ont2-involvitEssentiamDei /
ont2-cognitioEssentiaeDei / ont2-Affirmatio / ont2-Negatio /
ont2-involvitAffirmationem, plus the DEF `Volitio x := Affirmatio x ∨
Negatio x`, row ont2-Volitio — the statement's own "sive", the Def. I
sive-read-as-id-est precedent). Composition rides the D10 hub; 2p48's
regress consumes Pars I's `prop_28_regress` verbatim.

**Issue**: the closing arc's demonstratios leap where the committed
register has no machinery. Six separate pricings:

- **2p43 (the idea-of-idea LOOP)** — the demonstratio's route is
  2p20's universal proof + 2p11c: the idea of an adequate idea exists
  in God and is referred the same way. Our `hideaform` route (2p3's
  idea-forming machinery, the same route `prop_220` uses for the
  mind) derives the idea-of-idea's EXISTENCE and its in-God reference,
  but not its ADEQUACY nor its belonging to the mind — that is the
  idea/ideatum agreement (GAP-34). Priced: §5 `hideaIdeaAdequata`.
  **M3 Task 1 (D15) re-route — PARTIALLY TAKEN**: the existence half
  is now really derived in the code (2p3 via
  `prop_23_ideasOfFollowers`), together with `Idea j`, `ideaOf j i`,
  `InGod j` and — new with A45 — `objContinetur j i`; the M2 bridge is
  REPLACED by `htransfer`, which prices exactly the two claims the
  2p11c move carries (adequacy of `j` + membership in `m`), kept as
  one hypothesis because the demonstratio does not separate them.
  A6 cannot close the adequacy step (D4's EXPLICATIO excludes
  agreement from adequacy).
  NOT faked: *"nec de rei veritate potest dubitare"* — no doubt
  predicate at this layer (2p49n's certainty/falsity contrast is the
  same territory). The scholium's *"veritas norma sui et falsi est"*
  is quoted-not-formalised (row 2p43n) — no falsity predicate, no norm
  relation.
- **2p44 + Corollaries (contemplation vocabulary)** — the
  demonstratio's chain (2p41 → Pars I A6 → 1p29) is
  idea/ideatum-and-modal territory: 2p41 is itself classification
  packaging (GAP-43), A6 is GAP-34, and 1p29's mechanised determinism
  half speaks of things, not of a way of REGARDING. Priced: §5
  `hrationeNecessario` / `hrationeNonContingens` (separate, the
  `hpersist`/`hpersistMed` precedent), `himagContingens` (c1), and
  `haeternitatisSpecies` (c2). The eternity-species phrase is NEW §5
  territory, not a mechanised Pars I notion: `Eternal` (Def. VIII) is
  a property of things, not a form of conception; the Pars I modal
  layer's `Contingens` is world-indexed and unavailable under the D10
  hub (no world parameter — a `ModalPars2World` hub is the structural
  alternative, priced and NOT taken). Options considered for c2:
  (a) derive (rejected — A27's coverage shape says nothing about
  conception), (b) one §5 bridge (CHOSEN), (c) define
  `subSpecieAeternitatis` equal to `necessarioContemplatur`
  (REJECTED — would make the corollary true by abbreviation and erase
  the demonstrated step), (d) fresh Section III axiom (rejected; the
  phrase's home is Pars V, which the scholium itself flags).
- **2p45–2p47 (involvement of God's essence; its adequacy)** — 2p45's
  four cited steps are each downstream (2p8c quoted-deferred; P15 and
  2p6 mechanised but about things; Pars I A4 epistemic, not an
  involvement calculus; Def. VI of Pars I substance-only). Priced:
  §5 `hideaInvolvit`. 2p46's demonstratio cites 2p38 directly, so the
  theorem CONSUMES 2p38's priced bridge shape (`hcommAdequata`,
  GAP-43) plus the one commonness bridge `hcognitioDeiCommunis`;
  *"et perfecta"* NOT faked (no adequacy→perfection bridge; D6's
  synonymy is reality/perfection). 2p47 is the arc's composition
  theorem: it consumes 2p45's and 2p46's bridges exactly as the
  demonstratio cites "per propositiones 45 et 46 hujus", with
  `hmindideas` (2p22/2p23's route, GAP-42), `hdeiCognitio` (the
  statement's own "quam unaquæque idea involvit" identification), and
  `hconnect` (§5; the 2p12 `hconst` shape).
- **2p48 (no free will + the regress)** — the CLEANEST chain of the
  arc and the least priced: the first half (`¬ Free m`) is DERIVED
  (mind-as-mode `hmensmode` → P1's disjointness + P1p17c2's converse
  `hD7only`, GAP-23's family); the second half reuses `prop_28_regress`
  verbatim, so only P28's own §5 stack (`hfincover`/`hfinroute`,
  GAP-32) plus `hvolitioFinita` (a volition is finite and determinate,
  GAP-44) travels. *"absoluta facultas volendi"* is carried by `¬ Free`
  on the mind, because faculties have no objects in the universe (the
  scholium's own *"entia metaphysica vel universalia"*, quoted row
  2p48n). `hmensmode` is the 2p11 *"modus cogitandi"* step — GAP-40's
  named open reading.
- **2p49 + Corollary (the affirmation vocabulary)** — the NEW
  vocabulary's load-bearing step. Priced: §5 `haffirmatioInIdea` (every
  volition of the mind is involved by an idea of the mind) and, for the
  corollary, the converse §5 `hideaInvolvitAffirmationem` (kept
  separate, the two directions NOT made one biconditional). Options
  considered: (a) define "volition" as "the affirmation an idea
  involves" — REJECTED (2p49 would be true by abbreviation; the
  demonstratio argues from the triangle case to the general claim, and
  treats the affirmation's essence-belonging as a D2 conclusion);
  (b) identify volition and idea (`v = i`) — REJECTED (the strong
  reading; kernel fact, separate sentence: not derivable —
  `pointwiseIdentityFails`, `Models/ParallelismBench.lean`; GAP-40's
  named reading); (c) one §5 involvement bridge — CHOSEN; (d) Section
  III axiom — rejected on the A27-precedent test. `Volitio` itself is
  a DEF (the statement's "sive"), so the definitional half costs
  nothing and the substantive half is the bridge. NOT faked: the
  demonstratio's "nec esse nec concipi" biconditional (conceptual
  dependence is only unary in the register); the "nulla datur …
  præter" exclusivity rides the bridge's shape. The long scholium
  (certainty/falsity, image/word/idea, the four objections incl.
  Buridan, the four utilities) is quoted with anchors verbatim (row
  2p49n), nothing encoded.

**Model migration (§6(d)-style flag, per D14's precedent)**: the three
`Pars2World` instances (`Models/HubUnit.lean`, `Models/ParallelismBench.lean`,
`Models/PostulateWitness.lean`) gained the eight new fields, set to
`False` (the `commune*` precedent): no model theorem consumes the
closing arc's vocabulary, and the witness's mind-side is empty, so the
arc's theorems are vacuous there. Re-run the witnesses after any future
constraint on these fields.

**Resolution path**: GAP-34 (idea/ideatum + involvement machinery)
closes 2p43's adequacy bridge, 2p45's involvement, 2p47's `hconnect`,
and 2p49's affirmation bridge (the involvement relation is the same
comprehension family); GAP-33's modal layer closes 2p44's two halves
and c2's eternity-species once a world-indexed Pars II hub exists;
GAP-16's thought-attribute decomposition closes the will/intellect
pairing; GAP-23 closes `hD7only`; GAP-32 closes 2p48's regress stack
(the regress itself is already mechanised). Each is a relocation, not an
elimination.

**Status**: ⏳ open (§5 hypotheses; GAP-44) — **2p43 narrowed by the M3
comprehension build** (D15): existence/idea-hood/ideaOf/in-God are now
derived and `htransfer` prices only the 2p11c adequacy-and-membership
move (see the 2p43 bullet); the rest of the arc is unchanged. Registry
rows 2p43–2p49 (partial; per-row GAP lists carry the families),
2p44c1 / 2p44c2 / 2p49c (partial), 2p43n / 2p44n / 2p47n / 2p48n /
2p49n (deferred, quoted — the 1p19n pattern).

---

## GAP-45 — the Pars III opening (P3p1–P3p3): the action/adequacy and determination bridges

**Location**: `Ethica/Pars3/Propositions.lean` —
`prop_31_mensAgitEtPatitur`, `prop_32_necCorpusNecMens`,
`prop_33_actionesExIdeisAdequatis`; registry rows 3p1 / 3p2 / 3p3. New
vocabulary (all `Pars3World` fields in `Ethica/Pars3/Definitions.lean`,
all vocabulary-not-axiom, rows `ont3-CausaAdequata` /
`ont3-CausaInadaequata` / `ont3-affectioCorporis` /
`ont3-augetPotentiam` / `ont3-minuitPotentiam` /
`ont3-transitioAdMajoremPerfectionem` /
`ont3-transitioAdMinoremPerfectionem` / `ont3-imaginatioDefixa` /
`ont3-determinat` / `ont3-oriturEx` /
`ont3-essentiaDeterminataAdAgendum`), plus the DEF rows `3d1`–`3d3`
(opening D1–D3, incl. the EXPLICATIO's `Actio`/`Passio` pair) and
`3ad1`–`3ad4` (affect definitions I–IV). The pattern decision behind
the shape: **D18** (`docs/DECISIONS.md`), written up in
`docs/pars3-affect-note.md`.

**Issue**: the opening propositions' demonstratios leap where the
committed register has no machinery. Three separate pricings, each
carried as named §5 hypotheses on the consuming theorem (the 2p49
`haffirmatioInIdea` precedent):

- **3p1 (the *eatenus* pair)** — the demonstratio moves from an
  adequate idea *in the mind* to the mind's ACTING via 2p11c (an
  adequate idea is adequate in God *quatenus ejusdem mentis essentiam
  constituit*, so its consequences have the mind as adequate cause).
  Neither the ideas-as-parts reading of the mind (2p11c's route) nor
  the adequacy-of-effect transfer is mechanised. Priced: `hagit`
  (adequate idea → `Agit m`), `hpatitur` (inadequate idea →
  `Patitur m`) — **separate**, per `hpersist`/`hpersistMed`: the text
  states two *eatenus* clauses, and the second (partial-cause) route
  is a distinct 2p11c move, so the two are not fused into one
  biconditional. The partition premise itself (`hadeq`/`hinadeq`) is
  the 2p40s import — row 2p40 with its scholia (2p40n1–2p40n2),
  GAP-43's family, reused.
- **3p2 (attribute-separation, twice)** — 2p6 is mechanised for
  things, but the statement needs the determinant's *attribute* typed,
  and the register does not type `Corpus` as "mode of extension" nor
  `Mens` as "mode of thinking" (the latter is 2p11's step, GAP-40's
  named reading). Priced: `hmentisDeterminans` (determinants of the
  mind are modes of thinking), `hcorpusNonCogitatio` (a body is not),
  `hcorporisDeterminans` (determinants of body states are not modes of
  thinking), `hmensCogitatio` (the mind is). Encoding disclosure:
  `determinat` is two-place — the *ad motum neque ad quietem*
  target-slot is folded in, since the layer has no motion/rest
  vocabulary (GAP-41's physical machinery); P3p2's force is unaffected
  (it denies determination outright).
- **3p3 (the *quicquid sequitur* step + *solis* exclusivity)** — the
  demonstratio's *"quicquid ergo ex mentis natura sequitur et cujus
  mens causa est proxima … necessario ex idea adæquata vel inadæquata
  sequi debet"* is not derivable: the register has no proximate-cause
  distinction and no notion of an idea's consequence-set. Priced, per
  direction: an existence bridge (`horigo` / `hpendet` — an action
  (resp. passion) of the mind arises from some idea of the mind) and a
  *solis* exclusivity bridge (`hsolaAdequata` / `hsolaInadaequata`).
  The conclusion composes the two, so it carries the adequacy conjunct
  and is not a restatement of either hypothesis. *Proximus* disclosed,
  not encoded.

**Not §5-priced here, disclosed as unencoded**: P3p1's *quatenus …
eatenus* scope restriction (`Agit`/`Patitur` are unary predicates —
D2's def — so the scope is the bridges' shape; a scope-restricted
encoding needs the ideas-as-parts machinery); D3's *et simul harum
affectionum ideas* clause and affect-def. IV's *quia*-clause (the
affect-as-confused-idea and imagination-connexion machinery — GAP-34's
involvement family, 2p18's association machinery); the affect
definitions' *transitio* endpoints (carried by the primitives' names —
no comparison-of-perfections operator).

**Purity (recorded)**: all three theorems are axiom-free —
`docs/axiom-audit.md` lists them as "(none)". The §5 discipline costs
them their *unconditional* status, not their purity.

**Resolution path**: GAP-40 (the human-mind arc's ideas-as-parts
reading, `hmensmode`/`hmenspercipit` family) closes `hagit`/`hpatitur`
and `hmensCogitatio`; GAP-43's `hcommIntrinseca` and GAP-34's
involvement family close the affect's idea-side; GAP-41's physical
machinery closes the folded motion/rest slot. Each is a relocation,
not an elimination. Satisfiability: every `Pars3World` field is
unconstrained, so the seven-element witness world `Pw` extends to a
`Pars3World` (`Ethica/Pars3/Models/Witness.lean`, all fields `False`)
— no model migration is owed.

**Status**: ⏳ open (§5 hypotheses; GAP-45). Registry rows 3p1 / 3p2 /
3p3 (partial), 3d1–3d3 / 3ad1–3ad4 (partial — encoding disclosures),
3ad5–3ad24 (partial — GAP-55), `ont3-*` (proved — vocabulary).

---

## GAP-46 — the conatus doctrine (P3p4–P3p13): destruction, essence, time, imagination

> **Process rule (added after the `opponitur` finding).** A cited step
> that will not mechanise is EITHER
>
> **(i) a missing commitment** — a *theorem or axiom* the development
> does not have and cannot derive (2p6's attribute-separation, 1p34 as
> applied to modes). Price it as a named §5 hypothesis; that is the
> standing pattern.
>
> OR **(ii) a missing RELATION** — a *word in the demonstratio with no
> field in the vocabulary* (`opponitur` in P3p6). This is a **modelling
> task**: add the vocabulary row. Pricing it as a hypothesis HIDES the
> modelling work and produces a theorem that restates its own premise.
>
> `opponitur` was case (ii) recorded as case (i): P3p6's proof became a
> single instantiation of `hconatus`, whose antecedent was P3p4's own
> conclusion, i.e. exactly the option P3p4 had refused one proposition
> earlier as "a restatement of the hypothesis". The correction is commit
> 2 of M3 Task 2 part 3 — `opponitur` and `exprimitPotentiam` are fields,
> the commitment is `ConatusExOppositione` (one home, row 3p6c), and
> P3p6/P3p7 now derive. **The rule**: before pricing a leap, inventory
> the demonstratio's relational vocabulary term by term against the class
> fields; any term with no field is a vocabulary row to add, not a
> hypothesis to sell.
>
> **Process rule (added after the `exprimit` review).** Every newly added
> relation must ship with an INHABITED witness and at least one theorem
> whose hypothesis it can satisfy non-vacuously. A relation whose every
> instance is `False` is untested, and any theorem depending on it is
> vacuously satisfiable — that is a defect, not a disclosure. The
> `PostulateWitness` / `cm2p7_parallelismInstance` precedent is the
> pattern: a witness world where the relation has a non-empty graph and
> the consuming hypothesis is discharged with a real witness, not by
> `False.elim` (`Ethica/Pars1/Models/ExpressionWitness.lean`,
> `Ethica/Pars3/Models/ExpressionWitness.lean` for `exprimit`).


**Location**: `Ethica/Pars3/Propositions.lean` —
`prop_34_nullaResNisiExterne`, `prop_35_contrariaNonInEodemSubjecto`,
`prop_36_unaquaequeResConatur`, `prop_37_conatusEstEssentia`,
`prop_38_conatusTempusIndefinitum`, `prop_39_mensConaturIndefinite`,
`prop_310_ideaSecludensCorpus`, `prop_311_potentiaIdea`,
`prop_312_mensImaginariConatur`, `prop_313_mensRecordariConatur`;
registry rows 3p4–3p13 (partial), `ont3-destruit` / `ont3-causaExterna` /
`ont3-inEodemSubjecto` / `ont3-conatus` / `ont3-estActualisEssentia` /
`ont3-tempusFinitumInvolvit` / `ont3-tempusIndefinitumInvolvit` /
`ont3-conscius` / `ont3-secluditExistentiam` /
`ont3-conatusAdImaginandum` / `ont3-conatusAdRecordandum` (proved —
vocabulary), and the quoted rows 3p1c / 3p2n / 3p3n / 3p9n / 3p11n /
3p13c / 3p13n (deferred — scholia and corollaries, the 1p19n precedent).
Ten new `Pars3World` fields plus the def `tempusIndefinitumInvolvit` (whose
`¬ tempusFinitumInvolvit` equation is free, not a field), every one vocabulary-not-axiom (the D18
pattern carries over unchanged); no Section III entry is added and
`docs/auxiliary_axioms.md` is unchanged.

**Issue**: P3p4–P3p13 is where Part III stops describing affects and
starts deriving them from a *striving*. The register has no striving,
no destruction, no time and no imagination relation, and the
demonstrationes move between those notions and the causal layer by
steps that are not derivable. The pricings, theorem by theorem:

- **3p4 (the destruction/externality link)** — the proposition is
  *"per se patet"* and its content IS the link between two new
  relations. Priced: `hessentia` (`¬ destruit x x`, the definition's
  *essentiam affirmat sed non negat*) and `hinternus` (a destroyer is an
  external cause or the thing itself). The conclusion
  (`¬ ∃ e, destruit e x ∧ ¬ causaExterna e x`) composes them. Refused:
  one `destruiturExterne` field (true by abbreviation), a
  one-hypothesis restatement, a Section III axiom.
- **3p5 (contrariety)** — `hinterior` (same-subject destroyers are not
  external causes), `hsubjectoSymm` (same-subject is symmetric — new
  vocabulary, no orientation given), plus P3p4's *conclusion consumed*
  as `hexterne` (*"per propositionem præcedentem"*). `inEodemSubjecto`
  is new vocabulary, not Pars II's `inEodemIndividuo`.
- **3p6 (THE HINGE)** — **rewritten in commit 2 so that it derives.**
  The demonstratio's clauses map term by term onto the register:

  | clause | Lean | status |
  |---|---|---|
  | *res singulares modi sunt … exprimuntur* | `hres : ResSingularis x`, `hexprimit` | premise (1p25c) |
  | *exprimunt* (1p34 on modes) | `exprimitPotentiam x` | new field (ont3-exprimitPotentiam) |
  | *neque ulla res … a quo possit destrui* | `hessentia` | P3p4's premise |
  | *per propositionem 4 hujus* | `hexterne` | **P3p4 CONSUMED** |
  | *sed contra ei omni … opponitur* | `opponitur` + `hopponit` | new field (ont3-opponitur) |
  | *adeoque … perseverare conatur* | `hcomm : ConatusExOppositione` | THE commitment, one home (3p6c) |

  The antecedent `∀ d, destruit d x → opponitur x d` is assembled in the
  proof from three independent premises; the conclusion is then the
  commitment's consequent. **What still fails**: `hopponit` is not
  derivable (the text asserts the opposition — *opponitur* is nowhere
  defined in Part III), and *"quantum potest et in se est"* remains
  ungraded (no degree-of-power measure; the measure lives in `conatus`'s
  name — not dropped, never formalised). The 1p34→modes extension is the
  one irreducibly new commitment and it has exactly one home.
  **Commit 3 (D20, GAP-48) supersedes the `hexprimit` row above**: with
  `exprimit : Thing → Thing → Prop` in the register, step 1 is stated with
  the relation (`hexprAttributi`), step 2 is the 1p34 substitution at `x`
  (`hpotentiaExprimit`), and `exprimitPotentiam x` is DERIVED rather than
  assumed. The universal factual premise over all singular things is gone;
  see GAP-48 and row 3p6.
- **3p7 (conatus = actual essence)** — **re-attempted in commit 2; the
  directions are no longer bare converses.** The `←` direction
  (essence ⇒ conatus) is DERIVED from the P3p6 commitment plus
  `hessentiaExprimit` (an actual essence expresses the divine power
  determinately — 1p36 read through 1p34) and `hopponit`. The `→`
  direction (*"nihil est præter"*, "nothing more than the essence")
  remains one hypothesis: a premise whose content is that half of the
  quantified claim, and no longer the converse of anything derived. Half
  derived, half assumed, visible in the signature. A fully derived `→`
  would need 1p29's *"res … aliud non possunt quam id quod ex determinata
  earum natura necessario sequitur"* at this class chain's layer, which
  the register does not have.
- **3p8 (indefinite time)** — the *"nullum … sed"* is the statement's
  own equation, so `tempusIndefinitumInvolvit := ¬ tempusFinitumInvolvit`
  is a definition (free). Priced: `hfinitumDestruit` (finite time ⇒
  destruction with **no** external cause, the text's *"ex sola ipsa
  potentia qua res existit … deberet destrui"*) plus P3p4 consumed for
  the *"atqui hoc … est absurdum"*. Time itself is unmodelled, and P3p8
  is deliberately **not** stated over `duratioIndefinita` (D5): that is a
  predicate of a thing's duration, and equating it with the conatus's
  time would assert that modes endure indefinitely — which the text
  denies.
- **3p9 (the mind's conatus)** — `hconatus` (P3p3+P3p7's route),
  `hindefinitum` (P3p8 consumed), `hconscius` (2p23's self-consciousness;
  no consciousness vocabulary exists below). The *"tam … quam"* scope is
  **not** in the conclusion: it lives in `hconatus`. Priced, not derived.
- **3p10 (exclusion)** — `hsecludens` (an excluding idea stands to the
  body as a destroyer — 2p9c/2p5, neither mechanised), `hexterne` (P3p4),
  `hinternum` (an idea of the mind is not an external cause of its body).
  The *"sed eidem est contraria"* half is **not** encoded: no
  idea-contrariety relation exists (its text is P3p11's scholium, row
  3p11n).
- **3p11 (the power parallel)** — **near-trivial packaging, labelled**:
  the demonstratio is a bare citation (2p7 / 2p14), so the theorem
  packages one iff-bridge (`hparallelismus`, the power-level reading of
  2p7's order-identity) and extracts the statement's two directions.
  2p7's own mechanisation lives on the `CausalWorld` layer, which this
  class chain does not extend — a relocation, not an elimination.
- **3p12/3p13 (the directed endeavours)** — `hconatus` (3p6/3p9
  consumed) plus `hdirectio`, which compresses 2p17 + POSTULATUM 1 +
  3p11 into one premise because none of its links is in the register.
  *"Quantum potest"* is ungraded; P3p13's *"donec"* is a temporal
  structure the register does not have.

**Not priced, disclosed as unencoded**: the *quantum in se est* /
*quantum potest* measures (no degree-of-power operator); every temporal
notion (finite/indefinite time, *donec*, "will exist forever"); the good-
judgement inversion of P3p9's scholium (no evaluation predicate); the
identity of mind and body in P3p2's scholium (blocked, kernel-witnessed
at 2p7n); idea-contrariety (P3p10/P3p11n).

**Resolution path**: GAP-40 (ideas-as-parts / mind-body identity) closes
`hconscius` and P3p10's defining route; GAP-34 closes imagination and
idea-contrariety; GAP-41's physical machinery (with POSTULATUM 1) closes
3p12/3p13's antecedents; a temporal layer (GAP-25's family) would close
3p8's counterfactual and 3p13's *donec*. Each is a relocation, not an
elimination. Satisfiability: the eleven new fields are unconstrained
`→ Prop`s, so the witness world `Pw` extends to a `Pars3World`
(`Ethica/Pars3/Models/Witness.lean`, now twenty-one fields, all `False`)
— no model migration is owed.

**Status**: ⏳ open (§5 hypotheses; GAP-46). Registry rows 3p4–3p13
(partial), `ont3-*` (proved — vocabulary), 3p1c / 3p2n / 3p3n / 3p9n /
3p11n / 3p13n (deferred — quoted, not formalised); 3p13c mechanised as
`prop_313c_mensAversatur` (D26 — partial, one §5 bridge `haversio`, see
the D26 note below). Commit 2 of
M3 Task 2 part 3 closes the *modelling* half of this gap's P3p6/P3p7
items (the `opponitur` relation, the one-home commitment, the derived
`←` direction of P3p7) and leaves the *commitment* half open: the
1p34→modes extension is a §III.F candidate in
`docs/auxiliary_axioms.md`, and 1p29's *aliud non possunt* is still
absent from this layer.

### M-note (D26) — the last three relation-inventory holes

`aversatur` — the *aversio* that the unencoded list above used to carry —
is now a relation: `aversatur : Thing → Thing → Prop` in `Pars2World`
(Pars II–III, row `ont-aversatur`: the rule is 'a word occurring in EVERY Part
gets the base layer' — `aversatur` occurs 0 times in Pars I, only Pars II
2p48s and Pars III 3p13c/3p35s/affect def. IX and the inflected forms; the
earlier 'more than one Part' rule was a misstatement), vocabulary and no constraint, anchored on
affect def. IX (*"Aversio est tristitia concomitante idea alicujus rei
quæ per accidens causa est tristitiæ"* — a sadness-species distinct from
*odium*, def. VII, by *per accidens* vs *causa externa*, so it is NOT a
synonym of `Odium`; the `Amor`/`Odium` positional precedent applies, their
definitions also standing after 3p59). **3p13c is mechanised** as
`prop_313c_mensAversatur`: it CONSUMES `prop_313_mensRecordariConatur`
(the text's *"Hinc sequitur"*) and adds ONE §5 bridge `haversio` — the
mind's endeavour to recall what excludes `x` is its shrinking from `x`;
P3p13 states the recall side, the corollary the aversion side, and the
register relates `conatusAdRecordandum` and `aversatur` by nothing. Row
3p13c moves from quoted-`deferred` to `partial`; the 3p13 row note is
updated. **Witness** (this gap's second process rule):
`Ethica/Pars3/Models/AversioWitness.lean` — six-element `Aw`, `aversatur`
inhabited on the single pair `(mindW, harmW)`, the graph not total
(`¬ aversatur mindW bodyW`), and 3p13c firing with the conclusion inhabited
(rows `cm3p13c_*`). Disclosed there: `Pars3World` only (no axiom class
instantiated, so not a full-stack witness like `cm3p6_witness`), one pair,
the bridge holds by the graph chosen not by content; the *imaginari*
complement of 3p13c is folded into the field's reading; the noun's
definition is quoted, not encoded.

The other two entries of the inventory's last three are HOMED, with no
field: `perseverare` in `conatus` (its content clause — P3p6 is that
field's anchor sentence; *in suo esse* names the thing's own being and
essences are not Things, so no object slot exists) and `comprehendit` in
the containment vocabulary (GAP-34's M4 note). The stem's non-*in suo
esse* occurrences of `perseverare` (1p24c, 2p45s, 3p57, 3p59) are
persistence/remaining — duration, GAP-25's family — and remain disclosed.
Relation inventory: **3 → 0 open**.

---

## GAP-47 — the affect mechanics (P3p14–P3p23): association, accidental causes, resemblance, time, and imagined others

**Location**: `Ethica/Pars3/Propositions.lean` —
`prop_314_associatioAffectuum`, `prop_315_resPerAccidensCausa`,
`prop_316_similitudoAmorOdium`, `prop_317_amorEtOdiumSimul`,
`prop_318_imagoTemporis`, `prop_319_amatum`, `prop_320_odiosum`,
`prop_321_amatumAffectum`, `prop_322_amorErgaCausam`,
`prop_323_odiosumAffectum`; registry rows 3p14–3p23 (partial), sixteen
`ont3-*` vocabulary rows (proved — vocabulary), and the quoted rows 3p15c
/ 3p15n / 3p17n / 3p18n1 / 3p18n2 / 3p22n / 3p23n (deferred — corollary
and scholia, the 3p13c/1p19n pattern). `docs/auxiliary_axioms.md` is
**unchanged**: no Section III entry is added.

**Textual verification (brief vs text)**. The arc's boundary was read
off `texts/ethica3_la.txt`, not taken from the brief. Two corrections:
(i) the run is P3p14–P3p23 and the standard reading's "ambition and
envy" are **not in it** — *invidia* is affect definition XXIII and
P3p24's scholium (row 3p24n), *ambitio* is definition XLIV with P3p29s/P3p31c;
(ii) P3p17 (ambivalence, *"eandem odio habebimus et simul amabimus"*)
was omitted from the brief's enumeration but IS in the run and is
encoded. P3p18's text is *"Homo ex imagine rei præteritæ aut futuræ …"*
— past/future, not the commentary's "absent things" (the word *absentis*
does not occur in the file); the row-3p12 note was corrected accordingly.

**Issue**: this is the arc where the affects stop being produced by a
single object and start being produced by the mind's own history and by
other minds. Four relations the demonstrationes use have no field at
this layer, and each one is a *modelling* debt rather than a
*commitment* debt (see GAP-46's process rule):

- **association** (P3p14): *"Si mens duobus affectibus simul affecta
  semel fuit"*. The Latin carries three temporal markers (*simul*,
  *semel*, *postea*) and the register has no temporal operator at all —
  no occurrence, no ordering, no instant. Rather than fake one,
  `simulAffecta` carries all three in its name and *postea* enters the
  theorem as a separate premise (`afficiturMente m a`). Priced: the two
  bridges `hrecordatio` (2p18's *statim … recordabitur*) and
  `haffectusExRecordatione` (2p16c2 + D3).
- **accidental causality** (P3p15–P3p16): *"non per se sed per
  accidens causa"*. Two bare fields (`causaPerAccidens`, `causaPerSe`)
  and NO relation between them; the conferral ("association makes x an
  accidental cause") is `haccidentale` on P3p15, bought. If the field
  had been defined as "neutral and once conjoined", P3p15 would be true
  by abbreviation.
- **resemblance** (P3p16–P3p17): *"aliquid habere simile objecto"*.
  `similis` is one unanalysed relation, deliberately not Pars I's
  `sameNature`. The transfer along it (`htranslatioSimilitudinis`)
  compresses 3p14 → 3p15 → 3p15c, so P3p16's *"ex eo solo"* is what the
  theorem buys — the imagination's contingency, without a contingency
  operator: GAP-33's vocabulary is world-indexed and unavailable under
  the D10/Pars3 hub (D16 deferred the modal hub). Priced, not built.
- **imagining another's affect** (P3p21–P3p23): *"id quod amat lætitia
  vel tristitia affectum imaginatur"*. `imaginaturAlterumAffectum` has
  three places precisely because the affect imagined belongs to another
  thing; `causaExternaAffectus` stands in for def VI/VII's *"concomitante
  idea causæ externæ"* with the idea side disclosed as unencoded.

**The time disclosure (P3p18), stated in one place.** P3p18 needs only
that an image referred to past-or-future be treated like a present one,
and `junctaImaginiTemporis` — the text's own *"ejus imago juncta est
imagini temporis præteriti aut futuri"* — gives exactly that as ONE
unanalysed junction. The two temporal markers are in the statement as
antecedent conditions and are deliberately NOT consumed by either
bridge (`_hjuncta`, `_hPraesentis`): the proposition is that the
time-reference makes no difference. **Hope and fear are the case where
that vocabulary runs out**: they need (i) a *future*-directed relation
separable from the past-directed one and (ii) a degree of doubt
(*"de cujus eventu aliquatenus dubitamus"*). The layer has neither — no
time ordering, no graded possibility (D16 deferred the modal hub). **Superseded
rationale**: that insufficiency is why AFFECTUUM DEFINITIONES XII–XV were
once quoted rows (3p18n2) with the price named, NOT defined; encoding them
here would be define-by-abbreviation (the D18 refusal). They are now encoded
at rows 3ad12–3ad15 (GAP-55) over separate unconstrained fields
(`inconstans`, `dubitatDeEventu`, `causaDubitandiSublata`), NOT by
abbreviation, so *"non dari spem sine metu neque metum sine spe"* is not
true by construction (the defect the D18 refusals exist to prevent).

**Not priced, disclosed as unencoded** (the arc's ungraded family,
inherited from GAP-46 and extended here):
- the affect-MAGNITUDE comparisons — P3p21's and P3p23's *"uterque hic
  affectus major aut minor erit … prout major aut minor est in re
  amata"*, P3p17's *"æque magno … affectu"*, P3p17n's *"secundum majus
  et minus"*. No measure of intensity and no order on affects exists.
  Deliberately NOT a field: an invented `maiorEst` would have no
  textual content beyond the sentence it was invented for, and a
  relation with no axioms would licence nothing;
- *solet* (P3p16/P3p17: *"afficere solet"*) — a habitual modality, no
  field;
- *quantum potest* / *quantum in se est* — ungraded, as at GAP-46;
- the *cupiditatis* limb of P3p15, which the text asserts by *"hac
  eadem via facile ostendi potest"* with no argument;
- the body-side of 2p18's association (GAP-41) and the whole imagination
  machinery behind 2p17/2p44s (GAP-34);
- *destrui*/*conservari* as imagined contents — carried by
  `secluditExistentiam`/`ponitExistentiam`, the way the demonstrationes
  themselves put it.

**Honest strength accounting** (TRANSPARENCY rule 8; the reviewer will
look here first):
- `prop_316_similitudoAmorOdium`, `prop_317_amorEtOdiumSimul`,
  `prop_315_resPerAccidensCausa` are genuine COMPOSITIONS — their
  conclusions (a disjunction, a conjunction of two different routes, an
  existential with a conferred label) are implied by no single premise;
- `prop_314` is a two-bridge composition whose conclusion is one step
  from each bridge: thin, and said so at the theorem;
- `prop_319`, `prop_320`, `prop_321`, `prop_323` have conjuncts that are
  each a single INSTANTIATION of their bridge; the theorem's value is
  the statement shape (the text's own two-limb structure) and the
  displayed prices, not derivation. Said so at each theorem;
- `prop_322` is P3p21 consumed plus ONE bridge (`hamorExCausa`) that
  carries the entire def-VI step: the *concomitante idea causæ externæ*
  is priced, not mechanised.

**Resolution path**: GAP-34 (imagination/association) closes
`hrecordatio` and P3p19's `hjuvat`/`hcoercet`; GAP-41 closes the
body-side of P3p14/P3p19; a temporal layer (GAP-25's family) with a
past/future distinction and a graded modality (D16's deferred hub)
would close `simulAffecta`'s markers and the whole of 3p18n2, and would
be the first prerequisite of any formalisation of hope and fear; an
intensity measure would be needed before P3p21/P3p23's amplification
clause could be stated at all. Each is a relocation, not an elimination.
Satisfiability: the sixteen new fields are unconstrained `→ Prop`s, so
the witness world `Pw` extends to a `Pars3World`
(`Ethica/Pars3/Models/Witness.lean`, now thirty-seven fields, all
`False`) — no model migration is owed.

**Process note (added on review)**: `opponitur` was a word in P3p6's
demonstratio with no field, and it was recorded as a §5 hypothesis.
That is the failure mode GAP-46's new process rule names: a cited step
that will not mechanise is EITHER a missing commitment OR a missing
relation, and only the first is a hypothesis. This arc was built the
other way round — the demonstrationes' relational vocabulary was
inventoried against the class fields FIRST (16 words, 16 new rows),
and only what remained became §5 bridges.

**Status**: ⏳ open (§5 hypotheses; GAP-47). Registry rows 3p14–3p23
(partial), sixteen `ont3-*` rows (proved — vocabulary), 3p15c / 3p15n /
3p17n / 3p18n1 / 3p18n2 / 3p22n / 3p23n (deferred — quoted).

---

## GAP-48 — the expression relation (`exprimit`) and the two bridges it does not carry

**Location**: `Ethica/Pars1/Definitions.lean` (field `exprimit`, row
`ont-exprimit`); `Ethica/Pars1/Propositions4.lean`
(`prop_25c_modiExprimunt`, row `1p25c-exprimit`);
`Ethica/Pars3/Propositions.lean` (`prop_36_unaquaequeResConatur`);
`Ethica/Pars3/Definitions.lean` (`exprimitPotentiam`, row
ont3-exprimitPotentiam).

**Issue**: `exprimit` was the project's largest relation hole — 19
propositions across Parts I–III use "expresses" as a relation and the
register had only two unary stand-ins. 1p25c's *"modi quibus Dei
attributa certo et determinato modo exprimuntur"* and P3p6's *"res quæ
Dei potentiam qua Deus est et agit, certo et determinato modo
exprimunt"* were both unstatable, and 1p25c is P3p6's step 1.

**What was built (D20)**: `exprimit : Thing → Thing → Prop`, a
base-layer `EthicaWorld` field, vocabulary with no constraint, argument
order EXPRESSER · EXPRESSED — a SEMANTIC ordering (logical subject
first), not the surface order: 1p25c's finite verb is the passive
*exprimuntur* and its grammatical subject is *attributa*, so its
surface order is expressed-first, while P3p6's active *exprimunt* is
expresser-first. The field's doc comment says so explicitly.

**Non-vacuity (review of `eafd37c`; process rule added to GAP-46).** As
first landed, every instance set `exprimit _ _ := False`, so
`prop_25c_modiExprimunt` and `prop_36` were satisfiable only
vacuously — zero call sites, uninhabited relation. Two witness files now
close that (`Ethica/Pars1/Models/ExpressionWitness.lean`,
`Ethica/Pars3/Models/ExpressionWitness.lean`), on a two-element world
`Ew = {god, modus}` where `exprimit x y := y = god`. What is forced there
is the OBJECT vocabulary, not the relation: with
`intellectPerceivesAsEssence s a := a = god`, `god` is the only attribute
of God THIS WORLD can name (`Attribute a s` unfolds to `Substance s ∧
a = god`), so any reading of "x expresses an attribute of God" in this
world can only put `god` in its object slot. Making the relation NON-EMPTY is
the free choice that turns the world into a witness — `Definitions.lean`
states the field is unconstrained ("a world may make it empty or total"),
and `Models/PostulateWitness.lean` reads the SAME
`intellectPerceivesAsEssence _ a := a = Pw.god` yet sets
`exprimit _ _ := False`. Kernel-checked there: `exprimitInhabited`
(`∃ x y, exprimit x y`), `modusIsMode` (`Mode modus` — the `Mode`
antecedent is inhabited),
`modiExprimitHolds` (`hmodiExprimit`'s exact shape — proved by
`fun _ _ => ⟨god, …, rfl⟩`, so the implication holds at every `y` while
the `Mode` hypothesis is DISCARDED: `Mode` is inhabited and the universal
is nowhere empty, but the witness does not use `Mode`'s content),
`witness_1p25c`
(1p25c instantiated with that hypothesis discharged), and `witness_3p6`
(P3p6 instantiated, `hexprAttributi` discharged, conclusion
`∃ c, conatus c modus` INHABITED). Disclosed: that world is
one-attribute — the CAUSE is the model's own reading, not the axioms:
with `intellectPerceivesAsEssence s a := a = god`, `god` is the only
attribute of `god` the world can name, so `exprimit` cannot distinguish
attributes THERE. (Before D23 the cause was the collapse — an attribute
of a substance IS that substance; D23 restricted A8 on 1p10s, so that
inference is no longer drawn and the one-attribute shape is this world's
choice, not a theorem. GAP-49.) `destruit` is
empty so the *sed contra* stays unexercised, and `exprimitPotentiam` /
`conatus` are total there — the step-2 bridge is satisfied by
construction, not by content.

**What is still paid, per GAP-46's rule — and why it is NOT case (ii)**:

- *the `Mode` → expresses-some-attribute step* (1p25c's *"patet ex
  propositione 15 et definitione 5"*). The relation exists, so this is
  case (i): a missing commitment. Carried as `hmodiExprimit` on
  `prop_25c_modiExprimunt`. D5 defines a mode as *"id quod in alio
  est"* and never names an attribute it expresses, so the step is not
  derivable from the vocabulary; `exprimit`'s emptiness makes it
  satisfiable, not true.
- *the 1p34 substitution at a thing* (attribute-expression ⇒
  power-expression). Carried as `hpotentiaExprimit` on `prop_36`, at
  `x` only. 1p34 (*"Dei potentia est ipsa ipsius essentia"*) is
  mechanised on the Pars I **causal** layer, which `Pars3World` does
  not extend; re-adding it here would be a Section III addition inside
  a feature commit (TRANSPARENCY rule 2). **The bridge is an assertion,
  not a derivation** — it is a hypothesis, and it now takes Def. VI's
  clause `expressesEternalEssence a` as an antecedent, because 1p34
  substitutes the divine ESSENCE for the power. That makes Def. VI's
  fourth leg a consumed premise rather than an unposed one: the clause is
  NAMED at the consuming bridge, where it is already implied — not
  housed, since no layer in the register can host it (see the resolution
  path below).

**Fidelity fix on 1p25c («`g` is not constrained to be God»)**:
`hexprAttributi : ∃ a, Attribute a g ∧ exprimit x a` took an arbitrary
`g`, and `Attribute a s := Substance s ∧ intellectPerceivesAsEssence s
a` — so the step as stated said "modes express SOME SUBSTANCE's
attributes", not God's. `prop_36` now takes `(hg : IsGod g)`; the
intended setting discharges it through 1p14 (`prop_14_onlyGodIsSubstance`
/ `god_unique`), so no demonstratio step is added — the any-substance
reading is simply no longer admissible. `hg` is load-bearing: it
supplies the `expressesEternalEssence a` antecedent above. Strength at
`x` unchanged.

**What changed for P3p6**: the universal factual premise
`hexprimit : ∀ y, ResSingularis y → exprimitPotentiam y` is gone.
`exprimitPotentiam x` is now DERIVED from step 1 (the relation at `x`)
and step 2 (the 1p34 law at `x`) and then fed to `ConatusExOppositione`
(unchanged, row 3p6c). No premise of the signature quantifies a power
claim over all things. `hopponit` remains undeducted, exactly as
recorded at GAP-46 — the text asserts the opposition.

**Resolution path**: a term for the divine power at the Pars III layer
(or promoting 1p34's identity into the shared layer) would let
`exprimitPotentiam` be a `def` over `exprimit` and dissolve the second
bridge; a `hasAttribute`-style typing of modes (GAP-16) would let the
first bridge become derivable from D5 + P15.

**Resolution path — Def. VI's essence leg (`expressesEternalEssence`,
row `ont-expressesEternalEssence`)**. D20 deliberately does NOT define
this abbreviation from `exprimit`, and that stands (D21): defining
either from the other would make Def. VI's fourth conjunct analytic and
would erase the fact that 1p25c's object is *essentia* while
`exprimit`'s object slot is a thing. But "deliberately separate" had
become "nobody names it": the leg had no consumer and no path. What it
would take to HOUSE it is an **essence-as-Thing layer** — nothing in
the register can put God's eternal essence, as distinct from God, into a
`Thing` slot, so the bridge that would read
`exprimit a ⟨essentia Dei⟩ → expressesEternalEssence a` has no right-hand
term to name. Stated plainly: the object slot cannot host the essence,
so the bridge's shape is *expressible only as a hypothesis over a term
the register lacks*. Priced today instead (`hpotentiaExprimit` consumes
the clause; D21 records the choice), not housed. Do not close this by
defining one predicate from the other.

**Status**: ⏳ open (§5 hypotheses; GAP-48). Registry rows ont-exprimit
(proved — vocabulary), 1p25c-exprimit (partial; PACKAGING row),
3p6 (partial), ont3-exprimitPotentiam (proved), and the witness rows
cm1p25c_exprimitWitness / cm1p25c_modeWitness / cm1p25c_modiExprimit /
cm1p25c_isGodE / cm1p25c_isGodEUnique / cm1p25c_godAt /
cm1p25c_1p25cFires / cm1p25c_hexprAttributi / cm3p6_witness /
cm3p6_modusResSingularis / cm3p6_exprimitPotentiam (model, proved).

---

## GAP-49 — attribute plurality: PERMITTED, not realized (D23 resolved the collapse)

**Status: ✅ RESOLVED BY D23 for the inference; OPEN for the model.** The
former "representational limit" is gone. A8 is now restricted to
non-attributes, so `perSeConceived → inItself` no longer applies to an
attribute and the collapse `Attribute a s → a = s` is no longer derivable
from `Pars1Axioms`. What changes and what does not:

- **Plurality is now PERMITTED, not forced.** Nothing in the register
  identifies an attribute with the substance it qualifies, and nothing
  forbids two distinct attributes of one God. Under the pre-D23 axioms the
  opposite held: any world with a God had at most one attribute per
  substance (`no_two_attributes`, retired).
- **Plurality is still UNREALIZED in the `Pars1Axioms` register.** No committed
  `Pars1Axioms` model carries two distinct attributes of one God. So "thought
  and extension are two attributes of God" is *statable and not refuted*, but
  still not *exhibited*. The qualifier is load-bearing and was missing from
  the first version of this entry: `A15CounterModel`
  (`Ethica/Pars1/Models/Counterexamples.lean`, `:327-335`) **does** carry two
  distinct attributes of one thing — `g₂` has both `g₂` and `attr_g₂` as
  attributes there, and `g₂_IsGod` holds (`:396-400`) — but it satisfies only
  `StatedAxioms`, where A15 fails, so it is not a `Pars1Axioms` model. A
  two-attribute world therefore exists under the weaker register and does not
  yet exist under the full one; what remains open is the second, not "whether
  a two-attribute world should be built" as though none existed.
- **The restriction is now exercised, not just asserted.** Every `Pars1Axioms`
  instance used to read `inItself ≡ perSeConceived`, so `Iff.rfl` discharged
  old and restricted A8 alike and no model distinguished the two texts. The
  D23 follow-up rebuilt `Models/AttributeCycle.lean` with
  `inItself x := x = false` and `perSeConceived _ := True`: `restrictionExercised`
  proves an attribute that is per-se conceived, **not** in itself and **not** a
  substance; `oldA8_fails` proves the pre-D23 unconditional axiom false on
  that same world; `restrictionHypothesisInhabited` shows A8's hypothesis is
  inhabited at `false`. Rows `cm1-attrRestriction-exercised`,
  `cm1-attrRestriction-oldA8Fails`, `cm1-attrRestriction-nonvacuous`.
- **1p11's counting clause stays GAP-8a's business.** The *infinitis
  attributis* cardinality needs a counting framework plus a Section III
  cardinality axiom (see the counting-framework family below). D22 recorded a
  *second*, structural obstruction — the collapse; D23 removed it, so GAP-8a
  is again the only obstacle.
- **`finitumInSuoGenere` / 1p8 are untouched.** `no_finitumInSuoGenere` and
  `sameNature_eq` follow from **A12 alone** (`sameNature` is the *shared*
  attribute form) and consume neither A8 nor A10; D23 did not touch A12. Def.
  II still has no instances in any `Pars1Axioms` world, so 1p8 is still true
  and vacuous.

**The textual diagnosis (quoted).** Spinoza, 1p10 Scholium, verbatim:

> *"quamvis duo attributa realiter distincta concipiantur hoc est unum sine
> ope alterius, non possumus tamen inde concludere ipsa duo entia sive duas
> diversas substantias constituere"*

— "although two attributes may be conceived as really distinct, i.e. one
without the help of the other, we still cannot infer from that that they
constitute two beings or two different substances." The pre-D23 derivation
did exactly what this forbids: A10 gives `perSeConceived a` from
`Attribute a s`; an unconditional A8 turned that into `inItself a`;
`Substance x := inItself x ∧ perSeConceived x` then made the attribute a
substance (Def. III); A14 gave it an attribute of its own; A15 lifted that
to God; A12 (1p5: no two substances share an attribute) identified everything
with everything. Axiom 1 is the reason the restriction belongs at A8 and not
at `Substance`: whatever is, is either *in itself* or *in another*, and
Def. IV has the intellect perceive an attribute **of** substance as
constituting its essence — an attribute is *in* God, so "conceived through
itself" does not put it in itself.

**The change (D23, owner-approved).**

```lean
ax_inItself_iff_perSeConceived :
  ∀ x : Thing, (¬ ∃ s : Thing, Attribute x s) → (inItself x ↔ perSeConceived x)
```

The converse `perSeConceived → inItself` is withdrawn **for attributes only**;
every other thing keeps the biconditional. `¬ ∃ s, Attribute x s` is the
weakest sufficient restriction, chosen deliberately so that the interpretive
question stays open: no axiom now asserts either that attributes are
substances or that they are not.

**The rejected alternative, on the record.** Adding
`Attribute x s → ¬ inItself x` ("attributes are not in themselves") was
refused: it picks the other side of a contested reading. 1p4 and 1p19
identify God with his attributes via *sive*, so if God is in himself, his
attributes are too; and the literature has no consensus — SEP, "Spinoza's
Theory of Attributes"; Shein 2009 §1.3–1.4, §1.8 records "astonishingly
little agreement among scholars". Kernel note and interpretive note are
kept separate here: what D23 establishes is which inference the encoding
will not draw, not which reading of the text is correct.

**What the kernel now proves** — `Ethica/Pars1/AttributeCollapse.lean`, all
rows `proved`, no `sorry`, no axioms beyond the whitelist:

- `attribute_collapse_if_in_itself (hexists : ∃ g, IsGod g) (a s : Thing)
  (h : Attribute a s) (hin : inItself a) : a = s` — the collapse **restated
  as the conditional that isolates exactly the assumption**. `hin` is the
  whole residual: D23 withdrew the axiom that discharged it from A10 alone.
  Load-bearing: A15 (pushes both `Attribute a s` and A14's `Attribute b a`
  onto `g`) and A12; A14 supplies `b`; A10 + Def. III + `hin` make `a` a
  substance.
- `distinct_attributes_not_both_inItself (hexists) (hne : a ≠ b)
  (ha : Attribute a s) (hb : Attribute b s) : ¬ (inItself a ∧ inItself b)` —
  the honest corollary: a **prohibition, not a forcing**. The positive
  disjunction ("at least one is in itself") is not derivable, and the old
  `no_two_attributes` (no two distinct attributes of one substance at all)
  is not derivable either — which is exactly D23's point.
- `sameNature_eq` and `no_finitumInSuoGenere` — **unchanged**, A12-only,
  verified independent of A8.

**No longer available** (removed on purpose, not silently): the
unconditional `attribute_eq_substance` and `no_two_attributes`. Their two
rows are re-described at `cm1-attrCollapse-conditional` and
`cm1-attrCollapse-notBoth` rather than deleted.

**The cost, theorem by theorem** (statements that had to weaken, and every
place a hypothesis was threaded instead of derived):

| theorem | what changed |
|---|---|
| `prop_19_attributesEternal` (1p19b) | **weakened to HOLLOWNESS** — new hypothesis `hin : inItself a`; `A10 + A8` no longer yields `Substance a`, and with `hin` the attribute IS God (`prop_19_attr_is_god`), so the theorem restates `prop_19_godEternal`. Row PARTIAL; see GAP-50 |
| `prop_19_godAndAttributesEternal` (1p19) | **weakened to HOLLOWNESS** — new hypothesis `hin : ∀ a, Attribute a (god hexists) → inItself a`; under it the second conjunct adds NOTHING to the first. Row PARTIAL; see GAP-50 |
| `prop_31_modeNaturata` (1p31) | **weakened** — new hypothesis `hnoattr : ¬ ∃ s, Attribute x s`; the A10→A8 route that killed the attribute disjunct is closed and the register has no `Mode`/`Attribute` disjointness axiom. No longer hypothesis-free. |
| `prop_31_intellectNaturata` (1p31b) | **weakened** — same `hnoattr` threaded |
| `prop_31_willNaturata` (1p31c) | **weakened** — same `hnoattr` threaded |
| `prop_4_partition` (1p4) | statement unchanged; proof gained a `¬ ∃ s, Attribute x s` case split (A10 supplies the per-se half on the attribute side) |
| `prop_15_omneInDeo` (1p15) | statement unchanged; same case split inside the proof |
| `attribute_eq_substance` → `attribute_collapse_if_in_itself` | statement **weakened** by the `hin : inItself a` hypothesis; name changed so no old name survives with a different meaning |
| `no_two_attributes` → `distinct_attributes_not_both_inItself` | statement **weakened**: from "no two distinct attributes at all" to "not both in themselves" |

Models migrated for the new arity (all `fun _ _ => Iff.rfl`, consequent
unchanged): `SingleSubstance`, `Counterexamples` (both instances),
`ExpressionWitness`, `ParallelismBench`, `PostulateWitness`, `AttributeCycle`.
`MultiWorld` and `TwoSubstance` carry no `Pars1Axioms` instance and needed
nothing. **One model's purpose WAS altered, and saying otherwise was a
self-contradiction in the first version of this entry**: `AttributeCycle` was
re-labelled from *refutation* to *witness*, which is a change of purpose, not
a change of arity — the file, its registry rows and D23's own text all say so.
(The D23 follow-up then changed its `inItself` too; see below.)

**`Models/AttributeCycle.lean`, re-labelled and then rebuilt.** The
two-element `Bool` world with a non-identity attribute reading still
typechecks under the restricted A8 and still proves
`∃ a s, Attribute a s ∧ a ≠ s`. Its role changed at D23: it is no longer a
refutation of anything (the restriction blocks the inference at the axiom),
it became the **witness that the restricted register admits a non-identity
attribute reading** — i.e. that plurality is not excluded. The D23 follow-up
then rebuilt the world so that it also **exercises the restriction as a
restriction**, which the review found no committed model did: `inItself x :=
x = false` (`perSeConceived _ := True`, `inAnother x := x = true`), so `true`
is per-se conceived and not in itself and hence not a substance
(`restrictionExercised`), while the old unconditional A8 is false on the same
world (`oldA8_fails`) and the restricted field holds
(`attributeCycle_pars1Axioms`). Its three degeneracies are disclosed in the
file: no God (`absolutelyInfinite := False`), a non-Def. IV perception
reading (`a ≠ s`), and at most one attribute per substance. What it does
*not* show is that God has two attributes, or that a two-attribute
`Pars1Axioms` world exists (open item (1) below).

**Location**: `Ethica/Pars1/AttributeCollapse.lean` (rows
`cm1-attrCollapse-conditional`, `cm1-attrCollapse-notBoth`,
`cm1-attrCollapse-sameNature`, `cm1-attrCollapse-noFinitum`);
`Ethica/Pars1/Models/AttributeCycle.lean` (rows `cm1-attrCollapse-cycle`,
`cm1-attrCollapse-cycleAttr`, `cm1-attrCollapse-fails`); the axiom itself at
row `aux8`; consumed at `IsGod` (row `1d6`), `finitumInSuoGenere` (row
`1d2`), `prop_8_substanceIsNotFinite` (row `1p8`).

**What remains open** (this entry's residual): (1) is there a `Pars1Axioms`
world carrying two distinct attributes of one God — i.e. should a
two-attribute witness be built in the FULL register (GAP-46's
every-relation-ships-with-a-witness rule points that way, the register
permits it, and registry row `model-multiAttribute` — the planned, unstarted
`Models/MultiAttribute.lean` — is the obvious home)? Note what is NOT open:
such a world already exists under `StatedAxioms`
(`A15CounterModel`'s `g₂`), so this is a question about the full register,
not about whether the idea is coherent. 1p19's hollowness (`prop_19_attr_is_god`,
row 1p19c) and the register's inability to make a non-substance eternal are
GAP-50's, not this entry's. (2) Does the
encoding owe the *opposite* commitment (`Attribute x s → ¬ inItself x`),
which D23 refused as contested? (3) 1p11's *infinitis* clause — GAP-8a,
unchanged and unaffected.

**Status**: ✅ resolved by D23 (the inference is gone; plurality permitted)
— ⏳ open for (1)–(3) above.

---

## GAP-50 — eternity is substance-bound: 1p19's attribute conjunct has no independent carrier

**Status: ⏳ OPEN — a deficit of the register, disclosed after the D23 follow-up
review showed that 1p19 is HOLLOW, not merely conditional.**

**Where it bites.** 1p19 (row 1p19) is `Eternal (god hexists) ∧ ∀ a, Attribute
a (god hexists) → Eternal a`, under the threaded premise `hin : ∀ a, Attribute
a (god hexists) → inItself a`. Kernel-checked (`prop_19_attr_is_god`, row
1p19c): `hin a ha` and `ha` together give `a = god hexists` — `Def. III`
builds `Substance a` from `hin` and A10's per-se half, and
`prop_14_onlyGodIsSubstance` identifies it with God. So `Eternal a` IS
`Eternal (god hexists)`: **1p19's second conjunct restates its first and adds
nothing to it** (rows 1p19 / 1p19b are marked PARTIAL for exactly this).

**Why the premise cannot simply be dropped — the register's structure, in four
kernel facts.**

- `Eternal x := eternal x` — a definition with no content of its own;
- A32 `ax_eternal_iff_involvesExistence : eternal x ↔ involvesExistence x` —
  the only bridge into the notion (the base-layer encoding of Def. VIII);
- A13 `ax_substance_involves_existence : Substance s → involvesExistence s` —
  the only **derivation route** to `involvesExistence`. (`involvesExistence`
  is itself an unconstrained field: a model may set it freely, and
  `Models/AttributeCycle` does, so the register *permits* a non-substance to
  be eternal — it merely derives it nowhere);
- the mode side is excluded: `prop_24 (hD1inSe) (x) (hmode : Mode x) :
  ¬ involvesExistence x`.

Together: whatever can be *derived* to `involvesExistence` is a substance, and
whatever is a mode is not eternal. An attribute that is `inItself` is a
`Substance` (Def. III is the conjunction) and so is derived eternal; an
attribute that is not in itself is not a substance, and **nothing derives**
`involvesExistence` for it — `Eternal a` unfolds to `eternal a`, A32 bridges
that to `involvesExistence a`, and neither is produced except by A13 on a
substance. **The register therefore cannot *derive* "an attribute is eternal
and not a substance"** — which is precisely what 1p19's attribute conjunct
needs in order to say anything beyond 1p19a.

It can nevertheless *permit* one: `eternal`, `involvesExistence` and
`natureRequiresExistence` are unconstrained fields, and `Models/AttributeCycle`
sets both `True` on a non-substance attribute, so `∃ x, Eternal x ∧ ¬ Substance
x` holds in a committed `Pars1Axioms` instance. The correct statement is
**permitted but never derived** — the same shape as GAP-49, and the reason the
honest complaint is that 1p19's conjunct is *underivable*, not that the
encoding cannot express it.

**This is not a weakening introduced by D23.** Before D23 the same content was
reached by *inferring* substancehood for every attribute (A10 → A8 →
`Substance` → A13 → A32), the inference 1p10's Scholium forbids. D23 moved
that assumption out of the inference and into the open, where it became
visible — as `hin` in 1p19b and as this entry. The hollowness was always
there; the restriction made it checkable.

**Resolution options — recorded, and NONE chosen here.**

(i) **Eternity of essence, separate from existence.** Def. VIII verbatim:
    *"Per æternitatem intelligo ipsam existentiam quatenus ex sola rei æternæ
    definitione necessario sequi concipitur"* — "By eternity I understand
    existence itself, insofar as it is conceived to follow necessarily from
    the definition alone of an eternal thing." On the essence route an
    attribute's eternity follows from God's definition (Def. IV: the attribute
    expresses the substance's essence) without the attribute being a
    substance, so 1p19's attribute conjunct could be stated without `hin`. Cost:
    a second eternity notion (`eternalEssenceOf`, or an essence-route `eternal`)
    plus a bridge to `Eternal`, i.e. new vocabulary and a bridge axiom.
(ii) **An A47-style bridge** — `Attribute a s ∧ Eternal s → Eternal a`, priced
    and catalogued as Section III (auxiliary axiom, with the demotion story
    Section III owes). Cheapest path to a non-hollow 1p19: with 1p19a's
    `Eternal (god hexists)` it yields the attribute conjunct with NO `hin`, and
    the second conjunct then carries real — if axiom-conditional — content.
    It also states, as an axiom, the very reading D23 declined to infer, which
    is the interpretive cost to weigh.
(iii) **Accept the collapse** and read 1p19 as restating 1p19a — the current
    state: rows 1p19 / 1p19b PARTIAL, `prop_19_attr_is_god` carrying the
    disclosure. Honest minimum; states nothing Spinoza does not.

The options are not equivalent commitments: (i) adds a notion, (ii) adds an
axiom and picks a side of the 1p10s/1p4/1p19 dispute, (iii) adds nothing and
claims less. Choosing is the owner's call, and is not made here.

**Cross-references.** GAP-49 (is an attribute a substance? — the interpretive
question D23 left open, and the reason `hin` is stated rather than derived);
D23 (the A8 restriction that made the premise explicit). Registry rows 1p19,
1p19b, 1p19c. Location: `Ethica/Pars1/Propositions2.lean`
(`prop_19_attributesEternal`, `prop_19_godAndAttributesEternal`,
`prop_19_attr_is_god`).

---

## GAP-51 — the imitation of affects (P3p24–P3p31): imitation, affirmation/denial, promotion/removal, ambition, glory/shame, constancy

**Location**: `Ethica/Pars3/Propositions.lean` —
`prop_324_odiumAmorErgaCausam`, `prop_325_affirmareNegare`,
`prop_326_affirmareNegareOdiosum`, `prop_327_imitatioAffectuum`,
`prop_328_promovereAmovere`, `prop_329_agereAversari`,
`prop_330_gloriaPudor`, `prop_331_constantiaFluctuatio`; nine new
`Pars3World` vocabulary fields (rows `ont3-*`): `conatusAdAffirmandum`,
`conatusAdNegandum`, `conducitAdLaetitiam`, `conducitAdTristitiam`,
`conatusAdPromovendum`, `conatusAdAmovendum`, `aspicitCumLaetitia`,
`conatusAdAgendum`, `causaInternaAffectus`; registry rows `3p24`–`3p31`
(partial), `3p24n` / `3p26n` / `3p27n1` / `3p27c1`–`3p27c3` / `3p27n2` /
`3p29n` / `3p30n` / `3p31c` / `3p31n` (deferred), and the witness
`Ethica/Pars3/Models/ImitatioWitness.lean` (rows `cm3p25_*`–`cm3p30_*`).
`docs/auxiliary_axioms.md` is **unchanged**: no Section III entry is added.

**GAP-46's two standing rules, applied.** The demonstrationes' relational
vocabulary was inventoried against the class fields FIRST. Nine words had no
field (the *x*-targeted conatus forms, *conducere*, *aspicere*, and the
mirror `causaInternaAffectus`), so nine unconstrained vocabulary fields were
added rather than pricing hidden missing relations; *egit* was HOMED in
`CausaAdequata` (D2/D3's *agere*, the `comprehendit` D26 precedent), and
*repugnare* / *vel destruere* are folded by the text's own *sive* / *vel*
pairings. Per the second rule, the witness `ImitatioWitness.lean` inhabits
every new field and fires `prop_325`, `prop_327`, `prop_328`, `prop_329`,
`prop_330` non-vacuously (one representative pair per relation, disclosed).

**What is derived vs priced (per proposition).**
- `prop_324`: P3p22's mirror on the hated object — the P3p23 transmission
  (`htransmissio`/`htransmissioDolor`) and the def-VII/VI causes
  (`hodioExCausa`/`hamorExCausa`) are §5 bridges; no theorem is consumed
  directly because `prop_323`'s conclusion is a conjunction of both limbs.
- `prop_325` / `prop_326`: **PACKAGING (near-trivial, labelled as such per
  TRANSPARENCY rule 8)** — the *affirmare* / *negare* pair on the
  loved-or-self and hated object, two one-line instantiations of two §5
  bridges each (`haffirmare`, `hnegare`). `conatusAdAffirmandum` /
  `conatusAdNegandum` are NOT the Pars II `Affirmatio` / `Negatio`
  primitive (unary 2p49 vocabulary) and no register statement ties them.
  Disclosed at `prop_325`: the *de nobis deque re amata* scope premise
  `_hs` is inert (underscore-prefixed, unconsumed), and `haffirmare`
  quantifies a fresh `x'` free of `a'`, so the conclusion's `x` is an
  arbitrary Thing unrelated to the affect imagined.
- `prop_327`: **PACKAGING (near-trivial, labelled as such per TRANSPARENCY
  rule 8)** — a single application of `himitatio` (2p16/2p17
  resemblance-transfer); the bridge carries the whole imitation principle.
  `similis` (existing P3p16 field) is used of affects as the demonstratio
  does; `_hnullus` (*nullo affectu prosecuti*) is deliberately unconsumed.
- `prop_328`: **PACKAGING (near-trivial, labelled as such per TRANSPARENCY
  rule 8)** — promoting/removing what conduces to joy/sadness, two one-line
  instantiations of two §5 bridges (`hpromovere`, `hamovere`) carrying
  3p12/2p17/2p7c and 3p13/3p20. `conducitAdLaetitiam` /
  `conducitAdTristitiam` tie the affect by NAME ONLY (one-place; unlike
  `causaExternaAffectus y a` / `causaInternaAffectus x a` which take the
  affect as an argument); the one-place form was kept because the text
  names joy/sadness as the target of *conducere* without quantifying an
  affect value (the `imaginatioDefixa` precedent), disclosed at the field
  docs and rows.
- `prop_329`: **PACKAGING (near-trivial, labelled as such per TRANSPARENCY
  rule 8)** — doing what men regard with joy / shrinking from it, two
  one-line instantiations of two fresh §5 bridges (`hagere`, `hversio`);
  the theorem references neither `prop_327` nor `prop_328` (it does not
  consume them); de-dicto *imaginamur homines* scope disclosed as
  unencoded.
- `prop_330`: **PACKAGING (near-trivial, labelled as such per TRANSPARENCY
  rule 8)** — glory/shame as internal-cause joy/sadness, two one-line
  instantiations of two fresh §5 bridges (`hgloria`, `hpudor`); the
  theorem references neither `prop_327` nor `prop_328` (it does not
  consume them); `causaInternaAffectus` prices the idea side as unencoded
  (mirror of `causaExternaAffectus`).
- `prop_331`: **PACKAGING (near-trivial, labelled as such per
  TRANSPARENCY rule 8; limb 1 is its hypothesis repeated)** — the first
  conjunct is literally the premise `hamor : Amor m x`: `hconstantius`'s
  consequent equals its first antecedent (identity bridge), so
  `hamorAlterius` and `himaginaturAmoris` cannot change the output; the
  text's *constantius* is unencoded (GAP-47's unencoded-measure family),
  and a non-vacuous form would need a graded constancy relation or
  intensity order. Second limb is one instantiation of `hfluctuatio` (a
  fresh §5 bridge pricing P3p27's imitation on `aversatur` + P3p17's
  `Amor ∧ Odium`; no separate fluctuation field; no reference to
  `prop_327`). The *cupere* limb is unformalised (`Cupiditas` is unary;
  the 3p22 odio-limb precedent).

**Not priced, disclosed as unencoded**: *constantius* and the *plus justo*
scholia (degree claims, GAP-47 family); de-dicto imagination scope
(*imaginamur homines …*) throughout the arc; plurality (*reliquos*,
*homines*) represented by one element; the *nullo affectu prosecuti*
condition as a caveat; *animi fluctuatio* as a named field (homed in P3p17's
conjunction); all scholia/corollaries of the arc (quoted rows).

**Status**: ⏳ open (§5 hypotheses; GAP-51). Registry rows `3p24`–`3p31`
(partial), nine `ont3-*` rows (proved — vocabulary), eleven deferred
scholium/corollary rows, six model rows.

---

## GAP-52 — possession, reciprocation, jealousy, recollection, desire, hatred, harm/benefit (P3p32–P3p40)

**Location**: `Ethica/Pars3/Propositions.lean` —
`prop_332_gaudiumSolius`, `prop_333_amorReciprocus`,
`prop_334_gloriaExAmore`, `prop_335_zelotypiaOdium`,
`prop_336_recordatioPotiri`, `prop_337_cupiditasProAffectu`,
`prop_338_odiumExAmato`, `prop_339_odiumAmorBeneficium`,
`prop_340_odiumReciprocum`; three new `Pars3World` vocabulary fields
(rows `ont3-*`): `potitur`, `invidet`, `conatusAdPotiendum`; registry rows
`3p32`–`3p40` (partial), `3p32n` / `3p35n` / `3p36c` / `3p36n` / `3p39n` /
`3p40n1` / `3p40c1` / `3p40c2` / `3p40n2` (deferred), and the witness
`Ethica/Pars3/Models/ImitatioWitness.lean` (rows `cm3p32_*`–`cm3p40_*`).
`docs/auxiliary_axioms.md` is **unchanged**: no Section III entry is added.

**GAP-46's two standing rules, applied; vocabulary reconciled (L4).**
`potitur x y` ("x possesses/enjoys y"; P3p32/35/36) is distinct from
`Amor`/`aspicitCumLaetitia` (affective attitudes) and `Laetitia` (unary affect
predication); no same-stem field existed. `invidet x y` ("x envies y"; P3p35)
is **distinct from `Odium`** — P3p35 names hatred of the loved object and envy
of the rival separately, and the scholium joins them only as *zelotypia*; no
register statement ties them. `conatusAdPotiendum k x c` ("endeavour k
directed at possessing x under circumstance c"; P3p36) is reconciled with the
same-stem `potitur` as **related by nothing in the register** (possession state
vs possession-directed conatus; no definition, no bridge — the
`conatusAdImaginandum`/`imaginatur` precedent). Per the second rule,
`ImitatioWitness.lean` inhabits every new field (`newVocabularyInhabited`)
and fires all nine propositions non-vacuously (`witness_332`–`witness_340`).

**What is derived vs priced (per proposition; every theorem carries
`**PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8)**`).**
- `prop_332`: one instantiation of `hprevent` (P3p27c1/P3p28 priced);
  `potitur` consumed. *unus solus* exclusivity, *obstare* and *efficere ne*
  disclosed; *ne potiatur* read through existing `conatusAdAmovendum` (the
  text's own P3p28 *amovere*). Does **not** reference `prop_327`/`prop_328`.
- `prop_333`: one instantiation of `hcontra` (P3p12/P3p29/P3p13s priced);
  *ut nos contra amet* spelled via 3p13s (`Laetitia a`, `afficiturMente r a`,
  `causaExternaAffectus m a`). Reuses existing `conatusAdPromovendum` with the
  affect `a` as target. Does **not** reference `prop_329`/`prop_328`.
- `prop_334`: **consumes `prop_333`** (real call) + `hgloria` (P3p11/P3p30);
  comparative degree *quo majore … eo magis* disclosed unencoded.
- `prop_335`: two-line composition of `hodium`/`hinvidia` (P3p34/P3p28/P3p31/
  P3p15c/P3p23/P3p11s/P3p13s priced); `potitur`, `invidet` consumed.
  *eodem vel arctiore*, *solus*, *sibi jungere* disclosed. Does **not**
  reference `prop_334`/`prop_328`.
- `prop_336`: one instantiation of `hcupit` (P3p15/P3p28 priced);
  `conatusAdPotiendum` consumed; *semel*/*ac cum primo* and the plural
  circumstances disclosed. Does **not** reference `prop_328`/`prop_315`.
- `prop_337`: two one-line instantiations of `hamovere`/`hpromovere`
  (P3p11s/P3p7/P3p5/P3p9s/affect defs priced); *eo major quo affectus major*
  and the *prae odio vel amore* limbs disclosed (the text itself reduces them
  to sadness/pleasure; `Amor`/`Odium` have no `oriturEx` slot).
- `prop_338`: one instantiation of `htristitia`; conclusion
  `∃ s, Tristitia s` (additional sadness) does **not** repeat the premise
  `Odium m x`; all comparisons (*majore odio*, *ex pari causa*, *quam si
  nunquam amavisset*) disclosed. Does **not** reference `prop_333`/`prop_337`.
- `prop_339`: **consumes `prop_328`** (real call): `hodioTristitia`/
  `hamorLaetitia` price the 3p13s reductions and `prop_328` yields removal of
  the hated `x` + promotion of the loved `y`. Exception *nisi ex eo majus sibi
  malum oriri timeat* and *malum*/*bonum* disclosed not carried; *malum
  inferre* / *benefacere* read through the P3p28 targets.
- `prop_340`: one instantiation of `hreciprocatio` (P3p27/P3p13s priced);
  *nec se ullam odii causam illi dedisse credit* **dropped and disclosed**
  (not an inert premise); de-dicto scope de-re. Does **not** reference
  `prop_327`/`prop_330`.

**Not priced, disclosed as unencoded**: the comparative/degree claims
throughout (*eo magis*, *majore*, *eo majore quo*) — GAP-47's unmeasured-degree
family; exclusivity (*unus solus*) and bond comparison (*eodem vel arctiore
vinculo amicitiae*); *obstare*, *sibi jungere*, *semel*/*ac cum primo*,
circumstance plurality, belief/cause-attribution (*credit*), the fear exception
(*nisi … timeat*), *malum*/*bonum* definitions, and all scholia/corollaries of
the arc (quoted rows). No inert (underscore-prefixed) hypothesis is introduced;
the dropped P3p40 premise is recorded here and in the row note.

**Status**: ⏳ open (§5 hypotheses; GAP-52). Registry rows `3p32`–`3p40`
(partial), three `ont3-*` rows (proved — vocabulary), nine deferred
scholium/corollary rows, ten model rows (rows 455 → 486).

---

## GAP-53 — reciprocal love, benefit/gratitude, hatred's increase, love vanquishing hate, class/nation generalisation, joy-with-pain, cause-reassociation, free vs necessary (P3p41–P3p49)

**Location**: `Ethica/Pars3/Propositions.lean` —
`prop_341_amorContra`, `prop_342_beneficiumIngratum`,
`prop_343_odiumReciprocoAmore`, `prop_344_odiumInAmorem`,
`prop_345_odiumInAmata`, `prop_346_classisAmorOdium`,
`prop_347_laetitiaCumTristitia`, `prop_348_amorOdiumPerCausam`,
`prop_349_amorOdiumLiberum` (distributive `Amor m x ∨ Odium m x`); one new
`Pars3World` vocabulary field (row
`ont3-eiusdemClassis`): `eiusdemClassis`; registry rows `3p41`–`3p49`
(partial), `3p41n1` / `3p41c` / `3p41n2` / `3p44n` / `3p47n` / `3p49n`
(deferred), and the witness `Ethica/Pars3/Models/ImitatioWitness.lean`
(rows `cm3p41_vocabInhabited`, `cm3p41_witness_341`–`cm3p49_witness_349`).
`docs/auxiliary_axioms.md` is **unchanged**: no Section III entry is added.

**GAP-46's two standing rules, applied; vocabulary reconciled (L4).**
`eiusdemClassis y x` ("y is of the same class or nation as x"; P3p46) is
**distinct from `similis`** — P3p16/P3p27 similarity is a felt likeness of
nature/affect, while P3p46's class/nation is the generic universal name
under which a cause is imagined, with no resemblance claim; no register
statement ties them, no same-stem field exists, distinct from
`inEodemIndividuo`. Latin anchor: P3p46 *"sub nomine universali classis vel
nationis tanquam causa … omnes ejusdem classis vel nationis amabit vel odio
habebit"*. `ImitatioWitness.lean` inhabits `eiusdemClassis` at
`(thingW, otherW)` (`eiusdemClassisInhabited`) and fires all nine
propositions non-vacuously (`witness_341`–`witness_349`, with the guessed
world relations widened so each bridge is discharged by real inhabitants —
disclosed as one representative witness, no textual-adequacy claim).

**What is derived vs priced (per proposition; every theorem carries
`**PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8)**`).**
- `prop_341`: one instantiation of `hreciprocatio` (P3p27/P3p13s priced,
  borrowed from P3p40 by *eadem via*); *credit* clause **dropped and
  disclosed** (not an inert premise). Does not reference `prop_327`/`prop_340`.
- `prop_342`: **consumes `prop_333`** (real call) for the reciprocal-love
  conatus, then `hcontristatur` (P3p34/P3p30s/P3p12/P3p19 priced);
  *beneficium contulit* / *ingrato animo accipi* priced in the bridge.
- `prop_343`: two one-line instantiations `haugetur`/`hreflexio`;
  limb 1 **repeats the premise `Odium m o`** (L2, *augetur* unmeasured);
  destruction by the prevailing conatus not carried. Does not reference
  `prop_340`/`prop_341`.
- `prop_344`: one instantiation `hlaetitiaAddita`; conclusion is the added
  joy only (mirror of `prop_338`); *plane vincitur* / comparative disclosed.
  Does not reference `prop_338`/`prop_337`.
- `prop_345`: one instantiation `hodiumConclusio` (P3p40/P3p13s/P3p21
  priced); reuses `similis`. Does not reference `prop_340`.
- `prop_346`: one instantiation `hgeneralis` (P3p16 priced); `eiusdemClassis`
  consumed; conclusions universal over the class; *a sua diversæ*, universal
  name, reflexivity disclosed; joy/sadness disjoined.
- `prop_347`: one instantiation `hacompaniatio` (P3p27 priced); limb 1
  **repeats the premise `Laetitia j`** (L2); injury language priced.
  Does not reference `prop_327`/`prop_320`.
- `prop_348`: two one-line instantiations `hdestruitAmor`/`hdestruitOdium`
  (P3p13s definitional reading priced); only the whole-destruction limb
  *prorsus* stated, *ex parte* diminution disclosed unencoded; second cause
  premise + `c ≠ x`.
- `prop_349`: the demonstration **distributes** (*eandem amabimus vel odio
  habebimus*), so the conclusion is the disjunction `Amor m x ∨ Odium m x`
  (whichever affect the joy/sadness cause supplies), NOT a conjunction of
  both; two conditional instantiations `hamor`/`hodium` (P3p13s/P3p48
  priced) over `haffect`; `Free x` existing Pars I vocabulary, with the
  GAP-9 caveat (`Free` is a thin alias over the unconstrained
  `freelyExistent` primitive capturing only Def. VII's existence clause —
  `causa libera` unavailable at this layer, even `Free (god)` needs a
  bridge); comparative and `Constrained` side disclosed. Does not reference
  `prop_348`. Witness `witness_349` exercises the distributive disjunction
  (joy branch left disjunct); `witness_348` re-instantiated at the non-self
  pair `(thingW, otherW; c = mindW)`.

**Not priced, disclosed as unencoded**: all comparative/degree claims
(*augetur*, *major … quam*, *summo*, *ex parte*) — GAP-47's
unmeasured-degree family; *beneficium*/*gratitudo* as fields; *sub nomine
universali*, *a sua diversæ*, class reflexivity; *destrui aut alio malo
affici* as an injury field; all scholia/corollaries of the arc (quoted
rows). No inert premise is introduced; dropped P3p41 *credit* clause recorded.

**Status**: ⏳ open (§5 hypotheses; GAP-53). Registry rows `3p41`–`3p49`
(partial), one `ont3-*` row (proved — vocabulary), six deferred
scholium/corollary rows, ten model rows (rows 486 → 512).

---

## GAP-54 — the last ten Pars III propositions: omens, diversity of affects, contemplation, wonder, active affects (P3p50–P3p59)

**Location**: `Ethica/Pars3/Propositions.lean` —
`prop_350_resPerAccidensSpeiMetus`, `prop_351_diversimodeAffici`,
`prop_352_contemplatioBrevis`, `prop_353_mensSeContemplatur`,
`prop_354_mensPotentiamImaginatur`, `prop_355_impotentiaTristitia`,
`prop_356_speciesAffectuum`, `prop_357_affectusProEssentia`,
`prop_358_laetitiaCupiditasActio`, `prop_359_nulliAliiAffectus`; one new
`Pars3World` vocabulary field (row `ont3-ponitPotentiam`): `ponitPotentiam`;
registry rows `3p50`–`3p59` (partial), `3p50n` / `3p51n` / `3p52n` /
`3p53c` / `3p55c1` / `3p55n1` / `3p55c2` / `3p55n2` / `3p56n` / `3p57n` /
`3p59n` (deferred), and the witness `Ethica/Pars3/Models/UltimaWitness.lean`
(rows `cm3p50_vocabInhabited`, `cm3p50_witness_350`–`cm3p59_witness_359`).
`docs/auxiliary_axioms.md` is **unchanged**: no Section III entry is added.

**GAP-46's two standing rules, applied; vocabulary reconciled (L4).**
`ponitPotentiam x m` ("`x` posits (affirms) mind `m`'s power of acting";
P3p54 *"quæ ipsius agendi potentiam ponunt"*, demonstratio *"quod ipsius
agendi potentiam affirmat sive ponit"*, P3p55 *"quæ ipsius agendi potentiam
ponit"*) is **distinct from `ponitExistentiam`** (P3p19: an image posits a
thing's EXISTENCE, not a mind's power), from `exprimitPotentiam` (unary: a
thing expresses God's power), and from `augetPotentiam` /
`minuitPotentiam` (an affection increases/diminishes a BODY's power); no
register statement ties them, no same-stem field for *potentiam ponere*
existed. `spes` / `metus` are **not** added as fields: their definitions
are affect definitions XII–XV of the text's list after P3p59 and row
`3p18n2` quoted them unformalised at the time (future-direction plus a
degree of doubt, absent at this layer); they are now encoded as the defs
`Spes` / `Metus` / `Securitas` / `Desperatio` at rows 3ad12–3ad15 (GAP-55),
still not as `spes`/`metus` fields; P3p50 is stated at the joy/sadness level the
scholium itself gives it (*per definitionem spei et metus … lætitiæ aut
tristitiæ sunt causa*). The fresh witness world `Uw` (nine elements) is
needed because P3p58/P3p59 require a joy action and a desire action
(`Actio m x := Affectus x ∧ CausaAdequata m x`) while P3p59's bridge
requires a sad affect that is not an action — `Laetitia = {joyW, joyW2}` and
`Tristitia = {sadW}` are disjoint on `Uw`, whereas on `ImitatioWitness`'s
`Iw` they coincide. `ponitPotentiam` is inhabited at `(thingW, mindW)` and
all ten propositions fire non-vacuously (`witness_350`–`witness_359`); the
four existing `Pars3World` instances carry the new field as `False`
(disclosed: one representative witness, no textual-adequacy claim).

**What is derived vs priced (per proposition; every theorem carries
`**PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule 8)**`).**
- `prop_350`: one instantiation of `hspeiMetus` (P3p15 *eadem via* and
  3p18s2 priced); conclusion `∃ a, (Laetitia a ∨ Tristitia a) ∧
  causaPerAccidens x a` — the *aut* disjunction preserved (L7); *spes*/
  *metus* disclosed as non-fields. Does not reference `prop_315`.
- `prop_351`: two one-line instantiations `hdiversi` / `htempore` (2post3,
  A1-after-2p13-lemma priced); both conclusion limbs are the two
  demonstratio claims (L2 disclosed); *diversis temporibus* / *eodem
  tempore* not carried (no temporal ordering, GAP-25 family); *diversimode*
  = distinct affects of one external-cause object.
- `prop_352`: two one-line instantiations `hcommunis` / `hsingularis`
  (2p18 association; def-IV `imaginatioDefixa`); the comparative *non
  tamdiu contemplabimur* not carried (GAP-25/GAP-47); the two *vel*-joined
  descriptions of the common object priced in the bridge; *contemplamur*
  carried by `imaginatur`.
- `prop_353`: one instantiation `hlaetitia` (2p19/2p23; 3p11s); premise
  `imaginatur m m`; *suamque agendi potentiam* and the *eo magis quo …
  distinctius* degree priced/disclosed.
- `prop_354`: one instantiation `hpotentia` (P3p7 priced; does not
  reference `prop_37`); `ponitPotentiam` consumed.
- `prop_355`: **consumes `prop_354`** (real call) then `hcoercetur`
  (3p11s *conatus coercetur* → sadness); *impotentiam* and the constraint
  mechanics priced.
- `prop_356`: one instantiation `hspeciem`; conclusion `a ≠ b` for two joy
  affects with distinct external causes; the *tot species … quot* cardinality
  equality not carried (GAP-8a family); *causæ diversæ naturæ* encoded by
  `x ≠ y`; desire limb priced in the bridge.
- `prop_357`: one instantiation `hdiscrepat` over `estActualisEssentia`
  + `afficiturMente`; the *tantum … quantum* correspondence not carried
  (GAP-47/GAP-8a); *individui* carried by `afficiturMente` individuals.
- `prop_358`: **consumes `prop_353`** (real call: the joy) then `hactio`
  (2p43/2p40s2/3p1) and `hcupiditas` (3p9); conclusion existence of a joy
  action and a desire action (`Actio` = D3 EXPLICATIO def); the *præter …
  quæ passiones sunt* contrast is not a ¬Passio conjunct (CausaAdequata /
  CausaInadaequata unrelated, D18 no-exclusivity).
- `prop_359`: **consumes `prop_358`** (real call: existence conjuncts) and
  bridges `htres` / `htristitiaNonActio` (3p11s/3p1); conclusion
  `(∀ a, Actio m a → Laetitia a ∨ Cupiditas a)` conjoined with `prop_358`'s
  existence; the *vel* preserved (L7).

**Not priced, disclosed as unencoded**: all comparative/degree/cardinality
claims (*non tamdiu*, *eo magis quo distinctius*, *tantum … quantum*, *tot
… quot*) — GAP-47 / GAP-8a families; temporal markers (*diversis
temporibus*, *eodem tempore*) — GAP-25 family; *spes*/*metus*,
*impotentia*; all
scholia/corollaries of the arc (quoted rows). No inert premise is
introduced; P3p51's two bridge hypotheses are the two demonstratio claims
(disclosed per L2).

**Status**: ⏳ open (§5 hypotheses; GAP-54). Registry rows `3p50`–`3p59`
(partial), one `ont3-*` row (proved — vocabulary), eleven deferred
scholium/corollary rows, eleven model rows (rows 512 → 545).

---

## GAP-55 — the affect definitions after IV (AFFECTUUM DEFINITIONES V–XXIV): the new vocabulary and its disclosed clauses

**Location**: `Ethica/Pars3/Definitions.lean` — the affect definitions
`Contemptus`, `Propensio`, `Aversio`, `Devotio`, `Irrisio`, `Spes`, `Metus`,
`Securitas`, `Desperatio`, `Gaudium`, `ConscientiaeMorsus`, `Commiseratio`,
`Favor`, `Indignatio`, `Existimatio`, `Despectus`, `Invidia`, `Misericordia`
(VI *Amor* and VII *Odium* are the existing primitives, not redefined);
registry rows `3ad5`–`3ad24` (partial) and the seventeen new vocabulary rows
`ont3-imaginatioParumTangens` / `ont3-imaginaturInesse` / `ont3-inconstans` /
`ont3-dubitatDeEventu` / `ont3-causaDubitandiSublata` /
`ont3-imagoReiPraeteritae` / `ont3-praeterSpemEvenit` / `ont3-Malum` /
`ont3-evenit` / `ont3-benefecit` / `ont3-malefecit` / `ont3-plusJustoSentit` /
`ont3-minusJustoSentit` / `ont3-contristaturExAlteriusFelicitate` /
`ont3-gaudetExAlteriusMalo` / `ont3-gaudetExAlteriusBono` /
`ont3-contristaturExAlteriusMalo` (proved — vocabulary). `docs/auxiliary_axioms.md`
is **unchanged**: no Section III entry is added.

**GAP-46's two standing rules, applied; vocabulary reconciled (L4).**
Every field added to `Pars3World` is unconstrained vocabulary, not an axiom;
the class's satisfiability witness (`Ethica/Pars3/Models/Witness.lean`) sets
all ninety-nine fields to `False`, so the extension is consistent and no §6(d)
migration is owed. The new vocabulary is also INHABITED on a fresh witness
`Ethica/Pars3/Models/AffectusWitness.lean`: `affectusDefinitionesInhabited`
(row `cm3ad_definitionsInhabited`) proves all eighteen definitions hold on
the eleven-element world `Fw` (narrow graphs; vocabulary class only, no
axiom stack — disclosed in the file). Each new field carries its Latin anchor and its
reconciliation in the field doc and the `ont3-*` row. The reconciliations:

- `imaginatioParumTangens` (V) **distinct from `imaginatioDefixa`**
  (`Admiratio`, IV): both are imagination predicates; the text sets wonder
  and contempt opposed (3p52s) and no register statement ties them.
- `imaginaturInesse m q x` (XI) **distinct from `imaginatur m x`** and
  **`imaginaturAlterumAffectum m x a`**: the *inesse* construction is
  three-place; no register statement ties the three.
- `inconstans` (XII/XIII) has no same-stem field; it is not derived from
  the transition primitives, and the EXPLICATIO's *non dari spem sine metu
  neque metum sine spe* is **not** a consequence of it.
- `dubitatDeEventu m x` (XII/XIII) and `causaDubitandiSublata m x` (XIV/XV)
  are **distinct and unrelated**: the XV EXPLICATIO itself distinguishes
  *de re non dubitare* from *certitudinem habere* (*"Aliud enim esse
  ostendimus … de re non dubitare, aliud rei certitudinem habere"*).
- `imagoReiPraeteritae i` (XVI/XVII) is **distinct from
  `junctaImaginiTemporis`** (P3p18 holds past-or-future as ONE unanalysed
  junction, so it cannot state *præteritæ*) and from `imagoRei i x`.
- `praeterSpemEvenit x` (XVI/XVII) is **distinct from `evenit e y`**
  (XVIII — a different valency) and from the affect def `Spes`.
- `Malum e` (XVIII) has no Pars I–II counterpart; `evenit e y` (XVIII) is
  **distinct from `oriturEx`** (dependence, not occurrence).
- `benefecit x y` (XIX) and `malefecit x y` (XX) are **distinct from each
  other, from `destruit`, and from `augetPotentiam`/`minuitPotentiam`**; no
  benefit field existed before (P3p42's *beneficium* had been priced in the
  `hcontristatur` bridge, GAP-52).
- `plusJustoSentit m x` (XXI) and `minusJustoSentit m x` (XXII) are
  **distinct from each other** and from `Existimatio`/`Despectus` (the defs
  built on them). The degrees *plus justo* / *minus justo* themselves are
  disclosed, not encoded (no degree measure).
- `imagoReiPraeteritae i` (XVI/XVII) anchor mapping: the Latin says *idea
  rei præteritæ*; *idea* is read as image per P3p18 (*imago rei præteritæ
  aut futuræ*); the anchor is for the clause, not the field name.
- Disclosed type shifts: `Contemptus q` in `Irrisio` (XI) uses Def. V's
  imagination predicate for the despised thing/quality `q`; `imaginatur`
  carries imagined content in `Commiseratio` (XVIII), and the Latin
  *quem nobis similem esse imaginamur* is asserted as `similis y m` rather
  than imagined.
- the four reaction fields (XXIII/XXIV) are **distinct from each other,
  from `Tristitia`/`Laetitia`, and from `invidet m x`**.
- `Aversio` (IX, a def over `Tristitia` + `causaPerAccidens`) is
  **reconciled with `aversatur m x`** (Pars II–III field, row
  `ont-aversatur`, P3p13c): same stem, different vocabulary — a mind's
  shrinking from a thing vs the affect definition over an affect-instance;
  no register statement ties them.
- `Invidia` (XXIII, a def over `Odium` + the two reaction fields) is
  **reconciled with `invidet m x`** (P3p35 field, row `ont3-invidet`):
  same stem, different vocabulary; no register statement ties them.

**What is a def over existing vocabulary, what needed a field.** *Over
existing vocabulary only*: X `Devotio` (`Amor m x ∧ Admiratio x`). *Over
existing + new vocabulary*: the rest. *Already existing, row points at the
field*: VI `Amor`, VII `Odium` (the `Amor`/`Odium` positional disclosure).
*New fields*: the seventeen `ont3-*` fields listed above.

**Encoding disclosures (NOT encoded; carried by a field name or def doc,
not priced as hypotheses).** The *concomitante idea* clause of VIII/IX (no
accompaniment / idea-of-a-cause relation — the same price paid at
`causaExternaAffectus` for VI/VII); the *mentem adeo parum tangit* degree
and *magis … quam* comparison of V; the *aliquatenus* degree of XII/XIII;
the *alteri*/*alterius* non-identity in XVIII–XX, XXIII, XXIV (the second
argument is the other; no distinctness conjunct is added); the
*quatenus … ita afficit ut* of XXIII/XXIV, which is a conjunction of the
genus with the reaction fields (*et contra* = ∧, the Latin's connective
preserved — L7); the EXPLICATIOs' notes (XII/XIII's *non dari spem sine
metu*, XIV/XV's *non dubitare* vs *certitudinem habere*, XVIII's
*commiseratio* vs *misericordia*, XXIII's opposition of envy and
misericordia) are recorded, not derived. The text's own passing-over of
*veneratio* and *dedignatio* (*"Definitiones venerationis et dedignationis
missas hic facio"*) is recorded and is not a row. **No definition is
forced against the Latin**: where a clause has no vocabulary, the def says
so; no def asserts its negation.

**Status**: ⏳ open (encoding disclosures; GAP-55). Registry rows
`3ad5`–`3ad24` (partial), seventeen `ont3-*` rows (proved — vocabulary).
Registry 545 → 583 rows (20 definition rows 3ad5–3ad24 + 17 `ont3-*` vocabulary rows + the `cm3ad_definitionsInhabited` model row).

---

## GAP-56 — the affect definitions after XXIV (AFFECTUUM DEFINITIONES XXV–XLVIII) and the *affectuum generalis definitio*: the new vocabulary and its disclosed clauses

**Location**: `Ethica/Pars3/Definitions.lean` — the affect definitions
XXV *Acquiescentia in se ipso*, XXVI *Humilitas*, XXVII *Pœnitentia*,
XXVIII *Superbia*, XXIX *Abjectio*, XXX *Gloria*, XXXI *Pudor*,
XXXII *Desiderium*, XXXIII *Æmulatio*, XXXIV *Gratia* (seu gratitudo),
XXXV *Benevolentia*, XXXVI *Ira*, XXXVII *Vindicta*, XXXVIII *Crudelitas*
(seu sævitia), XXXIX *Timor*, XL *Audacia*, XLI *Pusillanimitas*,
XLII *Consternatio*, XLIII *Humanitas* (seu modestia), XLIV *Ambitio*,
XLV *Luxuria*, XLVI *Ebrietas*, XLVII *Avaritia*, XLVIII *Libido*; and the
*affectuum generalis definitio* encoded as `AffectusGeneralis`. Registry rows
`3ad25`–`3ad48` and `3agd` (partial), the twenty-nine new vocabulary rows
`ont3-contemplaturSeSuamquePotentiam` / `ont3-contemplaturSuamImpotentiam` /
`ont3-creditFecisseLiberoDecreto` / `ont3-imaginaturLaudari` /
`ont3-imaginaturVituperari` / `ont3-cupit` / `ont3-cupitPotiri` /
`ont3-memoriaFovet` / `ont3-memoriaCoercet` /
`ont3-conatusAdBenefaciendum` / `ont3-miseret` /
`ont3-conatusAdMalumInferendum` / `ont3-metuit` /
`ont3-conatusAdVitandumMalum` / `ont3-cumPericuloQuodAequalesMetuunt` /
`ont3-coerceturTimorePericuliQuodAequalesAudent` /
`ont3-coerceturAdmiratione` / `ont3-conatusAdFaciendum` /
`ont3-conatusAdOmittendum` / `ont3-placetHominibus` /
`ont3-displicetHominibus` / `ont3-immoderata` / `ont3-convivium` /
`ont3-potatio` / `ont3-divitiae` / `ont3-commixtioCorporum` /
`ont3-ideaConfusa` / `ont3-affirmatVimExistendi` /
`ont3-determinatAdHocPotiusQuamAdIllud` (proved — vocabulary).
`docs/auxiliary_axioms.md` is **unchanged**: no Section III entry is added.

**GAP-46's two standing rules, applied; vocabulary reconciled (L4).** Every
field added to `Pars3World` is unconstrained vocabulary, not an axiom; the
class's satisfiability witness (`Ethica/Pars3/Models/Witness.lean`) sets all
ninety-nine fields to `False`, so the extension is consistent and no §6(d)
migration is owed. The new vocabulary is also INHABITED on the extended
witness `Ethica/Pars3/Models/AffectusWitness.lean`: `affectusDefinitionesXXVInhabited`
(row `cm3ad_definitionsXXVInhabited`) proves all twenty-four definitions and
the general definition hold on the thirteen-element world `Fw` (two elements
added: `cupW` a desire, `factumW` a deed; narrow graphs; vocabulary class only,
no axiom stack — disclosed in the file). The old V–XXIV theorem is unaffected
by the widenings and is restated on them (disclosed). Each new field carries
its Latin anchor and its reconciliation in the field doc and the `ont3-*` row.
The reconciliations:

- `contemplaturSeSuamquePotentiam` (XXV) and `contemplaturSuamImpotentiam`
  (XXVI) are **distinct from Pars II's modal regard fields**
  `necessarioContemplatur` / `contingenterContemplatur` (2p44) and from each
  other (the EXPLICATIO sets self-complacency and humility opposed); no
  register statement ties them. The contemplated objects (self, power of
  acting, impotence, weakness) are folded into the names.
- `creditFecisseLiberoDecreto` (XXVII) is **distinct from `imaginatur`,
  `recordatur`, `plusJustoSentit`**; the *ex libero mentis decreto* clause is
  folded into the name (no free-decree vocabulary in the register).
- `Superbia` (XXVIII) is a def over EXISTING fields only (`Amor m m ∧
  plusJustoSentit m m`) — **reconciled with `Existimatio m x`** (XXI, same
  `plusJustoSentit`, distinct defs). `Abjectio` (XXIX) is likewise over
  existing fields (`minusJustoSentit m m ∧ ∃ a, Tristitia a ∧ afficiturMente
  m a`), with a **disclosed type note**: the sadness is existentially bound as
  an affect-instance, not `Tristitia m`, because `Tristitia` is over
  affect-instances while `minusJustoSentit`'s first argument is a mind.
- `imaginaturLaudari` (XXX) and `imaginaturVituperari` (XXXI) are **distinct
  from `imaginatur m x`, `imaginaturInesse`, `imaginaturAlterumAffectum`** and
  from each other; *alios* is carried by the names, *nostræ* is not encoded.
- `cupit` (XXXIII) and `cupitPotiri` (XXXII) are **distinct from each other,
  from `Cupiditas a`, from `potitur x y`, `conatusAdPotiendum k x c`** and the
  `conatusAd-*` family; *potiundi* is the gerundive of the same verb as
  `potitur`, a desire to possess vs a possession state.
- `memoriaFovet m x a` and `memoriaCoercet m a` (XXXII) are **distinct from
  `recordatur`, `secluditExistentiam`, `affectusExImagine`** and from each
  other; the *aliarum rerum … existentiam secludunt* clause is carried by the
  name of `memoriaCoercet`; `memoriaCoercet` is reconciled on the *coercetur*
  stem with `minuitPotentiam` (D3 — distinct).
- `conatusAdBenefaciendum` (XXXIV/XXXV) is **distinct from `benefecit`
  (completed deed) and the `conatusAd-*` family**; `miseret m x` (XXXV/XXXVIII)
  is **distinct from `Commiseratio` (XVIII) and `Misericordia` (XXIV)** (same
  *miser-* stem, relational *miseret* vs affect definitions).
- `conatusAdMalumInferendum` (XXXVI–XXXVIII) is **distinct from `malefecit`,
  `destruit`, the `conatusAd-*` family**; `metuit m e` (XXXIX–XLI) is
  **distinct from `Metus` (XIII) and `Timor` (3ad39)**; `conatusAdVitandumMalum`
  (XXXIX/XLII) is **distinct from `conatusAdAmovendum`, `aversatur`**.
- `cumPericuloQuodAequalesMetuunt` (XL) and
  `coerceturTimorePericuliQuodAequalesAudent` (XLI) fold the *metuunt* /
  *audent* relative clauses and *subire* into their names; both are
  **distinct from `metuit m e`** (which takes the dreaded thing as its second
  argument) and from each other, and `coerceturTimorePericuli…` is reconciled
  on the *coercetur* stem with `minuitPotentiam` (D3). The danger is not an
  argument: no `Periculum` vocabulary is added.
- `coerceturAdmiratione` (XLII) is **distinct from `Admiratio` (IV),
  `coerceturTimorePericuliQuodAequalesAudent` and `minuitPotentiam`**; the
  *mali quod timet* is NOT folded into it (it is `Malum e ∧ metuit m e`).
- `conatusAdFaciendum` (XLIII) is **distinct from `conatusAdAgendum` (P3p29's
  *agere*)** — the *facere/agere* distinction is not drawn; `conatusAdOmittendum`
  is its *et* counterpart; `placetHominibus` / `displicetHominibus` (XLIII) are
  mutually **distinct and not negations of each other**.
- `immoderata a` (XLIV–XLVII; both Latin forms *immodica* / *immoderata*) is
  **distinct from `plusJustoSentit`/`minusJustoSentit` and `inconstans`**; the
  degree is carried by the name. **No `immoderata` conjunct at XLVIII**
  (Libido) — the Latin has none and the EXPLICATIO says *sive moderata sit
  sive non sit*.
- `convivium`, `potatio`, `divitiae`, `commixtioCorporum` (XLV–XLVIII) are the
  reified objects of the two-place `cupit`/`Amor`; **distinct from each other**,
  from Pars II's body vocabulary and from the affect vocabulary.
- `ideaConfusa`, `affirmatVimExistendi`, `determinatAdHocPotiusQuamAdIllud`
  (the *affectuum generalis definitio*) are **distinct from `Vera`,
  `intrinsecasVeraeIdeae`, `cognitioPrimiGeneris`, `Idea`;
  `augetPotentiam`/`minuitPotentiam`, `ponitPotentiam`, `ponitExistentiam`,
  `involvitAffirmationem`; `determinat x y`, `conatusAdAffirmandum` /
  `Negandum`** respectively. `ideaConfusa` is **not** defined as inadequacy
  (the EXPLICATIO's *inadæquatas sive confusas* is recorded, not committed).

**What is a def over existing vocabulary, what needed a field.** *Over existing
vocabulary only*: XXVIII `Superbia`, XXIX `Abjectio`. *Over existing + new
vocabulary*: the rest of XXV–XLVIII and the general definition. *New fields*:
the twenty-nine `ont3-*` fields listed above. *Reused in its documented
reading*: `imaginaturAlterumAffectum m y a` in XXXIII `Aemulatio` (no type
shift), `conatusAdAgendum` in XL `Audacia`, `Odium`/`Amor`/`malefecit`/
`benefecit`/`plusJustoSentit`/`minusJustoSentit`/`Malum`/`Tristitia`/
`Laetitia`/`Cupiditas`/`Gloria`/`Admiratio`-family vocabulary where the Latin
uses the same word.

**The EXPLICATIOs that give species claims or glosses — recorded, not encoded.**
`Pusillanimitas` (XLI) is glossed as *"nihil aliud quam metus alicujus mali
quod plerique non solent metuere; quare ipsam ad cupiditatis affectus non
refero"*; `Consternatio` (XLII) is called *"pusillanimitatis species"* and then
a "more convenient" definition is offered (*"metus qui hominem stupefactum aut
fluctuantem ita continet ut is malum amovere non possit"*); `Desiderium`
(XXXII) is said to be *"revera tristitia"*; `Pudor` (XXXI) is distinguished
from *verecundia*; `Superbia` (XXVIII) gets an alternative wording and
*philautia*; `Crudelitas` (XXXVIII) is opposed to *clementia*; `Aemulatio`
(XXXIII) is distinguished from *imitatio*. All are quoted at the def and are
NOT encoded: the `def`s state the DEFINITIONS (the numbered sentences), and no
register statement ties the defs to the glossed species/affects.

**Encoding disclosures (NOT encoded; carried by a field name or def doc, not
priced as hypotheses).** The *concomitante idea* clause of XXVII/XXX/XXXI (no
accompaniment / idea-of-a-cause relation — the same price paid at
`causaExternaAffectus` for VI/VII); the *nostræ* of XXX/XXXI (no deed-of
relation); the degrees/comparisons *ad hoc potius quam ad illud* (the general
definition's second clause), *majorem vel minorem … quam antea* (general
definition), *majus … minore* (XXXIX), *pari amoris affectu* (XXXIV), *pari
affectu* (XXXVII), *immodica/immoderata* (XLIV–XLVII), *aliquatenus* family
(GAP-55); the *ejus æquales* (equals-typing) and *subire* (X–XLI); the
*aliarum rerum … existentiam secludunt* (XXXII, in the field name); the
*alios* (XXX/XXXI, in the field name); the *nobis ingeneratur* (XXXIII);
the *sui corporis vel alicujus ejus partis* (general definition, in the field
name); the *hoc potius quam illud* (general definition, in the field name); the
person shifts inside XXXVIII (one `m`); the *alteri*/*alterius* non-identity
(GAP-55's disclosure continues). **No definition is forced against the Latin**:
where a clause has no vocabulary, the def says so; no def asserts its
negation.

**Not a def over `Affectus`.** The general definition is encoded as
`AffectusGeneralis i` over `Idea i ∧ ideaConfusa i ∧ ∃ m, affirmatVimExistendi
m i ∧ determinatAdHocPotiusQuamAdIllud m i`; the Pars II primitive `Affectus`
and D3's `AffectusCorporis` stand unchanged and no register statement equates
them with it (the text presents the general definition as *derived*:
*"affectus quatenus ad solam mentem referuntur sic definire poterimus"*).
The row id is `3agd` (`3ad` family + `g` for *generalis*): the text gives this
definition no numeral, so `3ad49` would falsely imply an XLIX.

**Status**: ⏳ open (encoding disclosures; GAP-56). Registry rows
`3ad25`–`3ad48` and `3agd` (partial), twenty-nine `ont3-*` rows (proved —
vocabulary), `cm3ad_definitionsXXVInhabited` (model, proved).
Registry 583 → 638 rows (24 definition rows 3ad25–3ad48 + the `3agd` general
definition row + 29 `ont3-*` vocabulary rows + the `cm3ad_definitionsXXVInhabited`
model row).

---

## GAP-57 — the Pars IV opening (Definitiones I–VIII, the AXIOMA, P4p1–P4p6): the new vocabulary, definitions, and disclosed clauses

**What is encoded.** Pars IV's preface and opening: the Preface's
relativistic reading of *perfectio/imperfectio* and *bonum/malum*
(quoted at `Ethica/Pars4/Definitions.lean` header), DEFINITIONES
I–VIII (rows `4d1`–`4d8`), the stated AXIOMA (`4a1`), and P4p1–P4p6
(rows `4p1`–`4p6`), with deferred rows `4p1n`, `4p4c`, `4p6c`.
`Pars4World (Thing) extends Pars3World Thing` adds **24 unconstrained
vocabulary fields** (rows `ont4-*`), and the stated axiom is the
separate `Pars4Axioms` class field `ax41_nullaResSingularisPotentissima`
(the `Pars1Axioms`/`Pars2Axioms` pattern; `ax`-prefixed; the coverage
gate scans `Ethica/Pars4/Definitions.lean` in `AXIOM_FIELD_FILES`).

**Definition rows `4d1`–`4d8`** (the Pars III opening convention:
`3d1`–`3d3` for Pars III's opening D1–D3, `3ad*` for the affect
definitions after P3p59 — Pars IV's definitions I–VIII stand at the
part's opening, so `4d1`–`4d8`, no `a`):

- `4d1` **Bonum** — `Bonum x := certoScimusUtile x`. Pure def over
  the new field `certoScimusUtile` (L4: distinct from `Vera`,
  `IdeaAdequata`, `Laetitia`/`Tristitia`, `conducitAdLaetitiam`/
  `conducitAdTristitiam`, `benefecit`/`malefecit`). **Disclosed**: the
  certainty *certo scimus* is in the name; the *nobis* ("to us") is
  prose-only — the name `certoScimusUtile` does not carry it and no
  first-person or exemplar relation is wired in.
- `4d2` **MalumIV** — `MalumIV x := certoScimusImpedireQuominusBonumCompotes x`.
  Pure def over a new field; **not** identified with Pars III's `Malum`
  (affect def. XVIII), L4/L8 reconciliation at the field and row. The
  name carries *certo scimus*, *impedire*, *quominus*, *bonum*,
  *compotes*; **disclosed**: the *boni alicujus* ("some good")
  quantification, the *nobis* ("to us") and the subjunctive *simus* are
  carried only by the prose gloss — no quantification over goods and no
  first-person or exemplar relation is wired in.
- `4d3` **Contingens** — `ResSingularis x ∧ ¬∃y (pertinetEssentiae y x
  ∧ necessarioPonitExistentiam y x) ∧ ¬∃z (pertinetEssentiae z x ∧
  necessarioSecluditExistentiam z x)`. New fields reconciled (L4)
  with `ponitExistentiam`/`secluditExistentiam`/`ponitPotentiam`;
  Latin *vel* inside the negation → two negated existentials (L7);
  *dum ad earum solam essentiam attendimus* via `pertinetEssentiae`.
  **Disclosed (epistemic)**: the *invenimus* ("we find") is Definition
  III's own epistemic qualification — *quatenus dum ad earum solam
  essentiam attendimus, nihil invenimus* is what we find while
  attending to the essence alone, not a claim about what the thing
  could contain; no finding/cognition relation is wired in (the modal
  *necessario* loss is disclosed at the field, GAP-33 family).
- `4d4` **Possibile** — `ResSingularis x ∧ ∀c (nescimusAnCausaDeterminata
  c x)`. New epistemic field `nescimusAnCausaDeterminata` (row
  `ont4-nescimusAnCausaDeterminata`) over the ontic content
  `causaDeterminataAdProduci` (row `ont4-causaDeterminataAdProduci`,
  reconciled with `determinat`, `determinatAdHocPotiusQuamAdIllud`,
  `CausaAdequata`/`CausaInadaequata`). **The negation is EPISTEMIC**:
  *nescimus an ipsæ determinatæ sint ad easdem producendum* — we do NOT
  KNOW whether the causes are determined; the earlier
  `¬ (∃ c, causaDeterminataAdProduci c x)` form turned our ignorance
  into an ontic non-determination and is replaced. **Text
  cross-reference recorded verbatim** (Latin and Elwes): *In scholio I
  propositionis 33 partis I inter possibile et contingens nullam feci
  differentiam…* (earlier row `1p33s1`); no register statement ties
  `Possibile` and `Contingens`. **Disclosed**: no epistemic operator or
  cognition relation exists at this layer — the ignorance is a
  vocabulary predicate, not a modality over propositions.
- `4d5` **ContrariiAffectus** — `Affectus a ∧ Affectus b ∧
  diversumTrahunt a b ∧ ejusdemGeneris a b`. New fields reconciled
  with `eiusdemClassis`, `aversatur`, `Amor`/`Odium`. *nec natura sed
  per accidens sunt contrarii* disclosed, not encoded (no
  nature/accident contrariety distinction); the examples Luxuria /
  Avaritia quoted, not conjuncts.
- `4d6` **Definition VI** — a cross-reference, carried by the field
  `affectusErgaRemTemporalem m a x`; cites 3p18 scholia I–II
  (deferred rows `3p18n1`/`3p18n2`); the second paragraph on the
  limit of distinct spatial/temporal imagination is quoted and not
  encoded (no distance ordering; GAP-25/47 family). **Placeholder
  (disclosed)**: `affectusErgaRemTemporalem` is a pure placeholder —
  no register statement ties it to 3p18's temporal vocabulary and no
  theorem consumes it.
- `4d7` **Finis** — `Finis x := Cupiditas x`. Pure def over existing
  Pars III vocabulary; *appetitus* folded into `Cupiditas` by the
  register's own D1 EXPLICATIO anchor *inter appetitum et cupiditatem
  nulla est differentia* (3p9s).
- `4d8` **Virtus** — `Homo h ∧ ∃e (estActualisEssentia e h ∧
  potestasEfficiendiPerLegesSuaeNaturae e)`. Existing `Homo` and
  P3p7's `estActualisEssentia` plus the new power field (reconciled
  with `exprimitPotentiam`/`augere`/`minuere`/`ponitPotentiam`);
  *virtutem et potentiam idem intelligo* carried by the single def,
  no separate `Potentia` field (L8).

**The AXIOMA (`4a1`).** `ax41_nullaResSingularisPotentissima : ∀ x,
ResSingularis x → ∃ y, ResSingularis y ∧ y ≠ x ∧ potentior y x ∧
destruit y x`. *alia* = `y ≠ x`; *potentior et fortior* folded into
`potentior`; *a qua illa data potest destrui* = existing P3p4
`destruit`; the two sentences are one field (the second with the
destroy-clause is the stronger complete form; the first is not
duplicated as a redundant limb). **Disclosed (domain restriction)**:
the Latin's first sentence is restricted to *res singularis* (*Nulla
res singularis in rerum natura datur…*), which the field encodes; the
second sentence (*Sed quacunque data datur alia potentior a qua illa
data potest destrui*) is UNRESTRICTED (*quacunque data* — "whatsoever
thing be given"), whereas the Lean field quantifies only over
`ResSingularis x` and also requires `ResSingularis y`; the wider domain
is not encoded. **No order axioms** on `potentior`
(irreflexivity/transitivity/well-foundedness are not in the text);
the witness's finite 2-cycle satisfies the field for that reason,
disclosed at `Ethica/Pars4/Models/Witness.lean`.

**P4p1–P4p6 (rows `4p1`–`4p6`).**
- P4p1 `prop_41_falsaeIdeaePositivum`: **PACKAGING (near-trivial,
  labelled as such per TRANSPARENCY rule 8)** — one named §5 reductio
  (`habsurdum`) applied by contradiction; `¬ tolliturPraesentiaVeri p t`
  via the §5 reductio bridge `habsurdum` (2p35/2p33/2p32/P3p4);
  `prop_232_omnesIdeaeVerae` is NOT claimed consumed (not called;
  `Vera t` is a premise); the Latin cites *propositionem 4 partis III*
  where Elwes reads IV. iii (recorded). New fields `ideaFalsa`,
  `positivumIdeae`, `tolliturPraesentiaVeri`.
- P4p2 `prop_42_patimurQuatenusNaturaePars`: **PACKAGING (near-trivial,
  labelled as such per TRANSPARENCY rule 8)** — each conjunct is one
  instantiation of its own §5 bridge, on the partial-cause witness
  obtained by unfolding `Patitur m`. Unfolds the D2 def
  `Patitur` (real definitional consumption) and derives `parsNaturae m
  ∧ absqueAliisConcipiNonPotest m` from two independent bridges, one
  per conjunct. New fields `parsNaturae`, `absqueAliisConcipiNonPotest`
  (reconciled with `parsCorporis` and `perSeConceived` — using
  `¬ perSeConceived` would be a type-shift, L8).
- P4p3 `prop_43_visHominisLimitata`: **consumes the stated AXIOMA**
  (`Pars4Axioms.ax41_…`, real call) and builds `limitataPotentia f ∧
  infiniteSuperaturPotentiaExternorum f` from the axiom-witness `y`
  via two bridges; *vis qua homo in existendo perseverat* is the
  existing `conatus` relation (disclosed); the *in infinitum* chain is
  carried by `infiniteSuperaturPotentiaExternorum`'s name (no
  sequence/limit; GAP-8a/47).
- P4p4 `prop_44_homoParsNaturae`: **consumes
  `prop_43_visHominisLimitata`** (real call) and takes BOTH of its
  limbs (`limitataPotentia f`, `infiniteSuperaturPotentiaExternorum f`)
  into `hcontradictio` for the finitude the impossible immutability
  contradicts (the text cites P4p3 whole; no premise is inert, L3);
  `parsNaturae h` from a bridge,
  the denial of only-adequate-cause changes from the reductio bridge.
  Stated as two conjoined limbs, not `¬(¬P ∧ Q)`, so neither limb is
  vacuous (L2). New fields `mutationemPatitur`,
  `intelligiturPerSolamNaturam`.
- P4p5 `prop_45_visPassionisExCausaExterna`: **PACKAGING
  (near-trivial, labelled per TRANSPARENCY rule 8)** — two independent
  bridges, one per limb (`¬ definiturPotentiaNostra p f ∧
  definiturPotentiaCausaeExternae p x`); *sed* parsed as
  `¬ own ∧ external` (L7). New fields `definiturPotentiaNostra`,
  `definiturPotentiaCausaeExternae`. The *vis et incrementum …*
  measure and the *cum nostra comparata* comparison are carried by
  the field names (GAP-46/47).
- P4p6 `prop_46_affectusPertinaciterAdhaeret`: **consumes
  `prop_45_visPassionisExCausaExterna` and
  `prop_43_visHominisLimitata`** (both real calls), taking BOTH limbs
  of each (`¬ definiturPotentiaNostra p f` and
  `definiturPotentiaCausaeExternae p x`; `limitataPotentia f` and
  `infiniteSuperaturPotentiaExternorum f`) into `hsuperat` (so
  `hnostra`/`hlimit` are genuinely used; no premise inert, L3);
  `hsuperat` carries *adeoque … superare potest*, `hadhaeret` the
  *ita ut … pertinaciter adhæreat*; **PACKAGING (near-trivial, labelled
  per rule 8)** — the second limb is an instance of `hadhaeret` on the
  first. New fields `superatReliquasActiones` and `adhaeretPertinaciter`.

**What is disclosed rather than encoded (the price).** (i) The
Preface's *exemplar humanæ naturæ* comparison behind good/evil and
perfect/imperfect is quoted at the Definitions header, not a field;
(ii) the modal operators *necessario*, *infinite*, *potest* are
carried by field names (GAP-33 family) — *nescimus an* is NOT among
them: it is the epistemic vocabulary predicate `nescimusAnCausaDeterminata`
(D4; the ontic `¬ ∃` reading is rejected); (iii) the spatial/temporal
distance-limit paragraph of Definition VI is unencoded (GAP-25/47);
(iv) the *per solam ipsius naturæ leges* clause and *per solas ipsius
naturæ leges* in Definitions VIII/IV are in the field names, not
relations; (v) the *in infinitum* ascent of P4p3 is not a
sequence/limit; (vi) the *quatenus* respects remain GAP-18(b)'s family;
(vii) *nec natura sed per accidens* (D5) is a contrast about the
contrariety's status, not a negation of a field (L7); (viii) Definition
VI is a cross-reference whose scholia rows `3p18n1`/`3p18n2` stay
deferred, and `affectusErgaRemTemporalem` is a pure placeholder (no
register statement ties it to 3p18's temporal vocabulary; no theorem
consumes it); (ix) D1/D2's *nobis* ("to us"), D2's *boni alicujus*
quantification and *simus*, and the *invenimus* ("we find") of D3 are
prose-only — no first-person, exemplar, good-quantification or
finding/cognition relation is wired in; (x) the AXIOMA's second
sentence (*Sed quacunque data datur alia potentior…*) is unrestricted
in the Latin (*quacunque data*), while the Lean field quantifies only
over `ResSingularis x` and requires `ResSingularis y` — the wider
domain is not encoded. **No definition is forced against the Latin**;
every new field's doc carries its exact anchor, its L4 reconciliation
and its disclosures.

**Witness.** `Ethica/Pars4/Models/Witness.lean` (fifteen-element `P4w`,
rows `cm4_*`): defines `Pars4World` and `Pars4Axioms`; proves all
eight definitions + Definition VI's field inhabited
(`pars4DefinitionsInhabited`), and fires all six propositions
(`witness_41`–`witness_46`) with no `False.elim`. Disclosed: no Pars
I/II axiom stack instantiated; narrow graphs, not textual adequacy;
the axiom's finite 2-cycle; `intelligiturPerSolamNaturam` empty on
this world.

**Status**: ⏳ open (encoding disclosures; GAP-57). Registry rows
`4d1`–`4d8` (partial), `4a1` (partial), `4p1`–`4p6` (partial), `4p1n`,
`4p4c`, `4p6c` (deferred), twenty-four `ont4-*` rows (proved —
vocabulary), seven `cm4_*` model rows (proved). Registry 638 → 687
rows (8 definition rows + 1 axiom row + 6 proposition rows + 3 deferred
rows + 24 vocabulary rows + 7 model rows).

---

## GAP-58 — P4p7–P4p15: the affect-force vocabulary, the comparative `intensior`, the epistemic wrappers, and the disclosed clauses

**What is encoded.** Pars IV propositions VII–XV (rows `4p7`–`4p15`),
with **15 new unconstrained `Pars4World` vocabulary fields** (rows
`ont4-*`), deferred rows `4p7c`, `4p9n`, `4p9c`, `4p10n`, `4p12c`, and
nine model rows `cm4_witness47`–`cm4_witness415`. Theorems:
`prop_47_affectusPerContrariumFortiorem`, `prop_48_cognitioBoniEtMaliEstAffectus`,
`prop_49_affectusCausaPraesentiIntensior`, `prop_410_affectusCitoFuturoIntensior`,
`prop_411_affectusNecessarioIntensior`, `prop_412_affectusPossibiliIntensiorContingente`,
`prop_413_affectusContingentiPraeteritoRemissior`, `prop_414_veraCognitioNullumAffectumCoercet`,
`prop_415_cupiditasExVeraCognitioneRestinguiPotest`.

**Consumed (real calls).** `prop_414` calls `prop_41` (the affect's
nothing positive removed by the presence of the true), `prop_48` (the
cognition IS joy/sadness as conscious) and `prop_47` (coercion ⇒
contrary stronger affect). `prop_415` calls `prop_48`, `prop_45` and
`prop_43` (both limbs of each passed in full to `hvehementior`; no
inert premise). **Disclosed non-consumption** (no CONSUMED claim, L5):
`prop_47` prices the *per propositionem 5 hujus* step instead of calling
`prop_45` (which is stated for a `Passio`, while P4p7's subject is
*affectus*); `prop_410`, `prop_411` and `prop_413` price the *per
propositionem 9 hujus* step (`prop_49`'s comparison varies the imagined
presence of a cause, theirs the imagined temporal distance or the
affirmed existence — no register relation derives one comparison from
the other); `prop_415` prices the *per propositionem 7 hujus* step in
the ENABLING direction because `prop_47`'s theorem states P4p7's *nisi*
(necessary condition), not its converse. Each step is a named §5 bridge
on the consuming theorem and is repeated at its registry row.

**The comparative/intensive claims (P4p9–P4p13).** These are the
proposition's content, so the comparison is NOT dropped: a new field
`intensior a b` ("affect `a` is more intense/stronger than affect `b`")
carries it (row `ont4-intensior`), anchored on P4p9's own *"intensior
seu fortior"* and covering *intensius*, *fortior*, *vehementior*.
Disclosed at the field and the rows: (i) *cæteris paribus* is NOT
carried by the name — no ceteris-paribus operator exists (prose-only);
(ii) *remissior* (P4p13) is the converse orientation `intensior b a`;
(iii) no order axioms are committed on `intensior`, and the degree of
intensity is not measured. **P4p7's *fortior* needs no new field**:
`potentior` (row `ont4-potentior`) already folds the AXIOMA's *potentior
et fortior*, and P4p7's demonstration grounds its *fortiore* in *per
axioma hujus* — so `prop_47` uses `potentior`. `intensior` is kept
DISTINCT from `potentior` and no register statement ties them (L8,
disclosed at `ont4-intensior`); P4p15's *vehementiores* (of desires) is
`potentior`, disclosed there.

**L9 — epistemic vs ontic.** No *imaginamur / scimus / cognoscimus* is
flattened into an ontic claim: `cognitioBoniEtMali` is a cognition
predicate (and `conscius` is a conjunct of P4p8's right-hand side);
`causamInPraesentiAdesseImaginatur`, `causamNonAdesseImaginatur`,
`remCitoAffuturamImaginatur`, `remLongeFuturamImaginatur`,
`remNonDiuPraeteritamImaginatur`, `remDiuPraeteritamImaginatur`,
`remUtNecessariamImaginatur`, `remPraeteritamImaginatur` are **imagining**
predicates (the *imaginatur* is in the name); `scimusInPraesentiNonExistere`
carries BOTH the epistemic wrapper (*scimus*) and the ontic content
(*in praesenti non existere*) in its compound name, because the register
has no epistemic modality over propositions — the ontic denial is not
asserted outside the knowing. `causamNonAdesseImaginatur` is a field of
its own, not the negation of `causamInPraesentiAdesseImaginatur` (the
Latin says we imagine it *not to be present*).

**Disclosed clauses.**
- *Counterfactual unpacking* (P4p9, P4p10): *"quam si eandem … imaginaremur"*
  is encoded as a comparison between two affects sharing the thing, each
  under its own imagining premise; one mind cannot hold both imagining
  conditions at once and there is no counterfactual operator. In the
  witness both imagining predicates hold of `(mindW, bodyW)` at once
  (disclosed).
- *Respect not encoded* (P4p14): the *quatenus vera* / *quatenus ut
  affectus consideratur* contrast has no *qua*-operator (GAP-18(b)
  family): limb 1 is stated with `tolliturPraesentiaVeri` (P4p1's own
  *quatenus verum* reading) and `Vera`, limb 2 as the P4p7 condition.
- *Plurality* (P4p15): *multis aliis cupiditatibus* is one witness `d`
  with `d ≠ c` (the *aliis*); no sets/quantification over a plurality.
- *conflictamur* (P4p15) is carried by `Affectus a ∧ Passio m a`;
  *nobis* (P4p9) and the first-person *sumus/scimus* are carried by the
  field names, not by mind arguments.
- *erga rem* (P4p10–P4p13): a new field `affectusErgaRem m a x`,
  reconciled (L4) with `causaExternaAffectus` (P4p9's *cujus causam*),
  `affectusExImagine`, `Amor`/`Odium`, `affectusErgaRemTemporalem` (D6).
- *Necessity itself* (1p33s1) is not encoded; `remUtNecessariamImaginatur`
  says only that the thing is imagined as necessary; reconciled with
  `necessarioPonitExistentiam` and with `necessarioContemplatur` (2p44 —
  a different cognitive status, not identified).
- *D3/D4 on the non-necessary side*: P4p11's *possibilem vel contingentem
  sive non necessariam* is `Possibile y ∨ Contingens y`; P4p12's
  *possibilem* / *contingentem* are D4 `Possibile` / D3 `Contingens`
  (the definitions the demonstrations cite); `in futurum` is prose-only.
- *P4p8*: *nihil aliud est quam* is stated as a biconditional; *vel* as
  ∨; the *solo conceptu* non-distinction is priced in `hquare`.

**Witness.** `Ethica/Pars4/Models/Witness.lean` fires all nine new
propositions (`witness_47`–`witness_415`, rows `cm4_*`), no `False.elim`.
Graphs widened/added for the new witnesses are listed in the witness
header: `Affectus` (five members), `Vera`, `ideaFalsa`, `positivumIdeae`,
`potentior` (extra pairs), `causaExternaAffectus`/`definiturPotentiaCausaeExternae`
(two affects), `transitioAd*`/`conscius` at `affW1`, `oriturEx`/
`essentiaDeterminataAdAgendum` at `cupW`/`thingW`, the imagining
predicates and `affectusErgaRem` (narrow graphs), `scimusInPraesentiNonExistere`
at `thingW`; `intensior` is a COARSE graph (every `Affectus` member
exceeds every other — it shows the comparisons fire, not the ordering's
texture); `potentior` gains `(affW1, affW2)`, `(cupW, *)`, `(thingW, *)`
and the axiom's 2-cycle stays. No Pars I/II axiom stack is instantiated;
narrow/coarse graphs are not textual adequacy.

**Status**: ⏳ open (encoding disclosures; GAP-58). Registry rows
`4p7`–`4p15` (partial), `4p7c`, `4p9n`, `4p9c`, `4p10n`, `4p12c`
(deferred), fifteen `ont4-*` rows (proved — vocabulary), nine `cm4_*`
model rows (proved). Registry 687 → 725 rows (15 vocabulary rows + 9
proposition rows + 5 deferred rows + 9 model rows).

---

## GAP-59 — P4p16–P4p25: the comparative-ease fields, the priority field, the `appetit` homing, and the disclosed clauses

**What is encoded.** Pars IV propositions XVI–XXV (rows `4p16`–`4p25`),
with **21 new unconstrained `Pars4World` vocabulary fields** (rows
`ont4-*`), deferred rows `4p17n`, `4p18n`, `4p20n`, `4p22c`, and ten
model rows `cm4_witness416`–`cm4_witness425`. Theorems:
`prop_416_cupiditasFuturaFaciliusCoercetur`,
`prop_417_cupiditasContingentiaFaciliusCoercetur`,
`prop_418_cupiditasExLaetitiaFortior`,
`prop_419_quodBonumJudicatAppetitQuodMalumAversatur`,
`prop_420_suumUtileQuaerensVirtutePraeditus`,
`prop_421_cupitBeatumEsseCupitExistere`,
`prop_422_nullaVirtusPriorConatu`,
`prop_423_exIdeisInadaequatisNonExVirtute`,
`prop_424_exVirtuteAbsoluteExDuctuRationis`,
`prop_425_nemoSuumEsseAlteriusReiCausaConservat`.
Every proposition is labelled **PACKAGING (near-trivial, labelled as
such per TRANSPARENCY rule 8)** at its doc and its registry row.

**Consumed (real calls).** `prop_419` calls
`prop_48_cognitioBoniEtMaliEstAffectus` twice (one per limb), the
demonstration's *per propositionem 8 hujus*; the call's conclusion
`(Laetitia i ∨ Tristitia i) ∧ conscius m i` is passed in full into the
two §5 bridges `happetit` / `haversatur`. **Disclosed non-consumption**
(no CONSUMED claim, L5):
- `prop_416`: the demonstration cites *per propositionem præcedentem*
  (P4p15, mechanised as `prop_415`), whose conclusion is an existence
  (`∃ d … restinguiturPer ∨ coerceturPer`) for a desire from a TRUE
  cognition; P4p16's conclusion is the comparative ease over two cases
  and the register has no relation deriving it from that existence — the
  P4p15 step is priced in `hfacilius`.
- `prop_417`: cites the corollary 4p12c (DEFERRED, row `4p12c`).
- `prop_423`: cites *per propositionem 1 partis III* (mechanised as
  `prop_31_mensAgitEtPatitur`); prop_31's premises include
  adequate/inadequate-idea existentials P4p23 does not have (they would
  be inert) and no register statement ties `Patitur` to
  `¬ exVirtuteAgit` — priced in the bridges.
- `prop_424`: cites *per propositionem 3 partis III* (`prop_33`, four
  hypotheses inert here) and *per corollarium propositionis 22*
  (`4p22c`, DEFERRED) — both priced in `hquare`/`hunde`.
- `prop_425`: cites 3p7, 3p6 and the deferred corollary `4p22c`.

**The comparative-ease claims (P4p16–P4p17).** The differentia is the
comparative ease of coercion, so the comparison is NOT dropped: two new
fields `faciliusCoercetur c d` and `faciliusRestinguitur c d` (rows
`ont4-faciliusCoercetur` / `ont4-faciliusRestinguitur`), anchored on
P4p16's *"facilius … coerceri vel restingui potest"* and P4p17's
*"multo adhuc facilius coerceri potest"*. Disclosed at the fields and the
rows: the comparatum `d` is an explicit argument; the Latin's *cupiditate
rerum quæ in præsentia suaves sunt* (P4p16) / *cupiditate rerum quæ
præsentes sunt* (P4p17) is an explicit ablative making the present desire
the coercing agent ('by'), which the register shifts into a 'than'
comparison with `d` as comparatum (following Elwes's "than the desire for
what is agreeable at the present moment" and the demonstration's *per
propositionem præcedentem*); *multo*, *adhuc* and any degree are
prose-only; no order axioms are committed. P4p16's *coerceri vel restingui* is the disjunction ∨ (L7);
P4p17's sentence has *coerceri* alone, so its conclusion is NOT the
disjunction.

**The ordering claim (P4p22).** *Nulla virtus potest prior hac … concipi*
is an ordering claim, so a new field `priusConcipiPotest x y` (row
`ont4-priusConcipiPotest`) carries the *prior* (L10 — not dropped). No
order axioms are committed. `nulla virtus` is read through D8's `Virtus`
(predicated of the man, row `4d8`); the theorem states, for a man `h`
with `Virtus h`, `∀ f, conatus f h → ¬ priusConcipiPotest h f` (disclosed
at the theorem and the row).

**The `appetere` homing (L4).** P4p19's *appetit* is `cupit m x` (P3
affect def. XXXIII) — the register's own D1 EXPLICATIO anchor *"inter
appetitum et cupiditatem nulla est differentia"* (3p9s; quoted in rows
`4d7` and `4p19`, while the `Cupiditas` row `ont3-cupit` cites affect
def. XXXIII, not this quote) licenses the fold, and P4p19's own
demonstration homes *appetitus* to the essence. **No `appetit` field is added.** `aversatur` is the existing
`Pars2World` field (row `ont-aversatur`).

**`fortior` (P4p18) and `virtus` (P4p20) use existing vocabulary.**
P4p18's *fortior* is `potentior` (row `ont4-potentior` folds *potentior
et fortior*); no `fortior` field (L8). P4p20's *virtute præditus est* is
D8's `Virtus` (row `4d8`); `impotens` is a separate field (row
`ont4-impotens`), NOT `¬ Virtus m`.

**NAME VS CONCLUSION (L11, flagged in the the docs and rows).**
- `prop_416` — the name takes the first verb of *coerceri vel restingui*;
  the conclusion is the disjunction; the sentence reads *cognitione boni
  et mali* (no *vera*) while the demonstration reads *vera boni et mali
  cognitione* — premises follow the sentence, flagged.
- `prop_418` — the name uses the Latin's *fortior*; the conclusion is
  `potentior`.
- `prop_420` — the Latin is a proportionality (*quo magis … eo magis*);
  no degree/ratio operator exists (GAP-46/47 family), so the conclusion
  is the two implications the demonstration's *eatenus* yields.
- `prop_422` — the name is the sentence's shorthand; the conclusion is
  its universal form over the conatus at the given virtuous man.
- `prop_423` — the name covers limb 1; the Latin's *absolute* is NOT
  encoded, and *tantum quatenus* is read as the contrast of the limbs.

**L9 — epistemic vs ontic.** `judicatBonum` / `judicatMalum` are
JUDGMENT predicates (not D1/D2's good/evil); `respicitFuturum` is a
property of the cognition, `versaturCirca i x` the cognition's concern
with a thing; `determinaturExEoQuodIntelligit` states the determination
as arising from understanding. None is flattened into an ontic claim.

**Disclosed clauses.** (i) *ex legibus suæ naturæ* and *necessario*
(P4p19), *potest* (P4p20/P4p21), *simul* (P4p21), *absolute* (P4p23) are
carried by the readings/bridges, not by modal or law-of-nature operators
(GAP-33 family); (ii) *cæteris paribus* (P4p18) prose-only; (iii) the
triple *agere, vivere, suum esse conservare* (P4p24) is folded into
`exDuctuRationisAgit` on the text's own *"hæc tria idem significant"*;
(iv) the *quatenus … eatenus* respect (P4p19, P4p23; GAP-18(b) family)
and *adæquate sequitur* (P4p23) are priced in the bridges; (v)
*neglegitSuumUtile* is a distinct field, not the negation of
`suumUtileQuaerit`; (vi) the *fundamentum* (P4p24) and the *causa*
("for the sake of", P4p25) are carried by their field names, no
teleology operator; (vii) the *potest* of P4p22's *potest … concipi* is
carried by `priusConcipiPotest`'s name.

**Witness.** `Ethica/Pars4/Models/Witness.lean` fires all ten new
propositions (`witness_416`–`witness_425`, rows `cm4_*`), no
`False.elim`. Graphs widened/added (listed in the witness header):
`aversatur` (`mindW`/`badW`) and `cupit` (`mindW` at `goodW`/`thingW`)
were `False` and are now narrow graphs (for P4p19); the twenty-one new
fields are narrow graphs, disclosed in the witness header; the P4p22
ordering graph and the P4p25 for-another's-sake graph are the pair
`(goodW, badW)`, disjoint from `Homo`'s `mindW` (so the reductio
bridges' hypotheses are not satisfiable on this world — disclosed);
P4p19 consumes `prop_48` twice, non-vacuously. Disclosed: (i)
`witness_423`'s understanding limb is only VACUOUSLY true on `P4w` —
`determinaturExIdeisInadaequatis` (`mindW`) and
`determinaturExEoQuodIntelligit`/`exVirtuteAgit` (`thingW`) are disjoint,
so the antecedent is false at `mindW` (and no element can satisfy both
graphs with the theorem's bridges: `hnon` would give `¬ exVirtuteAgit`
where `haff` gives `exVirtuteAgit`); (ii) `potentior`'s third disjunct
`(x = cupW ∨ x = thingW)` ignores its second argument, so `witness_418`'s
`potentior cupW thingW` fires through that disjunct alone (the bridge
never uses `hl`/`ht`); (iii) `Virtus mindW` (via D8 at `essW`) and
`impotens mindW` both hold — the model's man is at once virtuous and
impotent (L8: `impotens` is not `¬ Virtus`). No Pars I/II axiom stack is
instantiated; narrow graphs are not textual adequacy.

**Status**: ⏳ open (encoding disclosures; GAP-59). Registry rows
`4p16`–`4p25` (partial), `4p17n`, `4p18n`, `4p20n`, `4p22c` (deferred),
twenty-one `ont4-*` rows (proved — vocabulary), ten `cm4_*` model rows
(proved). Registry 725 → 770 rows (21 vocabulary rows + 10 proposition
rows + 4 deferred rows + 10 model rows).

## GAP-60 — P4p26–P4p35: the *natura convenire* vocabulary, the epistemic certain-good/evil field, the superlatives, and the disclosed clauses

**What is encoded.** Pars IV propositions XXVI–XXXV (rows `4p26`–`4p35`),
with **24 new unconstrained `Pars4World` vocabulary fields** (rows
`ont4-*`), deferred rows `4p31c`, `4p32n`, `4p34n`, `4p35c1`, `4p35c2`,
`4p35n`, and ten model rows `cm4_witness426`–`cm4_witness435`. Theorems:
`prop_426_exRationeNihilAliudQuamIntelligere`,
`prop_427_certoScimusNisiAdIntelligendum`,
`prop_428_summumBonumSummaVirtus`,
`prop_429_naturaDiversaNecJuvatNecCoercet`,
`prop_430_nullaResPerCommuneMala`,
`prop_431_naturaConvenitNecessarioBonum`,
`prop_432_passioneObnoxiiNonConveniunt`,
`prop_433_hominesNaturaDiscreparePossunt`,
`prop_434_hominesInvicemContrarii`,
`prop_435_exDuctuRationisConveniunt`.
Every proposition is labelled **PACKAGING (near-trivial, labelled as such
per TRANSPARENCY rule 8)** at its doc and its registry row.

**Consumed (real calls).** None: every demonstration step is priced in
the named §5 bridges on the consuming theorem and repeated at its row
(L5). Disclosed non-consumption: `prop_427` prices P4p26 rather than
calling `prop_426` (theorem shapes differ: P4p26 is the two-limb
identity, P4p27 the guarded disjunction over certain good/evil);
`prop_431` prices P4p30 (its `¬ malumPerCommune`/`MalumIV → contrarius`
conclusion does not yield `¬ MalumIV` for the agree-in-nature case);
`prop_434` prices P4p30's *invicem contrarii* step; `prop_435` prices
P4p33/P4p34 (mechanised as `prop_433`/`prop_434`, but their conclusions
are about `naturaDiscrepat`/`contrarius`, not `naturaConvenit`);
`prop_428`, `prop_429` price the cited P4p23/P4p26/P4p27 and
1p28/2p10c/2p6/P4p8/3p11s steps (P4p29 cites 4p8 and 3p11s, not P4p28).

**The *natura convenire* problem (L4, central).** 4p31–4p35's *natura
convenire* (agreement/consonance of natures) is **NOT** the A6
*idea convenit cum ideato* which `docs/relation-inventory.md` maps to
`objContinetur`/`ideaOf` (a truth/agreement substitution, and a
different relation). It is also **NOT** Pars I's `sameNature`
(substance-only attribute-sharing), NOT P3p16's `similis` (partial,
accidental resemblance), NOT `eiusdemClassis`, and NOT
`communeHabetCumNatura`. A distinct field is forced:
`naturaConvenit : Thing → Thing → Prop` (row `ont4-naturaConvenit`,
subject-first, unconstrained vocabulary), reconciled in its doc and row
with all five; no register statement ties any of them. The related
fields are distinct in the same way: `naturaDiversa` (P4p29's *prorsus
diversa*), `naturaDiscrepat` (P4p33, NOT defined as `¬ naturaConvenit`),
and `communeHabetCumNatura` (P4p29/30's *commune aliquid nobiscum
habere*). Disclosed: the *quatenus … eatenus* respect (GAP-18(b) family)
and *semper/necessario* (P4p35) are not operators. At P4p31 the guarded
implication is the reading; at P4p32 (as at P4p30) the respect is
dropped/reified away, not guarded — the conclusion is unconditional. The
necessity at P4p31/P4p35 is not carried: the bridges
(`hnonmalum`/`hnecessary`, `hconv`) have no modal content.

**The epistemic and superlative fields.** P4p27's *certo scimus bonum aut
malum esse* is `certoScimusBonumAutMalum x` — an EPISTEMIC predicate (L9),
the certainty wrapper in the name, distinct from D1 `Bonum`/`certoScimusUtile`,
D2 `MalumIV`/`certoScimusImpedireQuominusBonumCompotes` and `Vera`;
*revera* is separately retained in `reveraConducitAdIntelligendum`
(not dropped, L7), reconciled with `adIntelligendumConducit`;
`impeditIntelligere` carries the *potest* modality by name/reading. P4p28's
superlatives are retained: `summumMentisBonum`, `summaMentisVirtus` (not
weakened to a thin good/virtue, L7/L11); the fields are predications and
no uniqueness operator/definite description is encoded (disclosed); the
demonstration's *Deum intelligere seu cognoscere* is recorded, not a
field equation (`deumCognoscit` vs `intelligit`, L8).

**The remaining new fields (each L4-reconciled, anchor at the field and
row).** P4p26: `exRationeConatur`, `intelligit`, `adIntelligendumConducit`,
`judicatUtileSibi`, `rationeUtitur`. P4p29: `naturaDiversa`,
`juvatAgendiPotentiam`, `coercetAgendiPotentiam`, `communeHabetCumNatura`.
P4p30: `malumPerCommune` (the *per id quod* respect reified — the register
has no *per*-operator, disclosed), `contrarius` (distinct from `opponitur`,
D5 `ContrariiAffectus`, `aversatur`). P4p32: `passionibusObnoxius`
(person-level, distinct from P3 `Passio`); its theorem takes no `Homo`
premise — the subject class is unrestricted and `passionibusObnoxius` does
NOT carry the human subject (the witness inhabits it at `mind2W`, not a
`Homo`; L11 disclosed).
P4p33: `naturaDiscrepat`, `affectibusPassionumConflictatur` (person-level;
3p17n *animi fluctuatio* is deferred and NOT identified), `homoVarius`,
`homoInconstans` (man-level, distinct from P3 affect-level `inconstans`
— no silent type-shift, L8). P4p35 homes *ex ductu rationis vivunt* to
the existing `exDuctuRationisAgit` (P4p24's own *hæc tria idem
significant*, D35); no new field for *vivere*.

**L11 name-vs-conclusion flags (docs and rows).** 4p26 (name takes
clause 1; conclusion also carries the *nisi* clause), 4p27 (guarded
disjunction), 4p28 (predication-level biconditionals, not uniqueness of a
definite highest good), 4p29 (name covers limb 1; conclusion conjoins
both), 4p30 (name covers limb 1; conclusion adds *contraria*; limb 2 is
a direct bridge instantiation, disclosed under L2), 4p31 (predication at
pair; not *sameNature*), 4p32 (no `Homo` premise; subject class
unrestricted — predicate does not carry Homo), 4p33 (name covers limb 1; conclusion adds *varius et
inconstans*), 4p34 (`contrarius m n` under premises), 4p35 (predication
at pair; *semper/necessario* not modalities).

**Witness.** `Ethica/Pars4/Models/Witness.lean` gains a sixteenth element
`mind2W` (not a `Homo`; the P4p32 passion-subject, so P4p32's
disagreement sits at `mind2W` while P4p35's agreement sits at `mindW`),
widens `certoScimusUtile` from `goodW` to `goodW ∨ mindW` (for
`Bonum mindW` at P4p31/P4p35, disclosed coarse), and fires all ten
theorems (`witness_426`–`witness_435`, rows `cm4_*`) with their
hypothesised predicates inhabited and conclusions inhabited
non-vacuously (no `False → False` witness limb). Disclosed:
`malumPerCommune` is inhabited off-subject at `(badW, bodyW)` and empty
at `mindW` (the content of P4p30), so P4p30's limb 1 is vacuous at the
subject; `contrarius` and `naturaDiscrepat` are reflexive on
`{mindW, mind2W}²` and `naturaConvenit` is reflexive at `mindW`, so
`witness_432`–`witness_435` fire on the diagonal (`¬ naturaConvenit
mind2W mind2W`, `naturaDiscrepat mindW mindW`, `contrarius mindW mindW`,
`naturaConvenit mindW mindW`) — `mindW` agrees with, differs from and is
contrary to itself at once, and no off-diagonal pair of `Homo` elements
exists (only `mindW` is a `Homo`); `passionibusObnoxius` at `mind2W` is
not a `Homo` (P4p32's subject class is unrestricted); the graphs are
narrow and not textual adequacy; no Pars I/II axiom stack is
instantiated.

**Status**: ⏳ open (encoding disclosures; GAP-60). Registry rows
`4p26`–`4p35` (partial), `4p31c`/`4p32n`/`4p34n`/`4p35c1`/`4p35c2`/`4p35n`
(deferred), twenty-four `ont4-*` rows (proved — vocabulary), ten `cm4_*`
model rows (proved). Registry 770 → 820 rows (24 vocabulary rows + 10
proposition rows + 6 deferred rows + 10 model rows).

---

## GAP-61 — P4p36–P4p45: the highest-good/common-society vocabulary, *directe*, the affect species (`Hilaritas`/`Melancholia`/`Titillatio`/`Dolor`), *excessum*, and the disclosed clauses

**What is encoded.** Pars IV propositions XXXVI–XLV (rows `4p36`–`4p45`),
with **24 new unconstrained `Pars4World` vocabulary fields** (rows
`ont4-*`), deferred rows `4p36n`, `4p37n1`, `4p37n2`, `4p39n`, `4p44n`,
`4p45n1`, `4p45c1`, `4p45c2`, `4p45n2`, and ten model rows
`cm4_witness436`–`cm4_witness445`. Theorems:
`prop_436_summumBonumOmnibusCommune`,
`prop_437_bonumSibiAppetitumAliisCupit`,
`prop_438_quodCorpusDisponitHominiUtile`,
`prop_439_rationemMotusQuietisConservantBona`,
`prop_440_quaeAdCommunemSocietatemConducuntUtilia`,
`prop_441_laetitiaDirecteBonaTristitiaDirecteMala`,
`prop_442_hilaritasSemperBonaMelancholiaSemperMala`,
`prop_443_titillatioExcessumHabetDolorEatenusBonus`,
`prop_444_amorCupiditasExcessumHaberePossunt`,
`prop_445_odiumNunquamBonum`.
Every proposition is labelled **PACKAGING (near-trivial, labelled as such
per TRANSPARENCY rule 8)** at its doc and its registry row.

**Consumed (real calls).** None: every demonstration step is priced in
the named §5 bridges on the consuming theorem and repeated at its row
(L5). Disclosed non-consumption:
- `prop_436`: cites P4p24, P4p26, P4p28 and 2p47; their conclusions (the
  *ex ductu rationis* equation, the *nihil aliud quam intelligere*
  biconditional, the *summum bonum ↔ dei cognitio* pair, 2p47's idea of
  God) yield neither *commune* nor *gaudere* at the pair.
- `prop_437`: cites the DEFERRED corollary 4p35c1, P4p19, P4p24, P4p26,
  3ad1, 2p11, 2p47, 1p15; `prop_419`'s conclusion (judging good/bad ⇒
  desiring/avoiding) does not yield the desire for another's good.
- `prop_438`: cites 2p14, P4p26/P4p27; `prop_426`/`prop_427` yield neither
  `utileHomini` nor `noxiumHomini`.
- `prop_439`: `prop_438` concludes `utileHomini x ∧ noxiumHomini y`, not
  `Bonum`/`MalumIV`, and the register ties `utileHomini` to `Bonum` by
  nothing.
- `prop_440`: `prop_435` concludes `naturaConvenit m n`, not concordant
  living nor `ex ductu rationis vivere`.
- `prop_441`, `prop_442`: `prop_439`'s `Bonum`/`MalumIV` are at its own
  elements and no register statement ties `Hilaritas`/`Melancholia` to the
  ratio/aptitude fields; `prop_438`'s conclusion is `utileHomini`.
- `prop_443`: P4p6, P4p38, P4p41 (directness predicates, not `Bonum`),
  P4p5, P4p3 priced; the theorem's OWN first limb is the antecedent of the
  second (*per primam partem propositionis hujus*).
- `prop_444`: *per propositionem præcedentem* (P4p43) priced —
  `prop_443`'s first limb is about `Titillatio ti` (an affect element)
  while the love is the two-place `Amor m x`, and no register statement
  ties `excessumHabetAmor m x` to `excessumHabet`.
- `prop_445`: 3p39 priced; *per propositionem 37 hujus* priced —
  `prop_437` concludes the desire for another's good, not what one
  endeavours against a man.

**The 'common to all' question (L4).** P4p36's *omnibus commune est* is
read through the EXISTING `communeHabetCumNatura b m` (P4p29/P4p30) — no
new commonness field is added; the dative construction is a shift from the
register's *commune habere cum natura* (the good first, the man second)
and is disclosed at the theorem and the field — a SENSE SHIFT, not only
argument order: *omnibus commune est* is shared possession ('common to
all'), while `communeHabetCumNatura b m` reads 'b has something in common
with m's nature' (second slot a nature; the Latin's *omnibus* the community
of men). `naturaConvenit` (P4p31–35)
is NOT used: the proposition's word is *commune*, not *convenire*. The
subject phrase *summum bonum eorum qui virtutem sectantur* is a new field
`summumBonumVirtutemSectantium`, distinct from P4p28's `summumMentisBonum`
(no register statement ties them; the *per propositionem 28* step is
priced in the bridge); `sectaturVirtutem` (P4p37) is a separate field, not
tied to it; the demonstration's own equation of *virtutem sectari* with
*ex rationis dictamine vivere* (P4p24's *hoc est*) is priced in the
bridge, not a def.

**The *directe* question (L7, P4p41).** *directe* IS encoded: in the two
new field names `directeBona` / `directeMala` (Elwes: "in itself"). The
register has no directness operator and no definition of "considered in
itself alone" — the qualification travels in the field names only; the
fields are NOT identified with `Bonum`/`MalumIV` (L8). Recorded: the
sentence's *directe* qualifies *mala* only, while the demonstration
attaches it to *bona* (*lætitia directe bona est*); the theorem follows
the demonstration for the positive limb.

**The affect species (L4, P4p42–P4p43).** *hilaritas*, *melancholia*,
*titillatio*, *dolor* had no fields (the 3p11s definitions are not
mechanised). New fields `Hilaritas`, `Melancholia`, `Titillatio`, `Dolor`;
the text's genus claims (*hilaritas* and *titillatio* are *lætitia*,
*melancholia* and *dolor* *tristitia*; anchor: affect definitions III's
EXPLICATIO, row 3ad3 — *"definitiones hilaritatis, titillationis,
melancholiæ et doloris omitto quia … non nisi lætitiæ aut tristitiæ sunt
species"*) are NOT committed as defs or field
equations — they are priced in the bridges (L8), and no register statement
ties the species to `Laetitia`/`Tristitia` or to each other. `Hilaritas` /
`Melancholia` are kept apart from `Titillatio` / `Dolor` (P4p42 vs P4p43).

**The degree claims (GAP-47 family).** The register has NO degree, limit
or measure operator at this layer, and these are disclosed at the fields,
the theorems and the rows:
- *excessum habere* (P4p42 *nequit*, P4p43/P4p44 *potest*/*possunt*):
  `excessumHabet` is a BARE unary predicate over affect elements, and
  `excessumHabetAmor m x` a bare TWO-PLACE predicate (Pars III's `Amor
  m x` is a relation, so a unary element predicate would be a silent
  type-shift, L8); the two are not tied. *nequit*/*potest*/*possunt* are
  modal words carried by the bridges and the field names (GAP-33 family).
- *eo magis quo majorem Dei habuerit cognitionem* (P4p37's second limb)
  is a PROPORTIONALITY over a degree of God-cognition and is NOT CARRIED:
  the theorem states the first limb only, and the proportionality is
  recorded (the P4p20 precedent). *No `maioremDeiCognitionem` ordering is
  invented.*
- *eo utilius quo corpus ab eo aptius redditur* (P4p38) is likewise NOT
  CARRIED; *minus aptum* is carried by the field name `corpusMinusAptumReddit`,
  *æque* (P4p36) by `aequeGaudetDeSummoBono`'s name, and the *infinitos
  virium … gradus et modos* of P4p43's demonstration is priced in its
  bridge.
- *semper* (P4p42) and *nunquam* (P4p45) are NOT temporal operators (the
  unconditional predication and the plain negation are the readings);
  *eatenus … quatenus* (P4p43) is the implication `MalumIV ti → Bonum d`
  — the register has no extent operator, so the correlation is not a
  measure.

**The remaining new fields (each L4-reconciled, anchor at the field and
row).** P4p36: `summumBonumVirtutemSectantium`, `aequeGaudetDeSummoBono`
(reconciled with `Laetitia` and the Pars III reaction fields
`gaudetExAlteriusBono`/`gaudetExAlteriusMalo`/`gaudetExAlteriusFelicitate`).
P4p37: `sectaturVirtutem`, `cupitBonumAlteri m b n` (three-place, the
beneficiary `n`; NOT `cupit m b`; *appetere* homed to `cupit`, 3p9s /
P4p19 precedent; the *reliquis hominibus* restriction is in the *alteri*
argument with no `n ≠ m` premise, disclosed). P4p38:
`disponitCorpusHumanumPluribusModisAffici`,
`aptumRedditCorpusAdCorporaExternaPluribusModisAfficienda` (the *vel*
pair, kept apart), `corpusMinusAptumReddit` (NOT their negation),
`utileHomini`, `noxiumHomini` (NOT `MalumIV`; *noxium* is the Latin's own
word). P4p39: `conservatMotusQuietisRationem`,
`aliamMotusQuietisRationemInducit` (NOT its negation). P4p40:
`conducitAdCommunemSocietatem`, `efficitUtHominesConcorditerVivant` (the
*sive* pair), `inducitDiscordiamInCivitatem` (NOT a negation); *utilia
sunt* reuses P4p38's `utileHomini`, *mala* is D2 `MalumIV`. P4p44:
`excessumHabetAmor`. P4p45: `bonumEstOdium m x` (NOT `Bonum`),
`conaturDestruere m x` (P3p6's `conatus f m` has no object slot).
**The *vel* / *sive* / *seu* connectives** are read as the Latin's own
disjunctions/pairings where the text names two descriptions (P4p38 *vel*,
P4p40 *sive*, P4p43 *seu lætitia* recorded); the *et contra* / *et ea
contra* / *illa contra* of P4p38–P4p42 are the second limbs, not negations
of the first (L7).

**L11 name-vs-conclusion flags (docs and rows).** 4p36 (name covers the
*omnibus commune* limb; conclusion conjoins both), 4p37 (name covers limb
1; the *eo magis quo* limb not carried), 4p38 (name covers the useful
limb; conclusion conjoins both), 4p39 (same), 4p40 (same), 4p41 (name
states both limbs; conclusion also carries ¬ directeMala l), 4p42 (name
states the cheerfulness limb; conclusion conjoins both), 4p43 (name
states both limbs; second limb is the conditional), 4p44 (name states both
limbs; predication), 4p45 (name states the sentence's claim; conclusion
is the negation at the pair).

**Witness.** `Ethica/Pars4/Models/Witness.lean` gains the 24 narrow field
graphs (listed in its header), widens `Amor` from `False` to
`(mindW, thingW)` and `Odium` from `False` to `(mindW, badW)`, MOVES
`transitioAdMinoremPerfectionem` off `affW1` to `affW2` (so P4p41's joy
`affW1` and sadness `affW2` are distinct elements: with both at `affW1`
the theorem's `¬ directeMala` and `directeMala` limbs would contradict)
and widens `oriturEx`'s source slot to `affW1 ∨ affW2` for that move;
`witness_418` supplies its sadness at `affW2` and the P4p14/P4p15
`Affectus` bridges take the extra branch. All ten theorems
(`witness_436`–`witness_445`, rows `cm4_*`) fire with premises and
conclusions inhabited (no `False → False` witness limb). Disclosed:
P4p37's *reliquis hominibus* limb fires on the DIAGONAL `n = mindW` (only
`mindW` is a `Homo`; widening `Homo` is not done); P4p45's negation is
non-vacuous because `bonumEstOdium` is inhabited at `(mindW, goodW)` while
the theorem fires at `(mindW, badW)`; the graphs are narrow and not
textual adequacy; no Pars I/II axiom stack is instantiated.

**Status**: ⏳ open (encoding disclosures; GAP-61). Registry rows
`4p36`–`4p45` (partial), `4p36n`/`4p37n1`/`4p37n2`/`4p39n`/`4p44n`/`4p45n1`/
`4p45c1`/`4p45c2`/`4p45n2` (deferred), twenty-four `ont4-*` rows (proved —
vocabulary), ten `cm4_*` model rows (proved). Registry 820 → 873 rows (24
vocabulary rows + 10 proposition rows + 9 deferred rows + 10 model rows).

## GAP-62 — P4p46–P4p55: the love-returning, *favor*, *per se*, humility/repentance vocabulary, and the disclosed clauses

**What is encoded.** Pars IV propositions XLVI–LV (rows `4p46`–`4p55`),
with **13 new unconstrained `Pars4World` vocabulary fields** (rows
`ont4-*`), deferred rows `4p46n`, `4p47n`, `4p50c`, `4p50n`, `4p51n`,
`4p52n`, `4p54n`, and ten model rows `cm4_witness446`–`cm4_witness455`.
Theorems: `prop_446_odiumAmoreCompensat`, `prop_447_spesMetusNonPerSeBoni`,
`prop_448_existimatioDespectusMali`, `prop_449_existimatioSuperbiamFacit`,
`prop_450_commiseratioPerSeMalaInutilis`, `prop_451_favorRationiNonRepugnat`,
`prop_452_acquiescentiaExRationeSumma`,
`prop_453_humilitasNonVirtusNecExRatione`,
`prop_454_poenitentiaNonVirtusImpotens`,
`prop_455_maximaSuperbiaMaximaIgnorantia`.
Every proposition is labelled **PACKAGING (near-trivial, labelled as such
per TRANSPARENCY rule 8)** at its doc and its registry row.

**Consumed (real calls).** None: every demonstration step is priced in
the named §5 bridges on the consuming theorem and repeated at its row
(L5). Disclosed non-consumption:
- `prop_446`: cites the DEFERRED corollary 4p45c1 (all affects of hatred
  are bad), P4p19, P4p37, 3p43 and 3p44. `prop_419`'s conclusion (judging
  good/bad ⇒ desiring/avoiding) does not yield the refusal to be
  conflicted by hatred; `prop_437`'s (the desire for another's good) does
  not yield the compensation; 3p43's conclusion (`Odium m o ∧ Amor m o`)
  and 3p44's (`∃ j, Laetitia j`) do not state the transition *odium in
  amorem*; no register statement ties any of them to
  `compensatOdiumAmore`.
- `prop_447`: cites P4p41 and P4p43; `prop_441`'s conclusion is the pair
  of *directe* predicates and `prop_443`'s the *excessum* / `MalumIV`
  pair — neither yields `perSeBonus`.
- `prop_448`: cites affect definitions XXI/XXII and P4p26/P4p27;
  `prop_426`'s conclusion is the *ex ratione* biconditional and
  `prop_427`'s the guarded `reveraConducitAdIntelligendum ∨
  impeditIntelligere` disjunction; neither yields
  `malumEstExistimatio`/`malumEstDespectus`.
- `prop_450`: cites P4p41, 3p27c3, P4p37 and P4p27; `prop_441`
  (*directe* pair), `prop_437` (desire for another's good) and `prop_427`
  (guarded *intelligere* disjunction) yield neither `perSeMala` nor
  `inutilis`.
- `prop_451`: cites 3ad19, 3p59, 3p3 and (ALITER) P4p37, 3p11s;
  `prop_437`'s conclusion is the desire for another's good, not the
  arising of approval from reason — not called.
- `prop_452`: cites 3ad25, 3p3, 2p40, 2p43, 3d2 — none a proposition of
  this Part.
- `prop_453`: cites 3ad26, 3p7, 3p55 and P4p26; `prop_426`'s conclusion
  is the *ex ratione* biconditional over `intelligit`, not the non-arising
  of this affect — not called.
- `prop_454`: the first part is said to be proved "like the foregoing
  proposition", but `prop_453`'s subject is `Humilitas a` while this one's
  is `Poenitentia p`, and the register ties the two defs by nothing —
  nothing called.
- `prop_455`: cites only affect definitions XXVIII/XXIX.

**The *per se* / *directe* question (L4/L7, P4p41 vs P4p47/P4p50).**
*two different Latin qualifications* are kept apart: P4p41's *directe*
(`directeBona`/`directeMala`) and P4p47/P4p50's *per se* (new
`perSeBonus`/`perSeMala`, a separate pair, NOT each other's negation, L8).
The register has no directness or "considered in itself" operator — both
travel in the field names only, and no register statement ties the two
pairs (which is why P4p47's *per propositionem 41 hujus* step is priced in
its bridge rather than derived).

**The affect-badness and approval-predication fields (L4/L8).** P4p48's
*Affectus existimationis et despectus semper mali sunt* is encoded as TWO
two-place predicates (`malumEstExistimatio m x`, `malumEstDespectus m x`)
matching the person-relations `Existimatio` (3ad21) and `Despectus`
(3ad22) — a unary element predicate would be a silent type-shift; neither
is `MalumIV` (D2), and the two are kept distinct (the P4p45 `bonumEstOdium`
precedent). P4p51 is encoded as three two-place predicates over `Favor`
(3ad19): `favorRationiRepugnat` (negated in the theorem),
`favorCumRationeConvenit`, `favorExRationeOritur`; neither the first nor
the second is the other's negation, and none is tied to `naturaConvenit`.
The word `ratio` has no element in the register, so the respect travels in
the names (disclosed at the fields); `favorExRationeOritur` (two-place, on
the relation) is NOT tied to the unary `exRationeOritur` (P4p52–54, on
affect elements).

**The affect-virtue and uselessness fields (L4/L8).** P4p53/P4p54's
*virtus non est* is predicated of AN AFFECT; D8's `Virtus h` is the man's
essence/power, so a new unary `virtusEst a` is added and deliberately NOT
tied to `Virtus` (a silent type-shift avoided, disclosed). `inutilis a`
(P4p50) is a field of its own, NOT `¬ utileHomini` (P4p38) and NOT
`noxiumHomini`.

**The superlatives and degree claims (GAP-47/GAP-33 families).** No
degree, limit, count or measure operator exists at this layer.
- P4p52's *ea sola* ("that one alone") is NOT encoded: no
  uniqueness/exclusivity operator; `summaAcquiescentia` keeps the
  superlative in the name and the theorem asserts the predication, not
  uniqueness. *quæ potest dari* and *potest* are the bridges' licence.
- P4p55's *maxima superbia* and *maxima sui ignorantia*: the superlative
  is kept in `maximaSuiIgnorantia`'s name; the grading of pride/abjection
  is prose-only; the *est* is read in the direction the demonstration
  (*patet ex definitionibus 28 et 29*) gives, and the converse is NOT
  asserted.
- P4p49's *facile* ("apt to") and P4p46's *quantum potest* are mode/ease
  words carried by the bridges and the names (no modality operator);
  P4p49's *facile* is NOT tied to P4p16/P4p17's `facilius*` fields.
- P4p54's *bis miser* is paired by the text's own *seu* with *impotens*;
  the register keeps P4p20's EXISTING `impotens` and treats *bis miser* as
  prose ("twice" is a count with no encoder; the P4p43 *seu lætitia*
  precedent).

**The remaining new fields (each L4-reconciled, anchor at the field and
row).** P4p46: `compensatOdiumAmore m x` (two-place; *iram, contemptum
etc.* prose-only; *hoc est generositate* — the sentence's 3p59s
cross-reference — priced in the bridge, no `generositas` field).
P4p47/P4p50: `perSeBonus`, `perSeMala`. P4p48: `malumEstExistimatio`,
`malumEstDespectus`. P4p50: `inutilis`. P4p51: `favorRationiRepugnat`,
`favorCumRationeConvenit`, `favorExRationeOritur`. P4p52–54:
`exRationeOritur` (unary), `summaAcquiescentia`, `virtusEst`. P4p55:
`maximaSuiIgnorantia`.

**The *vel* / *sive* / *seu* connectives (L7).** P4p51's *non … sed … et*
is the three conjoined limbs; P4p53's *sive* is the two conjoined
negations; P4p55's *vel* is the disjunction `Superbia m ∨ Abjectio m` as
the subject (the demo's *patet ex definitionibus 28 et 29*); P4p54's
*seu* pairs *bis miser* with `impotens` (recorded, one field).
**Restrictions dropped from the conclusion (disclosed):** P4p47's *sed
tantum quatenus lætitiæ excessum coercere possunt*, P4p53's *sed passio
est*, P4p50's *bonum quod ex ea sequitur* concession, and P4p46's *etc.*
are all priced in the bridges and are NOT conjuncts.

**L11 name-vs-conclusion flags (docs and rows).** 4p46 (name states the
compensation; conclusion is that predication at `(m, x)`), 4p47 (name
states the two negations; conclusion is those at `(s, t)`), 4p48 (name
states both limbs; conclusion conjoins them at `(m, x)`), 4p49 (name states
the effect; conclusion is `Superbia x`), 4p50 (name states both limbs;
conclusion is the two predications at `a`), 4p51 (name states limb 1;
conclusion conjoins all three), 4p52 (name states both limbs; conclusion
conjoins them at `a`), 4p53 (name states both limbs; conclusion conjoins
the two negations), 4p54 (name covers the repentance limbs — *bis* not
encoded; conclusion conjoins the two negations with `impotens m`), 4p55
(name states both subjects and the ignorance; conclusion is the implication
from the disjunction).

**Witness.** `Ethica/Pars4/Models/Witness.lean` gains the thirteen narrow
field graphs (listed in its header) and **widens nineteen existing graphs — fifteen from `False`, four from an
already-inhabited narrow graph (`Amor`, `Odium`, `excessumHabetAmor`,
`conaturDestruere`)** — for the defs this block consumes: `Amor`
(three pairs), `Odium` (`(mindW, badW)` and `(mind2W, mindW)`),
`plusJustoSentit`, `minusJustoSentit`, `benefecit`, `afficiturMente`,
`inconstans`, `dubitatDeEventu`, `affectusExImagine`, `imagoRei`,
`junctaImaginiTemporis`, `imaginatur`, `similis`, `evenit`,
`contemplaturSeSuamquePotentiam`, `contemplaturSuamImpotentiam`,
`creditFecisseLiberoDecreto`, `excessumHabetAmor`, `conaturDestruere`; the
bridge lambdas of `witness_444`/`witness_445` were adjusted for the widened
graphs. All ten theorems (`witness_446`–`witness_455`, rows `cm4_*`) fire
with premises and conclusions inhabited (no `False → False` witness limb).
Disclosed diagonal/reflexive items: only one `Homo` exists (`mindW`), so
P4p49's partiality is REFLEXIVE (`Existimatio mindW mindW`), P4p46's hater
is `mind2W` (NOT a `Homo`), P4p51's benefactor is `thingW` (NOT a `Homo`),
`affW1` doubles as joy/hope/self-approval and `affW2` as
sadness/fear/pity/humility/repentance, and `Abjectio` is EMPTY on this
world (P4p55 fires through its `Superbia` disjunct only). `virtusEst` is
inhabited at `cupW` and `favorRationiRepugnat` at `(mind2W, thingW)`, so
the negated conclusions are not vacuous; the graphs are narrow and not
textual adequacy; no Pars I/II axiom stack is instantiated.

**Status**: ⏳ open (encoding disclosures; GAP-62). Registry rows
`4p46`–`4p55` (partial), `4p46n`/`4p47n`/`4p50c`/`4p50n`/`4p51n`/`4p52n`/
`4p54n` (deferred), thirteen `ont4-*` rows (proved — vocabulary), ten
`cm4_*` model rows (proved). Registry 873 → 913 rows (13 vocabulary rows +
10 proposition rows + 7 deferred rows + 10 model rows).

---

## GAP-63 — P4p56–P4p65: the pride/glory/fear/evil-knowledge vocabulary, the comparisons, and the disclosed clauses

**What is encoded.** Pars IV propositions LVI–LXV (rows `4p56`–`4p65`),
with **18 new unconstrained `Pars4World` vocabulary fields** (rows
`ont4-*`), deferred rows `4p56c`, `4p56n`, `4p57n`, `4p58n`, `4p59n`,
`4p60n`, `4p62n`, `4p63n1`, `4p63c`, `4p63n2`, `4p64c`, `4p65c`, and ten
model rows `cm4_witness456`–`cm4_witness465`.
Theorems `prop_456_maximaSuperbiaMaximaImpotentia`,
`prop_457_superbusParasitosAmatGenerososOdit`,
`prop_458_gloriaRationiNonRepugnat`,
`prop_459_actusExPassioneRationeDeterminabiles`,
`prop_460_cupiditasParticularisUtilitatisTotiusImmemor`,
`prop_461_cupiditasExRationeExcessumNequit`,
`prop_462_aequeAfficiturDeReFuturaPraeteritaPraesenti`,
`prop_463_metuDuctusRationeNonDucitur`,
`prop_464_cognitioMaliInadaequata`,
`prop_465_deDuobusBonisMajusMinusMalum`.
Every proposition is labelled **PACKAGING (near-trivial, labelled as such
per TRANSPARENCY rule 8)** at its doc and its registry row.

**Consumed (real calls).** P4p56 **CONSUMES
`prop_455_maximaSuperbiaMaximaIgnorantia`**: its demonstration's *per
propositionem præcedentem* names it, the consumer re-supplies P4p55's
bridge `hpatet` (D28/D29), and the returned `maximaSuiIgnorantia m` feeds
the bridge `hindicat`. No other CONSUMED claim. Disclosed
non-consumption:
- `prop_456`: cites P4p22c (DEFERRED row `4p22c`), P4p24 (`prop_424` is
  the *ex virtute*/*ex ductu rationis* equivalence, not the indication),
  2p43 and D8 — priced in `hindicat`.
- `prop_458`: cites 3ad30 and 4p37s1 (definition of *honestum*, DEFERRED
  row `4p37n1`); `prop_451`'s subject is `Favor m x`, not `Gloria g`.
- `prop_459`: cites P4p3, P4p41, P4p43, P4p19 and DEFERRED 4p45c1;
  `prop_441` is the *directe* pair, `prop_443` the *excessum* pair,
  `prop_419` judging-good/bad ⇒ desiring/avoiding — none yields the
  two-place determination result.
- `prop_460`: cites P4p6, 3p6, 3p7, 3p12; `prop_46` is about an affect's
  victory over the man, not a body part's prevailing.
- `prop_461`: cites 3ad1, 3p3, 3d2.
- `prop_462`: cites 2p44c2, 2p43+scholium, 2p41, 2d4.
- `prop_463`: cites 3p3, 3p59, 3ad13.
- `prop_464`: cites P4p8 and Pars III/II items; `prop_48` states the
  biconditional over `cognitioBoniEtMali`, not `cognitioMali`.
- `prop_465`: cites only the Preface and the DEFERRED corollary `4p63c`.

**The new vocabulary (18 fields, each L4-reconciled, anchor at the field
and row).** P4p56 `maximamAnimiImpotentiamIndicat` (unary; distinct from
`impotens m` and `maximaSuiIgnorantia`). P4p57
`parasitorumSeuAdulatorumPraesentiamAmat` and `generosorumPraesentiamOdit`
(two unary; distinct from `Amor`/`Odium` over individuals; the *seu* read
as explanatory synonymy, *autem* as the contrastive conjunction).
P4p58 `gloriaRationiRepugnat` (unary over affect elements; distinct from
P4p51's two-place `favorRationiRepugnat m x`; second limb reuses
`exRationeOritur`). P4p59 `exAffectuPassionisDeterminatur` and
`rationeDeterminariPotest` (two two-place; *actiones* wide, not `Actio`).
P4p60 `adUnamVelAliquotNecOmnesPartesRefertur` (the *non autem ad omnes*
clause folded in) and `rationemUtilitatisTotiusHominisHabet` (the *ratio*
here is "regard/account", NOT the rational faculty — disclosed, not tied
to the reason-fields). P4p61 `cupiditasExRatione` (the compound subject;
reconciled with `Cupiditas` + `exRationeOritur` but NOT their conjunction;
`excessumHabet` is reused). P4p62 `exRationisDictamineConcipit` and
`aequeAfficiturDeReFuturaPraeteritaPraesenti` (two two-place; temporal
alternatives folded into the name). P4p63 `metuDucitur` and
`bonumTimoreMaliAgit` (two unary; *metus* vs *timor* disclosed; *bonum*
not D1 `Bonum`; conclusion negates existing `exDuctuRationisAgit`).
P4p64 `cognitioMali` and `inadaequataCognitio` (two unary; distinct from
`cognitioBoniEtMali`, `IdeaAdequata`, `determinaturExIdeisInadaequatis`).
P4p65 `majusBonum`, `minusMalum` (two-place comparisons, no order axioms),
`exRationisDuctuSequitur` (two-place; *appetere seu sequi* disclosed, NOT
identified with `cupit`).

**The connectives and disclosed clauses (L7).** P4p56's *vel* is ∨ (the
disjunctive subject, as at P4p55); P4p57's *seu* is explanatory synonymy
(one class under two names, neither ∨ nor ∧) and *autem* is ∧; P4p58's
*non … sed … potest* is two conjoined limbs; P4p59's *ex affectu qui
passio est* is folded into a field name; P4p60's *vel* (`lætitia vel
tristitia`) is ∨ and *non autem ad omnes* is folded into the field name;
P4p62's *sive … sive* is the equal-affection claim across the three
alternative cases (not three conjuncts, not a disjunction to distribute);
P4p63's *et* is the conjunction of the two conditions and *metu* is kept
apart from *timore*; P4p65's *appetemus seu sequemur* is disclosed, not
used to identify `cupit` with `exRationisDuctuSequitur`.

**Superlatives, degrees and modal words (GAP-47/GAP-33 families).** No
degree, limit, count or measure operator exists at this layer. P4p56's
*maximam animi impotentiam* keeps *maxima* in the name only; P4p62's
*æque* ("equally") has no measure; P4p65 has no degrees; *potest*
(P4p58, P4p59) and *nequit* (P4p61) are bridge capability/modality
licences, not modal operators. No temporal layer exists (P4p62's
*futuræ/præteritæ/præsentis* folded into the name).

**L11 name-vs-conclusion flags (docs and rows).** 4p56 (name states
subject/predicate pair; conclusion is the indication from the disjunction),
4p57 (name states both limbs; conclusion conjoins them), 4p58 (name
states the first limb; conclusion conjoins both), 4p59 (name states the
action-determination; conclusion is `rationeDeterminariPotest m a`),
4p60 (name states the particular-part condition and utility-regard;
conclusion is the negation), 4p61 (name states desire-from-reason and
non-excess; conclusion is the negation), 4p62 (name states equal affection
across time; conclusion is that field at `(m, x)`), 4p63 (name states the
fear-led doing of good; conclusion is the negation of reason-guidance),
4p64 (name states the knowledge and the inadequacy; conclusion is
`inadaequataCognitio c`), 4p65 (name states the two comparatives;
conclusion conjoins the two pursuit predications).

**Witness.** `Ethica/Pars4/Models/Witness.lean` gains **18 new narrow
field graphs** and **1 existing graph widened from `False`**
(`imaginaturLaudari` to `(mindW, thingW)`, for P4p58's `Gloria affW1`);
**0 widened from an already-inhabited graph**; no graph narrowed. All ten
theorems (`witness_456`–`witness_465`, rows `cm4_*`) fire with premises
and conclusions inhabited (no `False → False` witness limb): P4p56 at
`mindW` (calls `prop_455`), P4p57 at `mindW`, P4p58 at `affW1`, P4p59 at
`(mindW, thingW)`, P4p60 at `cupW`/`affW1`, P4p61 at `affW1` (separate
`cupiditasExRatione` so P4p44's excess graph is untouched), P4p62 at
`(mindW, thingW)`, P4p63 at `mind2W` (not a `Homo`), P4p64 at `affW2`,
P4p65 at `mindW`/`goodW`/`badW`. Disclosed diagonals: `witness_465` puts
the two evils on the diagonal `e1 = e2 = badW` (the only `MalumIV`
element; `minusMalum` inhabited only there), while the two goods are
off-diagonal (`goodW`, `mindW`); `majusBonum` has no order axioms; there
is still one `Homo` and one `MalumIV`. Non-vacuous negations:
`gloriaRationiRepugnat` at `goodW`, `rationemUtilitatisTotiusHominisHabet`
at `goodW`, `excessumHabet` at `badW`/`cupW`/`thingW`,
`exDuctuRationisAgit` at `mindW`. The graphs are narrow and not textual
adequacy; no Pars I/II axiom stack is instantiated.

**Status**: ⏳ open (encoding disclosures; GAP-63). Registry rows
`4p56`–`4p65` (partial), `4p56c`/`4p56n`/`4p57n`/`4p58n`/`4p59n`/`4p60n`/
`4p62n`/`4p63n1`/`4p63c`/`4p63n2`/`4p64c`/`4p65c` (deferred),
eighteen `ont4-*` rows (proved — vocabulary), ten `cm4_*` model rows
(proved). Registry 913 → 963 rows (18 vocabulary rows + 10 proposition
rows + 12 deferred rows + 10 model rows).

---

## GAP-64 — P4p66–P4p73: the free-man vocabulary, the future/present comparisons, and the Part IV appendix

**What is encoded.** Pars IV propositions LXVI–LXXIII (rows `4p66`–`4p73`),
with **13 new unconstrained `Pars4World` vocabulary fields** (rows
`ont4-*`), deferred rows `4p66c`, `4p66n`, `4p68n`, `4p69c`, `4p69n`,
`4p70n`, `4p71n`, `4p72n`, `4p73n`, and `4app` (the Part IV Appendix,
Capita I–XXXII, ending *Finis quartæ partis*), and eight model rows
`cm4_witness466`–`cm4_witness473`.
Theorems `prop_466_futurumBonumMajusPraesensMalumMinus`,
`prop_467_homoLiberDeMorteMinusCogitat`,
`prop_468_siLiberNascereturNullumBoniMaliConceptum`,
`prop_469_hominisLiberiVirtusAequeMagna`,
`prop_470_homoLiberInterIgnarosBeneficiaDeclinat`,
`prop_471_soliHominesLiberiGratissimiInvicem`,
`prop_472_homoLiberNunquamDoloMaloSedCumFideAgit`,
`prop_473_ratioDuctusInCivitateMagisLiber`.
Every proposition is labelled **PACKAGING (near-trivial, labelled as such
per TRANSPARENCY rule 8)** at its doc and its registry row.

**The free man (*homo liber*).** No separate `liber` predicate is
introduced: the text's own demonstrations define *liber* as the
reason-led man (4p67 *Homo liber hoc est qui ex solo rationis dictamine
vivit*; 4p68 *Illum liberum esse dixi qui sola ducitur ratione*), so the
free man is represented by `Homo m` + `exDuctuRationisAgit m` (the
P4p24 field), disclosed at the fields, theorems and witness header (L4/L8).
Two places where the text's *liber* vocabulary is itself asserted use new
fields: `liberNascitur m` (4p68's counterfactual birth hypothesis, birth
not being in the homing; *si ... nascerentur* is the theorem implication,
not a modal operator) and `magisLiberInCivitateQuamInSolitudine m`
(4p73's comparative freedom, deliberately not identified with
`exDuctuRationisAgit`). *Soli* in 4p71 is read as the subject restriction
(no exclusivity claim over non-free men encoded), disclosed.

**Consumed (real calls).** None. Every demonstration's cited proposition
is priced in its named §5 bridge, and the non-consumption is disclosed
at each row and theorem:
- `prop_466`: cites P4p62 (`prop_462` is about a mind conceiving a thing,
  not a future/present comparison of goods/evils) and P4p65 (`prop_465`'s
  `majusBonum`/`minusMalum` are timeless) — priced.
- `prop_467`: cites P4p63 (`prop_463` concludes `¬ exDuctuRationisAgit m`
  from `metuDucitur` + `bonumTimoreMaliAgit`, not contrapositively
  obtainable here without an extra premise), DEFERRED 4p63c, P4p24 and
  D1 — priced.
- `prop_468`: cites DEFERRED 4p64c and the *bonum et malum correlata*
  step — priced.
- `prop_469`: cites P4p7 (`prop_47`'s `coerceturPer` is over affect
  elements, not the free man's virtue), P4p5, P4p3, 3p59s and affect defs
  40/41 (`Audacia`/`Pusillanimitas`) — priced.
- `prop_470`: cites 3p39s, 3p42 and P4p37 (`prop_437` concludes
  `cupitBonumAlteri`, not avoidance of favours) — priced.
- `prop_471`: cites P4p35 (`prop_435` states `naturaConvenit`), DEFERRED
  4p35c1, P4p37 and 3ad34 (`Gratia`) — priced.
- `prop_472`: cites P4p24 (`prop_424` is the *ex virtute*/*ex ductu
  rationis* equivalence, not the deceit-virtue reductio), DEFERRED 4p31c
  and the *per se notum* absurdity — priced.
- `prop_473`: cites P4p63 (`prop_463` concludes the negation of
  `exDuctuRationisAgit`, while this subject has it), DEFERRED 4p66n,
  P4p37 and DEFERRED 4p37n2 — priced.

**The new vocabulary (13 fields, each L4-reconciled, anchor at the field
and row).** P4p66 `bonumFuturumMajusQuamPraesens` and
`malumPraesensMinusQuamFuturum` (two-place temporal comparisons, distinct
from P4p65's timeless `majusBonum`/`minusMalum`; no order axioms, no
degree measure, temporal layer absent — GAP-25/GAP-47). P4p67
`deNullaReMinusQuamDeMorteCogitat` and
`sapientiaNonMortisSedVitaeMeditatioEst` (death/life meditation; no `Mors`
element; *timor mortis* family `Metus`/`Timor`/`metuDucitur` kept distinct;
the *non mortis sed vitæ* contrast preserved). P4p68 `liberNascitur` and
`nullumBoniEtMaliConceptumFormat` (epistemic, distinct from P4p8
`cognitioBoniEtMali` and P4p64 `cognitioMali`/`inadaequataCognitio`).
P4p69 `aequeMagnaVirtusInDeclinandisSuperandisPericulis` (not D8 `Virtus`;
no `fortitudo`/`animositas`/`victoria sui` field — 3p59s priced). P4p70
`vivitInterIgnaros` and `beneficiaIgnarorumDeclinareStudet` (*quantum
potest* a capability licence, not a field). P4p71 `gratissimusErgaInvicem`
(two-place; not 3ad34 `Gratia`). P4p72 `doloMaloAgit` and `cumFideAgit`
(distinct; neither the other's negation; *nunquam* = negation, *semper* =
assertion, not temporal operators). P4p73
`magisLiberInCivitateQuamInSolitudine` (comparative freedom; the two *ubi*
descriptions folded).

**Witness.** `Ethica/Pars4/Models/Witness.lean` gains **13 new narrow
field graphs**, **0 existing graphs widened from `False`**, **0 widened
from an inhabited graph**, no narrowing. All eight theorems
(`witness_466`–`witness_473`, rows `cm4_*`) fire with premises and
conclusions inhabited: P4p66 at `mindW`, P4p67 at `mindW`, P4p68 at
`mindW`, P4p69 at `mindW`, P4p70 at `mindW`, P4p71 at `(mindW, mindW)`,
P4p72 at `mindW`, P4p73 at `mindW`. Disclosed diagonals:
`witness_466` puts the two evils on `u = v = badW` (the only `MalumIV`
element) while the goods are off-diagonal (`goodW`, `mindW`);
`witness_471` fires on the diagonal `(mindW, mindW)` (only `mindW` is a
`Homo`); `witness_472`'s `¬ doloMaloAgit mindW` is non-vacuous via
`mind2W` (not a `Homo`).

**Part IV appendix.** The Latin text of Part IV has an APPENDIX after
PROPOSITIO LXXIII (Capita I–XXXII, ending *Finis quartæ partis*): a
recapitulation of the right way of life, not one of the 73 propositions.
It is recorded verbatim as deferred row `4app` (kind `corollary`, status
`deferred`) with its cross-references as the Latin gives, not silently
omitted.

**Status**: ⏳ open (encoding disclosures; GAP-64). Registry rows
`4p66`–`4p73` (partial), `4p66c`/`4p66n`/`4p68n`/`4p69c`/`4p69n`/`4p70n`/
`4p71n`/`4p72n`/`4p73n`/`4app` (deferred), thirteen `ont4-*` rows (proved
— vocabulary), eight `cm4_*` model rows (proved). Registry 963 → 1002 rows
(13 vocabulary rows + 8 proposition rows + 10 deferred rows + 8 model rows).

---

## The counting-framework family — consolidated assessment
### (GAP-8a, GAP-18, GAP-26, row 1p9; Task 16)

Four open items share one missing prerequisite — machinery in which
"infinitely many" can be *stated*: GAP-8a (Def. VI's *infinitis
attributis*), GAP-18 (P16's *infinita infinitis modis*, both
dimensions), GAP-26 (P21–P23's *infinitus in suo genere* for modes),
and row 1p9 (P9's reality-measure). Task 16 assessed what that
machinery would require and whether it is worth adding now.

**What Lean 4.13 core offers without Mathlib (probe-verified)**:
**nothing usable**. `Finite`, `Fintype`, `Infinite`, `Set`,
`Set.Infinite`, `Cardinal`, `Ordinal` and even `Function.Injective`
are all absent from the toolchain as pinned (the project forbids
third-party dependencies). Any counting framework must be
hand-rolled, e.g.:

```lean
def Injective (f : Nat → Thing) : Prop := ∀ i j, f i = f j → i = j
def CountablyInfiniteWithin (P : Thing → Prop) : Prop :=
  ∃ f : Nat → Thing, (∀ n, P (f n)) ∧ Injective f
```

plus, optionally, finiteness encodings (enumerable-by-`Fin n` /
Dedekind-finite). That is the *vocabulary* layer only.

**Why vocabulary alone closes nothing**: each family member needs,
on top of the counting predicate, a fresh **Section III cardinality
axiom** — the register (A27 included) derives *universal* claims
("everything fathomable follows from the divine nature"), never
*existential-unbounded* ones ("infinitely many things follow").
Concretely:

- **GAP-8a** would need an A-candidate such as
  `ax_god_infinitely_many_attributes : ∀ g, IsGod g →
  CountablyInfiniteWithin (fun a => Attribute a g)` — a strong
  commitment Bennett 1984 §18 flags as independent of the rest of
  Def. VI's work;
- **GAP-18** would need the *infinita* half as a cardinality axiom
  over `{x | sequiturAbsolutaNatura x}` (plus a parameterised
  consequence relation for the *infinitis modis* "ways" dimension —
  GAP-18's (b) path, unaffected by counting machinery);
- **GAP-26** would need a mode-appropriate infinity-in-its-kind
  predicate relativised through the (not yet existing)
  `hasAttribute` machinery (GAP-16) — counting is the *second*
  prerequisite here;
- **1p9** needs a reality-*measure* (an ordered comparison over
  things/essences), which is strictly more than counting.

**Recommendation** (decision row D5,
`docs/m1-gate-pending-decisions.md`): **defer to M2**. **Ruled as
recommended 2026-12-10 (owner, D5)**: deferred to M2 — the
resolution path is deferred, not closed. The
vocabulary module is cheap (~60–100 lines, no Mathlib), but zero M1
rows are load-bearing on it, and each proposition it would serve
needs its own Section III cardinality axiom — the real cost is
per-proposition philosophical commitment, which is a decision for
the project owner (Bennett 1984 §19: P16's cardinality clause is
exactly where Spinoza's claim most exceeds his stated axioms;
committing it as an axiom would over-claim).

---

## Task 16 sweep outcomes (opportunistic attempts)

Sweep over the remaining open gaps for resolutions newly cheap given
the P15–P36 machinery:

- **GAP-20 (omnipresence)** — attempted, **not cheap**: unchanged.
  The monist reading is P15 itself (restatement, not a corollary);
  the locative reading needs place vocabulary that no layer has.
  No proof added; status unchanged (row 1p15c1).
- **GAP-22 (first cause)** — attempted, **machine-checked finding
  landed**: the naive encoding is *refuted* by the P29 machinery
  (`prop_16c3_selfCause`, row 1p16c3b); see GAP-22's updated
  assessment above. The repaired other-than encoding stays
  underivable — corollary still deferred.
- **GAP-33 (contingency)** — attempted, **partially closed via the
  modal layer**: `Contingens` vocabulary + `prop_29_noContingent`
  (rows ont-Contingens / mprop_29_noContingent); see GAP-33's
  updated status above.
- **GAP-6 (priority)** — attempted, **base-layer unary form closed**
  (`prop_1_priority_base`, row 1p1b); relational form stays
  modal-layer. See GAP-6's updated status above.
- **GAP-23 (freedom bridges)** — not attempted: needs the A30
  candidate pair (both directions), a fresh Section III commitment
  of the same strength as the existing §5 hypotheses; no trigger
  fired.
- **GAP-25 (immutability)** — not attempted: needs a
  mutation-in-respect-to relation (Pars II duration territory); the
  cheap modal route proves what P19/P20 already proved.
- **GAP-30 / GAP-34 / GAP-35 / GAP-36** — not attempted: all block
  on essence-object / idea-ideatum / counterfactual / productivity
  machinery (Pars II territory or fresh §5-shaped commitments); no
  trigger fired.

---

## M1 gate rulings (D1–D8, 2026-12-10) — effect on this register

The M1 gate was decided by the project owner on 2026-12-10; all
eight recommendations of `docs/m1-gate-pending-decisions.md` were
approved as written (log: `docs/DECISIONS.md`). What changed here
is annotation only — no gap status moved:

- **D5** defers the counting-framework family (GAP-8a, GAP-18,
  GAP-26, row 1p9) to M2 — the cardinality resolution path is
  *deferred, not closed*; per-gap ruling notes added above.
- **D6** confirms GAP-24's fired trigger and schedules the
  §6(a)–(d) A31 promotion for M2 start.
- **D7** keeps GAP-31's antecedent-priced form (post-P29
  derivability stays recorded, not executed).
- **GAP-33 / GAP-35 unchanged** — neither was a decision row; their
  statuses (partially closed via the modal layer / open,
  counterfactual blocked) stand exactly as recorded in Task 16.
- No `sorry` is added, discharged, or re-priced by any ruling; no
  axiom is committed, promoted, or demoted by any ruling. D2's
  M2 discussion and D6's promotion are future §6 work, not M1
  changes.

---

## Closure protocol

Each gap closure must:

1. Replace the `sorry` (or empty stub) with a real proof.
2. Update this register: cross out the gap heading or set the
   status to ✅, append the resolution commit hash.
3. If the resolution required a new auxiliary axiom, add it to
   `docs/auxiliary_axioms.md` with full philosophical justification.
4. Update `docs/coverage.md` if the closure changes the status of
   any proposition or definition.

No silent removals. No `set_option pp.all false` to hide breakage.
**No `axiom` declarations of any kind** (public or `private`) for
forward-reference content — use explicit theorem hypotheses or
typeclass fields. The `private axiom` pattern is avoided because it
produces kernel-level inconsistency in conjunction with
counter-witness models. Public `axiom` is strictly worse (globally
trusted *and* publicly named); the rule covers both.

### 5. Hypothesis-premise discipline

When a `prop_N` proof requires a future Section III commitment
whose content is **not yet committed** in `Pars1Axioms` /
`CausalAxioms`, the missing premise is encoded as an **explicit
hypothesis** of `prop_N`, not as a `private axiom`.

Rationale (kernel-level inconsistency averted): Lean 4's `private`
modifier restricts *name resolution*,
but a `private axiom` is still a polymorphic global axiom that
the kernel trusts for **every** `Thing` instance simultaneously,
*including* counter-witness models (e.g. `TwoSubst`). Combining a
polymorphic skeleton axiom with a counter-witness theorem
(specialising the same proposition to a concrete type and proving
its negation) renders the kernel environment inconsistent. An
explicit theorem hypothesis is supplied at each call site and is
automatically blocked on models that falsify it — exactly the
behaviour Bennett-style multi-substance models require.

**Concrete rule**: never introduce **any** `axiom` declaration
(public or `private`) whose content is a forward reference to an
unproved Section III commitment. Use explicit theorem hypotheses
or wait until the commitment is promoted to a typeclass field.

A plain `axiom` is even worse than `private axiom` — both are
kernel-trusted polymorphic, but `private axiom` is at least
*file-scope-restricted in name*; a plain `axiom` is both
globally trusted *and* publicly named. The rule singles out
`private axiom` because that is the concrete misuse a soundness
incident can exhibit; the underlying rule is broader. Project-wide:
`grep -rE "^axiom|^private axiom" Ethica/` should return empty.

Counter-witness models remain valuable: a model that *falsifies* an
A*-candidate (proved as a theorem in the model file) documents the
philosophical content of the candidate by exhibiting where
Bennett-line readings legitimately diverge.

### 6. Hypothesis-to-axiom promotion

When the explicit hypothesis is finally committed as a `Pars1Axioms`
(or `CausalAxioms`) field — i.e. `A*-candidate` becomes `A*` —
the closure must:

(a) Add the field to the typeclass with full doc-comment
    referencing the gap and Section III status.
(b) Replace each explicit-hypothesis occurrence in `prop_N`'s
    signature with `Pars1Axioms.ax_*` calls in the body, removing
    the corresponding parameters.
(c) Move the candidate entry in `auxiliary_axioms.md` from
    "*-candidate" to its full numbered slot (e.g. `A14-candidate`
    → `A14`) with full Bennett-honest disclaimer.
(d) Add the typeclass field discharge in every existing model
    file. For counter-witness models, promotion of the skeleton
    means the model can no longer instantiate the axiom set —
    flag this explicitly: the model must either be migrated to a
    weaker typeclass (if one exists) or marked as a non-Spinoza
    "Bennett-line" model with the failure documented.

## GAP-65 — the Pars V opening (AXIOMATA I–II, P5p1–P5p8, the PRAEFATIO): the new vocabulary, the stated axioms, and the disclosed clauses

**What is encoded.** Pars V's opening: the PRAEFATIO quoted in the
header (see below — NOT rowed), the two AXIOMATA (rows `5a1`, `5a2`),
and P5p1–P5p8 (rows `5p1`–`5p8`), with deferred rows `5p3c`, `5p4c`,
`5p4n`, `5p6n`, `5p8n`. Part V **has no DEFINITIONES** (verified against
`texts/ethica5_la.txt`: the `AXIOMATA` block follows the PREFATIO
directly, then `PROPOSITIO I`), so there are no `5d*` rows and
`Ethica/Pars5/Definitions.lean` is scanned by `AXIOM_FIELD_FILES` only
(no column-0 `def`). `Pars5World (Thing) extends Pars4World Thing` adds
**24 unconstrained vocabulary fields** (rows `ont5-*`); the two stated
axioms are the separate `Pars5Axioms` class fields
`ax51_duaeContrariaeActionesInEodemSubjecto` and
`ax52_effectusPotentiaDefiniturPotentiaCausae` (the `Pars4Axioms`
pattern; `ax`-prefixed). Nine model rows `cm5_*`.

**The PRAEFATIO (quoted, not rowed — stated plainly).** The Preface
(*de modo sive via quæ ad libertatem ducit*) is quoted at the
`Ethica/Pars5/Definitions.lean` header: Part V treats *de potentia
rationis*, excluding the perfecting of the intellect and the care of
the body (*hoc enim ad medicinam, illud autem ad logicam spectat*), and
rejects the Stoic absolute command and Descartes's pineal-gland account
(*nulla datur comparatio inter mentis et corporis potentiam*), concluding
that the affects' remedy is *sola mentis cognitione*. **There is no
preface row in Parts I–IV** (verified: no registry row with a preface id
and no `kind` `preface`), so Part V follows that precedent and states
it plainly here and at the header — not silently omitted. No row `5pref`.

**The two axioms.** `ax51` (`5a1`): `∀ a b, actio a → actio b →
inEodemSubjecto a b → contrarius a b → (mutatioFieri a ∨ mutatioFieri b)
∧ desinuntContrariaeEsse a b`. Disclosed: *actiones* typed by the unary
`actio` (the axiom's own word, NOT Pars III's `Actio` def); *duæ* = two
items; *in eodem subjecto* = Pars III's binary `inEodemSubjecto a b`;
the *vel in utraque vel in una sola* alternative is a plain inclusive
disjunction (NOT exclusive); *donec* is no temporal operator; *necessario*
is the axiom's own assertion; no order/well-foundedness committed.
`ax52` (`5a2`): `∀ e c, effectus e c → essentiaPerCausaeEssentiamExplicatur
e c → effectusPotentiaDefiniturPotentiaCausae e c`. Disclosed: *explicatur
vel definitur* folded into the single field (the two verbs synonymously
paired by *vel*, not encoded as alternatives); the text's *Patet hoc
axioma ex propositione 7 partis III* is recorded at row `5a2` (P3p7 not
called — the axiom is stated, not derived). **Consumed**: `ax51` by
`prop_507` (the demonstratio's *per axioma 1 hujus*); `ax52` by no
P5p1–P5p8 theorem (only the deferred Scholium 5p8n cites it).

**The new vocabulary (24 fields, each L4-reconciled, anchor at the field
and row).** P5p1 `ordoEtConnexioIdearumInMente`, `ordoEtConnexioAffectionumCorporis`
(reconciled with `prop_27_parallelism`'s `intelligibleThrough`/`Cause`
order encoding, `affectioCorporis`, `imagoRei`). P5p2
`causaeExternaeCogitatio` (the removal is the NEGATION of this field, no
action field), `affectusAliisCogitationibusJunctus`, `animiFluctuatio`
(*animi fluctuatio* is 3p17s's word, row `3p17n` DEFERRED, no field
existed — new, NOT identified with the deferred scholium; unary over the
mind; *quæ ex his affectibus oriuntur* priced in the bridge). P5p3
`claramDistinctamIdeamFormat` (NOT identified with `IdeaAdequata`; L8),
`desinitEssePassio` (the transition claim, NOT `¬ Passio` — setting the
conclusion as `¬ Passio` on premise `Passio` would be unsatisfiable;
disclosed). P5p4 `clarumDistinctumConceptumFormat` (the text's *conceptum*
vs 5p3's *ideam*: fields kept apart, L8). P5p5 `simpliciterImaginatur`
(the three negations *non ut necessariam neque ut possibilem neque ut
contingentem* FOLDED into the name — L7; `Possibile`/`Contingens` are
ontic Part IV definitions, not attitudes), `maximusAffectus` (reconciled
with `intensior` and the Part IV superlatives; no order/measure, *cæteris
paribus* and *omnium* unencoded — GAP-47 family). P5p6
`omnesResUtNecessariasIntelligit`, `majoremInAffectusPotentiamHabet`,
`minusAbAffectibusPatitur` (*seu* read as one claim under two
descriptions; the last is NOT the D2 `Patitur` def and NOT `¬ Passio`).
P5p7 `utAbsentemContemplatur`, `idemSemperManet` (*semper* in the name,
not a temporal operator — GAP-25 family), `aCausisExternisNonFovetur`.
P5p8 `pluribusCausisSimulConcurrentibusExcitatur`,
`paucioribusCausisExcitatur` (no counting — GAP-47 family). Axiom
vocabulary: `actio`, `mutatioFieri`, `desinuntContrariaeEsse`, `effectus`,
`essentiaPerCausaeEssentiamExplicatur`, `effectusPotentiaDefiniturPotentiaCausae`
(each reconciled against `Actio`, the Pars III transition fields,
`contrarius`/`opponitur`, `causaExterna`/`causaPerSe`, `pertinetEssentiae`/
`estActualisEssentia`, `definiturPotentiaCausaeExternae`).

**Consumed (real calls).** One: `prop_507` consumes the stated
`ax51_duaeContrariaeActionesInEodemSubjecto`. Its proof applies the axiom
to `(a, b)` and takes `desinuntContrariaeEsse a b`; the axiom's
`mutatioFieri` disjunct is discarded (disclosed). No other CONSUMED claim:
- `prop_501` prices 2p7/2p6c/2p7c/2p18/3p2 in `h218`/`h32`; none is
  called.
- `prop_502` prices affect definitions 6 and 7 and the *hac … sublata*
  step in `hdestruitAmor`/`hdestruitOdium`/`hfluct`.
- `prop_503` prices the general definition, 2p21+s and 3p3 in `hdesinit`.
- `prop_504` prices 2p38, 2p12 and lemma 2 after 2p13s in `hconcept`.
- `prop_505` prices 3p49, 4p11 and 2p35s in `hmax`.
- `prop_506` prices 1p29, 1p28, P5p5 and 3p48 in `hpotentia`/`hminus`.
  P5p5 is mechanised as `prop_505` but is NOT called — its conclusion
  `maximusAffectus` is not the step priced (disclosed).
- `prop_507` prices 2p17, 4p6, 4p9, 4p40s2 and 2p38 in
  `hcommunes`/`hnonfov`/`hadapt` (besides the `ax51` consumption).
- `prop_508` prices 3p7 and 4p5 in `hintensior`.

**Type-shift and homing disclosures.** The comparison *potentiores*
(P5p7) and *fortior/major* (P5p8) are carried by the existing Pars IV
affect-strength comparative `intensior a b` (the 4p9–4p13 homing of
*intensior/fortior/vehementior*), no new field (disclosed, no type shift —
both compare affects). `affectusErgaRem` (P4p10) is reused at P5p5/P5p7
(the same three-place shape). `exRationeOritur` (P4p52), `contrarius`
(P4p33–35), `inEodemSubjecto` (P3p5) are reused. `Amor`/`Odium` are not
premises of `prop_502` (following `prop_348`).

**Witness.** `Ethica/Pars5/Models/Witness.lean` defines the fresh
sixteen-element `P5w` (the `P4w` constructor shape; the Pars I–IV
instances re-instanted on `P5w`) with **exact counts**: 24 new Pars V
field graphs; 2 existing graphs widened from `False` (`affectioCorporis`,
`inEodemSubjecto`); 1 existing graph widened from an inhabited graph
(`contrarius`, the pair `(affW1, affW2)` added); 0 narrowed. All eight
`witness_501`–`witness_508` and `pars5AxiomsInhabited` fire non-vacuously
(rows `cm5_*`). Disclosed: `animiFluctuatio` is inhabited at `mind2W` (so
`witness_502`'s `¬ animiFluctuatio mindW` is not a vacuous negative in
the universe-wide sense — NOTE `mind2W` is not a `Mens`, so no mind is
fluctuating in `P5w`; the non-vacuity is not over the mind domain);
`P5w` is a satisfiability witness only, with no Pars I/II axiom stack
instantiated; the graphs are narrow and coarse; `Pars5Axioms` holds by
the single pairs `(affW1, affW2)` (ax51) and `(bodyW, thingW)` (ax52).

**Not carried (disclosed, plain).** P5p1's *ad amussim* is the exactness
of the biconditional, not a predicate; *prout … ita* is the bicompositional
the demonstratio proves, not a causal operator. P5p2's *seu* in
*commotionem seu affectum* is one subject; the *quæ ex his affectibus
oriuntur* is in `hfluct` (no `oriturEx` argument). P5p3's *quatenus ad
solam mentem refertur* and the affect's remaining-an-affect are not
separate. P5p4's universal is stated instance-wise. P5p5's *cæteris
paribus* and *omnium* are not quantified. P5p6's *eatenus … eatenus*
scope and *infinito causarum nexu* are not fields. P5p7's *si ratio
temporis habeatur* (GAP-25 family), *vel excitantur* (folded into
`exRationeOritur`) and *magis magisque sese accommodare* (no degree,
GAP-47 family) are not carried. P5p8's proportional *quo … eo* has no
degree, and its *simul* is in a field name, not a temporal operator.

**Gates.** `lake build`; sorry-grep empty; `scripts/axiom_audit.sh
--check`; `scripts/gen_coverage.py --check`; `scripts/relation_inventory.py`
— all run. Registry 1002 → 1050 rows.

---

## GAP-65 addendum — P5p9–P5p18: the affect-analysis vocabulary, two real calls, deferred rows

**What is encoded.** P5p9–P5p18 (rows `5p9`–`5p18`), with deferred rows
`5p10n`, `5p17c`, `5p18c`, `5p18n`; **24 further unconstrained
`Pars5World` fields** (rows `ont5-*`, each L4-reconciled with its exact
Latin anchor at the field and row) and 10 further model rows
`cm5_witness509`–`cm5_witness518` plus `cm5_godW_isGod`. Registry
1050 → 1099 rows.

**Derived vs priced.** `prop_510_potestasOrdinandiAffectionesCorporis`
**CONSUMES** `prop_501_ordoEtConnexioAdAmussim` (real call, the
demonstratio's *per propositionem 1 hujus*) — dual label
PACKAGING+CONSUMES (the 4p56 / P5p7 precedent). `prop_514_mensOmnesAffectionesAdDeiIdeamRefert`
**CONSUMES** `prop_504_affectioniCorporisConceptumFormat` (real call,
*per propositionem 4 hujus*) — dual label PACKAGING+CONSUMES. All other
propositions are PACKAGING (near-trivial bridge instantiations). Disclosed
non-calls: P5p11 cites P5p8 but `prop_508`'s conclusion `intensior` is not
the step's *mentem magis occupat*; P5p12 cites P5p11; P5p15 cites P5p14;
P5p16 cites P5p14/P5p15/P5p11 — in each case the earlier conclusion does
not match the priced step, so each is priced in its bridge and not called.
`ax51` is not used in this block; `ax52` is not used (only deferred 5p8n
cites it).

**The 24 fields.** P5p9 `adPluresDiversasCausasRefertur`,
`adUnamSolamVelPaucioresCausasRefertur`, `causasCumAffectuSimulContemplatur`,
`minusNoxius`, `minusPatiturPerAffectum`,
`minusAfficiturErgaUnamquamqueCausam` (no counting/degree — GAP-47 family;
*æque magnus* control dropped, disclosed). P5p10
`affectibusNaturaeContrariisNonConflictatur` (vs P4p33's
`affectibusPassionumConflictatur`, role disclosed) and
`potestatemHabetOrdinandiAffectionesCorporisSecundumIntellectum`. P5p11
`adPluresResRefertur`, `adPaucioresResRefertur`,
`frequentiorSeuSaepiusViget`, `mentemMagisOccupat` (reuses P5p9's
`causasCumAffectuSimulContemplatur`; *mentem magis occupat* NOT identified
with `intensior`, L8). P5p12 `clareEtDistincteIntelligit` and
`faciliusImaginiJungitur` (`imagoRei` existing, no type shift). P5p13
`pluribusAliisImaginibusJuncta`, `paucioribusAliisImaginibusJuncta`
(reuses `frequentiorSeuSaepiusViget`). P5p14
`potestOmnesAffectionesAdDeiIdeamReferre`. P5p15
`eoMagisDeumAmatQuoMagisSeSuosqueAffectusIntelligit` (`Amor` existing,
no type shift). P5p16 `amorErgaDeumJunctusOmnibusCorporisAffectionibus`,
`amorErgaDeumAbOmnibusCorporisAffectionibusFovetur`,
`amorErgaDeumMentemMaximeOccupat` (`Amor` existing). P5p17
`expersPassionum`, `nulloLaetitiaeAutTristitiaeAffectuAfficitur`. P5p18
`ideaDeiInNobisAdequata` (`Odium` existing, no type shift). All are
vocabulary, not axioms; reconciliations and L7/L8 disclosures are at the
field doc comments and the `ont5-*` rows.

**Witness (updated exact counts).** `Ethica/Pars5/Models/Witness.lean`
now has **48 new Pars V field graphs** (24 from P5p1–P5p8 + 24 from
P5p9–P5p18); **2 existing graphs widened from `False`**
(`affectioCorporis`, `inEodemSubjecto`); **2 existing graphs widened from
an inhabited graph** (`contrarius` adds `(affW1, affW2)`; `Amor` adds
`(mindW, godW)` for P5p15/P5p16); **0 narrowed**. `godW_isGod` proves
`IsGod godW` from the base-layer graphs. All eighteen propositions
(`witness_501`–`witness_518`) and `pars5AxiomsInhabited` fire.

**Not carried (disclosed).** P5p9's *æque magnus* control and all degree
comparisons (GAP-47 family); P5p10's *quamdiu* temporal scope (GAP-25
family); P5p11/P5p13's proportional *quo … eo* and *sæpius* temporality;
P5p12's *aliquem* flavour; P5p14's *omnes* universal is in the field name
and the proof fires instance-wise; P5p15's *suosque affectus* applied to
one affect; P5p16's *omnibus*/*maxime* in names; P5p17's *nullo … aut*
negative universal in the name; P5p18's *in nobis*/*perfecta* folded into
the unary field. **Deferred** rows quote verbatim with cross-references
as the Latin gives (L6).

---

## GAP-65 addendum 2 — P5p19–P5p28: the eternal-mind block, three real calls (5p23←5p22, 5p25←5p24, 5p27←5p25), reused Pars I/II vocabulary, deferred rows

**What is encoded.** P5p19–P5p28 (rows `5p19`–`5p28`), deferred rows
`5p20n` (the V.20 scholium: the *remedia* summary and the *constantissimum*
claim) and `5p23n` (the V.23 scholium — **this is where *sentimus
experimurque nos æternos esse* lives; it is ROWED DEFERRED, not
mechanised**). **14 further unconstrained `Pars5World` fields** (rows
`ont5-*`, each L4-reconciled with its exact Latin anchor) and 10 model
rows `cm5_witness519`–`cm5_witness528`. Registry 1099 → 1135 rows.
`docs/coverage.md` regenerated; `scripts/gen_coverage.py` Pars V
proposition title now `P5p1–P5p28`.

**Derived vs priced.** Three real calls, each dual-labelled
PACKAGING+CONSUMES (the 4p56 / P5p7 / P5p10 precedent), each the text's
own *hujus*/*præcedentem* citation:

* `prop_523_mensCumCorporeAbsoluteNonDestruitur` **CONSUMES**
  `prop_522_ideaInDeoEssentiamHumaniCorporisSubAeternitatisSpecieExprimit`
  (*per propositionem præcedentem*, twice); 5p22's pass-through
  hypotheses are included in 5p23's signature.
* `prop_525_summusMentisConatusSummaVirtusTertioGenereIntelligere`
  **CONSUMES** `prop_524_quoMagisResSingularesIntelligitEoMagisDeumIntelligit`
  (*per propositionem præcedentem*).
* `prop_527_exTertioCognitionisGenereOriturSummaMentisAcquiescentia`
  **CONSUMES** `prop_525_summusMentisConatusSummaVirtusTertioGenereIntelligere`
  (*per propositionem 25 hujus*), passing `hpatet`/`hsummus` through again.

All other propositions are PACKAGING (near-trivial bridge
instantiations). Disclosed non-calls (all mechanised, none called — each
because its conclusion is not the priced step; each priced in the bridge
named):

| proposition | mechanised & cited | conclusion | priced in |
|---|---|---|---|
| 5p19 | none mechanised (5p17c deferred; 3p19, 3p28 are `prop_319_amatum`, `prop_328_promovereAmovere` — conclusions are the love/absence affect configuration and the promote/remove conatus pair) | — | `hnonconatur` |
| 5p20 | `prop_518` (5p18); `prop_428`/`prop_436`/`prop_437` (4p28/36/37); `prop_331_constantiaFluctuatio` (3p31) | `¬ Odium m g`; the highest good/virtue pair; common possession; desire-for-another's-good; the love/fluctuation constancy pair | `hzelotypia`; `hinvidia`/`hfovetur` |
| 5p22 | `prop_25_essenceCause` (1p25); `prop_16_exNecessitateDivinae` (1p16); `prop_23_ideasOfFollowers` (2p3) | `∀ x, causeOfEssence (god hexists) x`; the A27 coverage shape; `∃ i, Idea i ∧ ideaOf i x ∧ InGod hexists i` | `hexist`/`hspecies` (this Part's Proposition layer imports only `Ethica.Pars5.Definitions` — the Pars III–V layering convention, NOT an unavailability: `Ethica.Pars2.Propositions` imports Pars1's Propositions2/5/6, so a call would need only one sibling import; the reason no call is made is semantic — none of the three conclusions is the *sub æternitatis specie* clause) |
| 5p23 | `prop_213_mindObjectIsBody` (2p13) | the CONVERSE direction `pertinetEssentiae i m → ideaOf i b` | `hpertinet` |
| 5p24 | `prop_25c`; `prop_25c_modiExprimunt` (1p25c) | `Mode x`; `Mode x ∧ ∃ a, Attribute a g ∧ exprimit x a ∧ expressesEternalEssence a` | `hpatet` |
| 5p25 | `prop_428` (4p28); `prop_37_conatusEstEssentia` (3p7) | the `summum bonum ↔ dei cognitio` / `summa virtus ↔ deum cognoscere` pair; conatus = essence | `hsummus` |
| 5p27 | `prop_524` (5p24, already consumed inside the `prop_525` call); `prop_428` (4p28); `prop_243_trueIdeaKnowsItself` (2p43) | the proportional; the highest good/virtue pair; the idea-of-itself adequacy step | `horitur` |

Unmechanised cited grounds (disclosed as such): 5p17c (deferred
corollary), the 3p35s *zelotypia* definition (3p35n deferred), 2p8c,
2p17s, 2p18s, 2p40s2, affect definitions 1/2/23/25; 4d8 is a `def`
(`Virtus`), not a proposition. (2p26, listed here at this addendum's date,
is now mechanised — GAP-66, rows 2p26/2p26c.)

**The 14 fields.** P5p19 `conaturUtDeusIpsumContraAmet` (*ut* clause and
*contra* folded; the embedded reciprocal love NOT asserted, not
identified with `Amor g m`); P5p20 `inquinaturInvidia`,
`inquinaturZelotypia` (binary over (mind, God), the love folded; the
negation is the theorem's `¬`; reconciled with `invidet`,
`prop_335_zelotypiaOdium`), `eoMagisFoveturQuoPluresHominesEodemAmorisVinculoCumDeoJunctosImaginatur`
(proportional/*plures*/*eodem vinculo* folded, no counting or degree —
GAP-47 family); P5p21 `duranteCorpore` (ablative absolute indexed on the
mind; body element folded, no body argument); P5p23
`mensCumCorporeAbsoluteDestruiPotest` (*cum corpore*, *absolute*
folded); P5p24 `quoMagisResSingularesIntelligitEoMagisDeumIntelligit`;
P5p25
`summusMentisConatusSummaVirtusEstResTertioCognitionisGenereIntelligere`;
P5p26 `aptiorAdResTertioCognitionisGenereIntelligendum`,
`quoAptiorEoMagisCupitResTertioCognitionisGenereIntelligere`; P5p27
`exTertioCognitionisGenereOriturSummaMentisAcquiescentia`; P5p28
`conatusSeuCupiditasCognoscendiResTertioCognitionisGenere`,
`cupiditasCognoscendiTertioGenereExPrimoOritur`,
`cupiditasCognoscendiTertioGenereExSecundoOritur`. All are vocabulary,
not axioms; reconciliations and L7/L8 disclosures are at the field doc
comments and the `ont5-*` rows.

**Reused vocabulary (NO new field where an existing one carries the
text).** 5p21 reuses `imaginatur` and `recordatur` (Pars III) unchanged.
5p22 has NO new field: `Idea`, `ideaOf` (Pars II), `subSpecieAeternitatis`
(2p44c2) and `InGod` (Pars I) — the same *sub æternitatis specie* phrase
as 2p44c2, reused with the role disclosed (the 2p44c2
`cognitioSecundiGeneris r` antecedent is NOT re-asserted for this idea;
the Latin verb *exprimit* is folded into `ideaOf` +
`subSpecieAeternitatis`, NOT a Pars I `exprimit` call whose use is
mode→attribute — no type-shift). 5p23 reuses `pertinetEssentiae` (Pars II)
and `eternal` (Pars I Def. VIII) — no new "eternal" field. 5p27
reconciles with `summaAcquiescentia` (P4p52) and `oriturEx` (P3p3) but
uses neither; 5p28 likewise declines `oriturEx` (`oriturEx`'s source slot
is an element; the source here is a cognition kind, disclosed).

**Witness (exact counts, delta of this commit).** `P5w` unchanged
(sixteen constructors). **14 new Pars V field graphs**; **5 existing
graphs widened from `False`** (`pertinetEssentiae`, `ideaOf`,
`CorpusHumanum`, `subSpecieAeternitatis`, `recordatur`); **1 widened from
an inhabited graph** (`eternal` gains the disjunct `a = trueW`);
**0 narrowed**. Running totals: 62 new Pars V field graphs, 7 widened
from `False`, 3 widened from an inhabited graph (`contrarius`, `Amor`,
`eternal`), 0 narrowed. All ten new witness theorems
(`witness_519`–`witness_528`) fire. **Non-vacuity outside the premise's
sort (itemised)**: `conaturUtDeusIpsumContraAmet` only at `(mind2W, godW)`;
`mensCumCorporeAbsoluteDestruiPotest` and
`cupiditasCognoscendiTertioGenereExPrimoOritur` only at `mind2W` (not a
`Mens`); `inquinaturInvidia` and `inquinaturZelotypia` only at
`(mindW, badW)` (`badW` is not God). Both limbs of `witness_521` are
non-vacuous over the sort (`imaginatur mindW thingW`, `recordatur mindW
thingW`); the existential of `witness_522`/`witness_523` fires at
`i = trueW`.

**Not carried (disclosed, plain).** *contra* ("in return") and the *ut*
clause; the *eo magis quo …* proportions (5p20, 5p24, 5p26) — no degree
(GAP-47 family); *plures homines* — no counting; *summa quæ dari potest*
and *summus*/*summa* superlatives — kept in names only; *absolute*
(5p23) — not a modal/degree operator; *intelligimus* (5p24) indexed on
`m`; *rerum præteritarum* (5p21) is the `y` of `recordatur`; *cum
corpore* (5p23) folded into the name with no body argument; *ex
primo/secundo cognitionis genere* folded into names (`oriturEx`
declined); 5p25's *conatus = virtus = intelligere* equation folded, not
committed; 5p22's *tamen* connector and *necessario* modal (the existential
is asserted with necessity priced only in `hexist`); 5p23's *aliquid* is
NARROWED to an *idea* in the conclusion `∃ i, Idea i ∧ pertinetEssentiae i
m ∧ eternal i` (defensible from 5p22's *conceptus seu idea*, 2p13 — flagged
as a narrowing); 5p20's *imaginamur* ("we imagine") re-indexed onto the
mind `m` (as 5p24's *intelligimus*).

**Gates.** `lake build`; sorry-grep empty; `scripts/axiom_audit.sh
--check`; `scripts/gen_coverage.py --check`; `scripts/relation_inventory.py`
— all run. Registry 1099 → 1135 rows; theorems 465 → 485; incipits 1732 →
1784.

## GAP-65 addendum 3 — P5p29–P5p38: the *amor Dei intellectualis* block, two real calls (5p36←5p35, 5p37←5p33), reused Pars IV vocabulary, deferred rows

**What is encoded.** P5p29–P5p38 (rows `5p29`–`5p38`), deferred rows
`5p29n`, `5p31n`, `5p32c`, `5p33n`, `5p34c`, `5p34n`, `5p36c`, `5p36n`,
`5p37n`, `5p38n` (the ten scholia/corollaries of the block; **5p32c is
where the term *amor Dei intellectualis* is NAMED**, quoted not formalised
— the term itself is mechanised from P5p33). **18 further unconstrained
`Pars5World` fields** (rows `ont5-*`, each L4-reconciled with its exact
Latin anchor) and 10 model rows `cm5_witness529`–`cm5_witness538`.
Registry 1135 → 1183 rows. `docs/coverage.md` regenerated;
`scripts/gen_coverage.py` Pars V proposition title now `P5p1–P5p38`.

**Derived vs priced.** Two real calls, each dual-labelled
PACKAGING+CONSUMES (the 4p56 / P5p7 / P5p23 precedent), each the text's
own immediate-predecessor citation:

* `prop_536_amorMentisErgaDeumEstIpseDeiAmorQuoDeusSeIpsumAmat`
  **CONSUMES** `prop_535_deusSeIpsumAmatAmoreIntellectualiInfinito`
  (*per propositionem præcedentem*); `prop_535`'s bridge `hamat` is
  passed through and its conclusion is an argument of both `hidem` and
  `hpars`.
* `prop_537_nihilContrariumAmoriIntellectuali` **CONSUMES**
  `prop_533_amorDeiIntellectualisEstAeternus` (*per propositiones 33 et
  29 hujus*); `prop_533`'s bridge `haeternus` is passed through and its
  conclusion is an argument of both `hcontra` and `htollere`.

All other propositions are PACKAGING (near-trivial bridge
instantiations). Disclosed non-calls (all mechanised, none called — each
because its conclusion is not the priced step; each priced in the bridge
named):

| proposition | mechanised & cited | conclusion | priced in |
|---|---|---|---|
| 5p29 | `prop_521` (5p21); `prop_523` (5p23); `prop_244c2_subSpecieAeternitatis` (2p44c2); `prop_213_mindObjectIsBody` (2p13) | the two `duranteCorpore` conditionals; the destruction/remainder pair; the idea-premise `subSpecieAeternitatis` step; the converse 2p13 direction | `hnonEx`/`hess` |
| 5p31 | `prop_529` (5p29); `prop_521` (5p21); `prop_523` (5p23); `prop_530` (5p30) | the understanding-source conjunction; the two `duranteCorpore` conditionals; the destruction/remainder pair; the self-knowledge conditional | `hpend` |
| 5p32 | `prop_527` (5p27); `prop_530` (5p30) | the acquiescence field; the self-knowledge conditional | `hdelect`/`hconcom` |
| 5p33 | `prop_531` (5p31); Part I *Axioma 3* (`ax3_causationDeterminate`, a CONTENT-FREE PLACEHOLDER `True`, GAP-7 — NOT called) | the `eternal m → pendet …` conditional; *True* | `haeternus` |
| 5p34 | `prop_521` (5p21) | the two `imaginatur`/`recordatur` conditionals | `hobnoxius` |
| 5p35 | `prop_23_ideasOfFollowers` (2p3); `prop_11_conditional` (1p11) | the idea-of-a-following-things existential; the 1p11 conditional | `hamat` |
| 5p36 | `prop_532` (5p32); `prop_33_actionesExIdeisAdequatis` (3p3); `prop_25c`; `prop_211c_mindWithinInfiniteIntellect` (2p11c) | the delight+accompaniment conjunction; the adequate-ideas action claim; the mode/expression classification; the mind-within-intellect corollary | `hidem`/`hpars` (plus the `prop_535` call) |
| 5p37 | `prop_529` (5p29) | the understanding-source conjunction | `hcontra`/`htollere` (plus the `prop_533` call) |
| 5p38 | `prop_537` (5p37); `prop_523` (5p23); `prop_529` (5p29); `prop_430_nullaResPerCommuneMala` (4p30) | the two universal negations over the three-place fields; the destruction/remainder pair; the understanding-source conjunction; the 4p30 no-evil-through-the-common claim | `hpatitur`/`htimet` |

Unmechanised cited grounds (disclosed as such): 2p46, 2p40s2,
2p17s, 2p16c2, 2p11, the general affect definition, affect definitions
6/25/30; 1d1, 1d6, 1d8 (+ its explication), 2d6, 3d1, 4d8-family `def`s
(2p26, listed at this addendum's date, is now mechanised — GAP-66);
the deferred rows 5p32c, 5p17c etc. **1p11's own status is disclosed:**
`prop_11_conditional` is mechanised; 2p3's `prop_23_ideasOfFollowers` is
mechanised; neither is called.

**The 18 fields.** P5p29 `intelligitSubSpecieAeternitatis` (binary
(mind, thing); NOT identified with Pars II's `subSpecieAeternitatis r x`,
whose first slot is an idea), `concipitCorporisPraesentemActualemExistentiam`,
`concipitCorporisEssentiamSubSpecieAeternitatis`; P5p30
`cognoscitSeEtCorpusSubSpecieAeternitatis` (reflexive *se* folded, NOT
reified), `scitSeInDeoEsseEtPerDeumConcipi` (*in Deo esse* and *per Deum
concipi* folded into ONE field); P5p31
`tertiumCognitionisGenusPendetAMenteUtAFormaliCausa`; P5p32
`delectaturTertioCognitionisGenere` (*quicquid … eo* universal object
FOLDED — a disclosed narrowing), `concomitanteIdeaDeiTanquamCausa`;
P5p33 `amorDeiIntellectualis`, `amorDeiIntellectualisEstAeternus`;
P5p35 `deusSeIpsumAmatAmoreIntellectualiInfinito`; P5p36
`amorMentisErgaDeumEstIpseDeiAmorQuoDeusSeIpsumAmat`,
`amorMentisErgaDeumParsEstInfinitiAmorisQuoDeusSeIpsumAmat`; P5p37
`contrariusAmoriIntellectuali`, `potestTollereAmoremIntellectualem`
(both three-place (mind, God, item)); P5p38
`quoPluresResSecundoEtTertioGenereIntelligit`,
`minusPatiturAbAffectibusMalis`, `mortemMinusTimet`. All are vocabulary,
not axioms; reconciliations and L7/L8 disclosures are at the field doc
comments and the `ont5-*` rows.

**Reused vocabulary (NO new field where an existing one carries the
text).** 5p34 adds NO vocabulary: the conclusion reuses Pars IV's
`passionibusObnoxius m` (4p32's *homines passionibus sunt obnoxii*;
role disclosed — 4p32's subject and antecedent are NOT re-asserted, the
subject here is *Mens*) and P5p21's `duranteCorpore m`, both UNCHANGED.
5p30's first limb reuses Pars IV's `deumCognoscit m` (no God slot; the
`IsGod g` premise is used by `hscit` only, disclosed). 5p31 reuses Pars
I's `eternal` as the *quatenus* antecedent (no new "eternal" field, no
type-shift). 5p36 reuses `amorDeiIntellectualis m g` as the subject.

**The *amor Dei intellectualis* decision (disclosed).** The term is NAMED
in the 5p32 corollary (row `5p32c`, deferred) and occurs in the
propositions 5p33, 5p35 (*amore intellectuali infinito*), 5p36 (*mentis
amor intellectualis erga Deum*), 5p37 (*huic amori intellectuali*). It
is mechanised as a NEW field `amorDeiIntellectualis m g`, NOT homed to
Pars III's `Amor m g`: the 5p32c differential (*non quatenus ipsum ut
præsentem imaginamur … sed quatenus Deum æternum esse intelligimus*) is
not asserted by the bare field, and no register statement ties the two
(L8 — no silent homing; the reconciliation is at the field and row).
The predication *est æternus* is a distinct binary field
`amorDeiIntellectualisEstAeternus`, because Pars I's `eternal : Thing →
Prop` cannot carry it (the love is a `Prop`-level relation, not an
element); `eternal` is NOT type-shifted and no fake love-element is
introduced.

**Witness (exact counts, delta of this commit).** `P5w` unchanged
(sixteen constructors). **18 new Pars V field graphs**; **0 widened from
`False`**; **2 widened from an inhabited graph** — `eternal` gains the
disjunct `a = mindW` (P5p31's witness: the mind is eternal in 5p31's
*quatenus*) and `passionibusObnoxius` gains `m = mindW` (was `m =
mind2W`; P5p34's witness requires the antecedent at a `Mens`, and `mind2W`
is NOT a `Mens` on `P5w`); **0 narrowed**. Running totals: 80 new Pars V
field graphs, 7 widened from `False`, 4 fields (5 events) widened from
an inhabited graph (`contrarius`, `Amor`, `eternal` twice,
`passionibusObnoxius`), 0 narrowed. All ten new witness theorems
(`witness_529`–`witness_538`) fire. **Non-vacuity outside the premise's
sort (itemised)**: `concipitCorporisPraesentemActualemExistentiam` only
at `mind2W` (not a `Mens`), so `witness_529`'s first limb is non-vacuous
universe-wide but not over the premise's sort; `contrariusAmoriIntellectuali`
and `potestTollereAmoremIntellectualem` only at `(mind2W, godW, affW1)`
and `(mind2W, godW, affW2)`, so `witness_537`'s negations are not from
empty graphs but hold because the fields are uninhabited at the
premise's sort. Over the premise's sort: `witness_529` second limb,
`witness_530` (antecedent ∧ both limbs at `mindW`/`godW`), `witness_531`
(`eternal mindW` after the widening), `witness_532`, `witness_533`,
`witness_534` (`passionibusObnoxius mindW` after the widening),
`witness_535`, `witness_536`, `witness_538`. **No diagonal or reflexive
instance in P5p29–P5p38**: the pairs are `(mindW, godW)`, `(mind2W, godW,
affW1/affW2)`, `(mindW, thingW)`; the God slot is always `godW`.

**Not carried (disclosed, plain).** 5p36's restriction *non quatenus
infinitus est sed quatenus per essentiam humanæ mentis sub specie
æternitatis consideratam explicari potest* is DROPPED from the formal
content (not a field, not a premise; stated plainly at the field and at
`prop_536`, priced in `hidem`); *infinito* (5p35) and *infiniti* (5p36)
carry NO degree/infinity measure (GAP-47 family), and 1d6's *absolute
infinitus* is not re-asserted as `absolutelyInfinite`; *pars* (5p36) has
NO part/whole mereology; *in natura* (5p37) is NOT a predicate (`Thing`
is the domain); the modal *possit* (5p37) is the field name `potest`, not
a modality operator; *necessario* (5p30, 5p33) is the theorem's assertion
/ priced in the bridges; *non nisi* (5p34) is the implication, not a
temporal operator; the *quicquid … eo* universal object of 5p32 is
FOLDED into the unary field (a disclosed narrowing); the proportional
*quo plures … eo* (5p38) and the comparatives *minus* (5p38) have NO
counting/degree; *mortem* (5p38) folded into the field name (no
death-item); *nostra* (5p30), *intelligimus*/*delectamur* (5p32) are
re-indexed onto the mind `m`; 5p29's *ex eo non … sed ex eo* is a
conjunction of a negation with an affirmation (no causal-explanatory
operator); 5p37's *sive* pairs two formulations, neither a negation.

**Gates.** `lake build`; sorry-grep empty; `scripts/axiom_audit.sh
--check`; `scripts/gen_coverage.py --check`; `scripts/relation_inventory.py`
— all run. Registry 1135 → 1183 rows; theorems 485 → 505; incipits 1784 →
1860.


## GAP-65 addendum 4 — P5p39–P5p42: the closing block, six real calls (5p39←5p10/5p14/5p15/5p16/5p33; 5p42←5p36), the closing scholium `5p42n` and *Finis*

**What is encoded.** P5p39–P5p42 (rows `5p39`–`5p42`), deferred rows
`5p39n`, `5p40c`, `5p40n`, `5p41n`, `5p42n` (the scholia/corollary of the
block; **5p42n is the Ethica's closing scholium** — after it the Latin has
only *Finis* and the Latin Library footer: there is NO appendix after
Prop. XLII, unlike Part IV's `4app`, verified against `texts/ethica5_la.txt`).
**12 further unconstrained `Pars5World` fields** (rows `ont5-*`, each
L4-reconciled with its exact Latin anchor) and 4 model rows
`cm5_witness539`–`cm5_witness542`. Registry 1183 → 1208 rows.
`docs/coverage.md` regenerated; `scripts/gen_coverage.py` Pars V
proposition title now `P5p1–P5p42`. Part V — and the Ethica — is now
mechanised through Prop. XLII.

**Derived vs priced.** Six real calls, both calling propositions
dual-labelled PACKAGING+CONSUMES (the 4p56 / P5p7 / P5p23 precedent):

* `prop_539_quiCorpusAdPlurimaAptumHabetMaximaParsMentisEstAeterna`
  **CONSUMES** `prop_510_potestasOrdinandiAffectionesCorporis` (*per
  propositionem 10 hujus*), `prop_514_mensOmnesAffectionesAdDeiIdeamRefert`
  (*per propositionem 14 hujus*),
  `prop_515_quiSeEtAffectusIntelligitDeumAmat` (*per propositionem 15
  hujus*), `prop_516_amorDeiMentemMaximeOccupat` (*per propositionem 16
  hujus*) and `prop_533_amorDeiIntellectualisEstAeternus` (*per
  propositionem 33 hujus*); the five conclusions are arguments of the
  final bridge `haeterna`. `hinc` prices 4p38 and 4p30 (the *minime
  affectibus qui mali sunt, conflictatur* step, identified with P5p10's
  premise field `affectibusNaturaeContrariisNonConflictatur` — the text's
  *hoc est*, disclosed).
* `prop_542_beatitudoNonEstVirtutisPraemiumSedIpsaVirtus` **CONSUMES**
  `prop_536_amorMentisErgaDeumEstIpseDeiAmorQuoDeusSeIpsumAmat` (*per
  propositionem 36 hujus et ejus scholium*); both conjuncts of `prop_536`
  are arguments of `hvirtus`. The cited *et ejus scholium* is the DEFERRED
  row `5p36n` (the *salus seu beatitudo seu libertas* passage).

5p40 and 5p41 are PACKAGING (near-trivial bridge instantiations), with
no real call. Disclosed non-calls (all mechanised, none called — each
because its conclusion is not the priced step; each priced in the bridge
named):

| proposition | mechanised & cited | conclusion | priced in |
|---|---|---|---|
| 5p39 | `prop_438_quodCorpusDisponitHominiUtile` (4p38); `prop_430_nullaResPerCommuneMala` (4p30) | the utile/noxium pair; the no-evil-through-the-common claim | `hinc` (plus the five calls) |
| 5p40 | `prop_33_actionesExIdeisAdequatis` (3p3); 2d6 a `def` | the adequate-ideas action claim | `hplus` |
| 5p41 | `prop_424_exVirtuteAbsoluteExDuctuRationis` (4p24); 4p22c DEFERRED (row `4p22c`) | the `exVirtuteAbsoluteAgit ↔ exDuctuRationisAgit ∧ exFundamentoSuumUtileQuaerendi` biconditional | `hprima` |
| 5p42 | `prop_532_quidquidTertioCognitionisGenereIntelligimusDelectamur` (5p32); `prop_538_quoPluresResSecundoEtTertioGenereIntelligitMinusPatitur` (5p38); 5p32c and 5p3c DEFERRED (rows `5p32c`, `5p3c`); 5p36n DEFERRED | the delight+accompaniment conjunction; the 5p38 conditional on `quoPluresResSecundoEtTertioGenereIntelligit` | `hpotestas` (plus the `prop_536` call) |

Unmechanised cited grounds: 2d6, 3p3 cum scholio (3p59 and 3p3 are
priced in `hvirtus` at 5p42), 4d8 (`Virtus`), 3p59, 2p11-family; the
deferred rows 4p22c, 5p36n, 5p32c, 5p3c.

**The 12 fields (L4-reconciled at field and row).** P5p39
`corpusAdPlurimaAptumHabet` (two-place (mind, body); NOT
`aptumRedditCorpusAdCorporaExternaPluribusModisAfficienda` — that RENDERS
the body apt, this is the person's HAVING of one), `maximaParsMentisEstAeterna`
(Pars I's `eternal` NOT type-shifted: the part is not a Thing); P5p40
`plusPerfectionisHabet`, `magisAgit`, `minusPatitur`, `perfectior` (all
four unary over a THING; 2d6's *realitas = perfectio* priced in the
bridge, not a field equation; none of `actio`/`Actio`/`Patitur` is
identified with the new comparatives); P5p41 `scitMentemAeternamEsse`
(**EPISTEMIC**, L9: the knowledge, NOT the ontic `eternal`;
reconciled with P5p30's `scitSeInDeoEsseEtPerDeumConcipi`),
`pietatemEtReligionemEtQuaeAdAnimositatemEtGenerositatemReferunturPrimaHabet`
(object list folded; no `pietas`/`religio`/`animositas`/`generositas`
field exists — 3p59s/4p37s protocols are deferred scholia); P5p42
`beatitudoEstVirtutisPraemium`, `beatitudoEstIpsaVirtus` (the *non … sed*
pair, kept distinct and NOT each other's negation; `Virtus` (4d8) NOT
identified, L8), `gaudetBeatitudineQuiaLibidinesCoercet`,
`potestasLibidinesCoercendiExBeatitudineOritur` (`oriturEx` NOT used —
its source slot is an element while the source here is a beatitude
state). *beatitudo* is not a separate element — folded into the four
5p42 names (disclosed). All are vocabulary, not axioms.

**Reused vocabulary.** 5p41 reuses Pars IV's `suumUtileQuaerit m` (P4p20,
the demonstration's *suum utile quærere*) UNCHANGED; no other existing
field carries 5p39/5p40/5p42 (there is no `realitas`/`perfectio` field).

**Not carried (disclosed, plain).** 5p39: *ad plurima* (no counting),
*maxima pars* (no mereology/degree), the demonstration's *hoc est*
identification of "evil affects" with "affects contrary to our nature" is
the bridge's reading. 5p40: the proportional *quo … eo* has no measure;
*unaquæque res* is the arbitrary `x`; the *inverso ordine* is the second
conditional's direction. 5p41: *quamvis nesciremus … tamen* is the
implication from the negated EPISTEMIC field (not `eternal`); *tum
temporis*/*etiam nunc* have no temporal operator; *prima haberemus* is
folded; *absolute omnia* is the list's scope. 5p42: *non … sed contra*
is a negation plus an affirmation (no contrast operator); the *quia …
ideo* causal connectives are folded into the field names; *quod erat
primum* marks the first limb; the demonstration proves the *sed ipsa
virtus* limb explicitly while the negative limb is the sentence's own
*non* (priced in `hbeatitudoVirtus`); *humana potentia in solo intellectu
consistit* is priced in `hpotestas`.

**Reconciliation / L11.** Every theorem name is flagged against its
conclusion at the theorem and the row: 5p39's name states the person's
body-aptness and the mind's eternal greatest part, the conclusion is
`maximaParsMentisEstAeterna m`; 5p40's name states the two proportional
limbs, the conclusion is the pair of conditionals; 5p41's name states
the primary holding even without the knowledge, the conclusion is the
conditional; 5p42's name states the two *non … sed* clauses, the
conclusion conjoins the four limbs.

**Witness.** `Ethica/Pars5/Models/Witness.lean`: 12 new narrow field
graphs (all Pars V), 0 widened from `False`, 0 widened from an inhabited
graph, 0 narrowed; `witness_539`–`witness_542` fire non-vacuously.
Disclosed non-vacuity outside the premise's sort: `scitMentemAeternamEsse`,
`beatitudoEstVirtutisPraemium` and `gaudetBeatitudineQuiaLibidinesCoercet`
are inhabited only at `mind2W` (not a `Mens`), so the antecedent of
`witness_541` and the two negative limbs of `witness_542` are
non-vacuous over the premise's sort only in the sense that the negated
fields are inhabited elsewhere, not at a `Mens`. No diagonal or reflexive
instance in P5p39–P5p42 (pairs are `(mindW, bodyW)`, `mindW`, `(mindW,
godW)`, `thingW`). Running totals: 92 new Pars V field graphs, 7 widened
from `False`, 4 fields (5 events) widened from an inhabited graph, 0
narrowed.

**Gates.** `lake build`; sorry-grep empty; `scripts/axiom_audit.sh
--check`; `scripts/gen_coverage.py --check`; `scripts/relation_inventory.py`
— all run. Registry 1183 → 1208 rows; theorems 505 → 513; incipits 1860 →
1902. Part V and the Ethica are complete through Prop. XLII.

---

## GAP-66 — the Part II gap-fill block (2p14–2p18, 2p24–2p27): six new vocabulary fields, three hoisted fields, and the priced bridges

**Location**: `Ethica/Pars2/Propositions.lean` —
`prop_214_mensAptaAdPluraPercipiendum`,
`prop_215_ideaMentisComposita`,
`prop_216_ideaInvolvitNaturamUtriusque`,
`prop_217_contemplaturUtPraesens`,
`prop_218_imaginaturDuoRecordatur`,
`prop_224_mensNonInvolvitCognitionemAdequatamPartium`,
`prop_225_ideaNonInvolvitAdequatamExterni`,
`prop_226_nullumCorpusNisiPerAffectiones`,
`prop_227_ideaNonInvolvitAdequatamCorporis`; registry rows
2p14–2p18, 2p24–2p27 (+ deferred 2p16c1 / 2p16c2 / 2p17c / 2p17n /
2p18n / 2p26c); vocabulary rows `ont2-aptaAdPluraPercipiendum`,
`ont2-compositaExPluribusIdeis`, `ont2-involvitNaturam`,
`ont2-involvitCognitionemAdequatam`, `ont2-utPraesensContemplatur`,
`ont2-simulAffectumSemel`; hoisted rows `ont3-secluditExistentiam`,
`ont3-recordatur`, `ont3-imaginatur` (ids kept, lean refs now
`Ethica.Pars2.*`); `Ethica/Pars2/Ontology.lean`; witness
`Ethica/Pars2/Models/GapFillWitness.lean`.

**Issue**: the Pars II arc between the 2p12/2p13 perception machinery and
the 2p19–2p23 self-knowledge arc had no rows (the same gap GAP-18's M3
note recorded for 2p24–2p37). The nine propositions' demonstrations
leap where the committed register has no machinery: aptitudes (2p14),
composition of ideas (2p15), nature-involvement (2p16/2p17), the regard
as present (2p17), association in imagination/memory (2p18), and the
negative adequate-cognition claims (2p24/2p25/2p27) with the only-through
perception claim (2p26). Each is priced as an explicit §5 bridge; no new
Section III axiom is added (the A27-precedent test: these are per-mind /
per-idea claims, and the two general machinery steps are vocabulary, not
axioms).

**Per proposition.**

- **2p14** — `prop_214_mensAptaAdPluraPercipiendum`: **PACKAGING+CONSUMES**
  (dual label). CONSUMES `prop_212_objectPerceived` twice (real call,
  *per propositionem 12 hujus*), giving `percipitur`, `InGod` and idea
  halves; PRICED §5 `hapta`: two distinct affections of the body (2a4
  two-witness convention for *plurima*) yield
  `aptaAdPluraPercipiendum m`. NOT carried (disclosed): the comparative
  *et eo aptior quo ejus corpus pluribus modis disponi potest* — no
  degree measure, no *quo … eo* operator (2p13n/1p9 reality-measure
  territory); post. 3's `afficiturExterno` and post. 6's `disponitPotest`
  are not called (`afficitur` is the relation 2p12 runs on; *disponi
  potest* passive is not the active field). New field
  `aptaAdPluraPercipiendum` (L4 reconciled with Pars V's
  `aptiorAdResTertioCognitionisGenereIntelligendum` and Pars IV's
  `aptumRedditCorpusAdCorporaExternaPluribusModisAfficienda`).
- **2p15** — `prop_215_ideaMentisComposita`: **PACKAGING**. DERIVED: the
  constituting idea `i`/object `x` (2p11 `hconstituiturIdea` shape,
  with `CorpusHumanum x`), two distinct parts `p₁ ≠ p₂` (`hpartes` —
  post. 1 lifted to the mind's body; `ax2post1_compositumExIndividuis`
  not called: it does not tie its body to the object `x`), the ideas of
  the parts (`hideaform` + A31/P15 ×2, 2p8c's machinery), `InGod i`
  (P15). PRICED §5 `hcomposita`: the idea of the whole is
  `compositaExPluribusIdeis`. NOT carried: *non est simplex* (no
  simplicity predicate; the corrective *sed* read as the composition
  assertion); no part-of-idea relation. New field
  `compositaExPluribusIdeis`.
- **2p16** — `prop_216_ideaInvolvitNaturamUtriusque`: **PACKAGING**.
  PRICED, two §5 bridges: `hinvolvitModus` (the physical interlude's
  axiom 1 after lemma 3, GAP-41's interlude) and `hinvolvitIdea` (Pars I
  A4's *cognitio effectus a causa dependet* step). DERIVED: `hideaform`
  for `f` (2p3 machinery via A31/P15), `InGod` of `f` and `i` (P15). New
  field `involvitNaturam` (subject-first; reconciled with
  `involvitEssentiamDei`, `involvitAffirmationem`, `involvesExistence`
  — the relation inventory's PARTIAL *involvit* entry).
  Corollaries 2p16c1 / 2p16c2 deferred.
- **2p17** — `prop_217_contemplaturUtPraesens`: **PACKAGING+CONSUMES**
  (dual label). CONSUMES `prop_216_ideaInvolvitNaturamUtriusque` (real
  call, *per propositionem præcedentem*); PRICED §5 `hcontemplatur`.
  The *donec* is the boundary condition `hseclud` (no affection yet
  excluding `y`'s existence), no temporal operator (the 3p12/3p13
  precedent); *ut actu existens vel ut sibi præsens* folded to one
  regard; 2p12 mechanised but NOT called (folded into the bridge's
  antecedent). New field `utPraesensContemplatur`; HOIST of
  `secluditExistentiam` to `Pars2World` (D26's rule; Pars III extends
  Pars II). Corollary 2p17c and Scholium 2p17n deferred.
- **2p18** — `prop_218_imaginaturDuoRecordatur`: **PACKAGING**. PRICED §5
  `hrecordatio`: both directions (*alterutrum … alterius*) of
  imagining-one-recall-the-other; DERIVED `InGod` of `y₁`, `y₂` (P15).
  *statim*/*postea* have no temporal operator (disclosed); *duobus vel
  pluribus* → two distinct witnesses; the *vestigia* trace-machinery
  (post. 5, GAP-41) is inside the bridge; 2p17c is a deferred row, not
  consumed. New field `simulAffectumSemel` (subject a body, objects
  bodies — reconciled with Pars III's `simulAffecta m a b` which is
  mind/affects and NOT hoisted); HOIST `imaginatur` and `recordatur` to
  `Pars2World` (D26's rule). Scholium 2p18n deferred.
- **2p24** — `prop_224_mensNonInvolvitCognitionemAdequatamPartium`:
  **PACKAGING**, one §5 bridge `hinadequata` carrying the quatenus
  argument (GAP-18(b)); citations lemma 4, 2p3, 2p9, 2p7, 2p13, 2p11c are
  not called (none is the conclusion). New field
  `involvitCognitionemAdequatam` — deliberately NOT a `def` over
  `IdeaAdequata`/`ideaOf`.
- **2p25** — `prop_225_ideaNonInvolvitAdequatamExterni`:
  **PACKAGING+CONSUMES** (dual label). CONSUMES
  `prop_216_ideaInvolvitNaturamUtriusque` (real call, *vide
  propositionem 16 hujus*) and `[Pars2Individuation Thing]` (A46) to
  identify the two ideas of the affection; DERIVED `involvitNaturam i y`;
  PRICED §5 `hinadequata`. No new field.
- **2p26** — `prop_226_nullumCorpusNisiPerAffectiones`: **PACKAGING**,
  one §5 bridge `hnisi` — the biconditional `percipitur y ↔ ∃ f,
  afficitur c f ∧ percipitur f`, the same *per ideas affectionum*
  flattening as 2p19's `hmediata`; DERIVED `InGod y` (P15); *ut actu
  existens* = `ResSingularis y` (2p13's D7 flattening, disclosed). No new
  field. Corollary 2p26c deferred.
- **2p27** — `prop_227_ideaNonInvolvitAdequatamCorporis`:
  **PACKAGING+CONSUMES** (dual label). CONSUMES
  `prop_216_ideaInvolvitNaturamUtriusque` (real call) + A46; PRICED §5
  `hinadequata` with the object slot on the human body; CROSS-REFERENCE:
  2p25's bridge is NOT called (its object slot is the external body);
  DERIVED `involvitNaturam i c`. No new field.

**Vocabulary (L4).** Six new `Pars2World` fields:
`aptaAdPluraPercipiendum`, `compositaExPluribusIdeis`,
`involvitNaturam`, `involvitCognitionemAdequatam`,
`utPraesensContemplatur`, `simulAffectumSemel` — every one unconstrained
vocabulary with a verbatim Latin anchor, an `ont2-*` row, and a
reconciliation paragraph naming the existing counterparts it is distinct
from. Three fields HOISTED from `Pars3World` to `Pars2World` on D26's
rule (the word occurs in Pars II and Pars III; Pars III extends Pars II):
`secluditExistentiam` (2p17), `recordatur` and `imaginatur` (2p18) — ids
kept (`ont3-*`), lean refs now `Ethica.Pars2.*`, `pars` set to 2, the
moved field doc carries the Pars II anchor alongside the Pars III one.
`simulAffecta` is NOT hoisted (mind/affects vs body/bodies).

**Witness (L2).** `Ethica/Pars2/Models/GapFillWitness.lean` on the
thirteen-element `Gw` (god, body, part1, part2, mind, ext, aff1, aff2,
iBody, iPart1, iPart2, iAff1, iAff2). `ideaOf i x := i = idOf x`
(functional), `Idea x := x ≠ body`: A46 holds by `h₁.trans h₂.symm` and
A45 (the agreement biconditional) by `Iff.rfl`; `objContinetur` is the
same equation. Exact field delta: the six new `Pars2World` fields are
**new** narrow graphs on `Gw` (all six INHABITED: `aptaAdPluraPercipiendum
mind`, `compositaExPluribusIdeis iBody`, `involvitNaturam` on
{aff1,aff2,iAff1,iAff2}×{body,ext}, `involvitCognitionemAdequatam` only at
`(mind, god)`, `utPraesensContemplatur` at `(mind, ext)`,
`simulAffectumSemel` at `(body, ext, part1)` and the swapped pair); the
three hoisted fields keep EVERY pre-existing graph unchanged — in the 12
existing `Pars2World`-instantiating worlds the six new fields read
`False`, the hoisted fields keep their existing values (moved verbatim
from the child `Pars3World` instance to that world's `Pars2World`
instance where one existed; the Pars2-only worlds read them `False`) —
so **0 widened from `False`, 0 widened from an inhabited graph, 0
narrowed** across the 12 existing worlds, and 9 new field graphs on `Gw`
(6 new + 3 hoisted), all inhabited. Non-vacuity outside the premise's
sort: `involvitCognitionemAdequatam` is inhabited ONLY at `(mind, god)`,
which is outside every negative claim's pair (`(mind, part1)`,
`(iAff1, ext)`, `(iAff1, body)`), so `witness_224`/`witness_225`/
`witness_227` are not empty-graph trivialities. `secluditExistentiam` is
inhabited at `(ext, ext)`; `imaginatur`/`recordatur` at `(mind, ext)`
and `(mind, part1)`. No diagonal/reflexive instance is required (pairs
are `(mind, god)`, `(mind, ext)`, `(mind, part1)`, `(aff1, body)`,
`(aff1, ext)`, `(body, ext, part1)`). All nine theorems fire:
`witness_214`, `witness_215`, `witness_216`, `witness_217`,
`witness_218`, `witness_224`, `witness_225`, `witness_226`,
`witness_227`; the full stack `Pars1Axioms ∧ CausalAxioms ∧ Pars2Axioms
∧ Pars2Comprehension ∧ Pars2Individuation` holds
(`witness_fullStackG`). Rows `cm2p14_witness214` … `cm2p27_witness227`,
`cm2g66_*` (32 helper-shape rows). Disclosed: the witness is a narrow
finite graph — satisfiability, not the text's content.

**L11 (name vs conclusion).** Flags at every theorem and row: 2p14's
name states the aptitude, the conclusion conjoins it with the two
perceptions and derived halves; 2p15's name states the mind's idea is
composite, the conclusion is the existential packaging; 2p16's name
states the idea's involvement of both natures, the conclusion is the
existential packaging; 2p17's name states the regarding-as-present, the
conclusion conjoins it with the derived `InGod` halves; 2p18's name
states the imagination-then-recall pair, the conclusion is the
two-directional implication pair plus `InGod`; 2p24/2p25/2p27's names
state the non-involvement, the conclusion is the negated relation at the
given pair (2p25/2p27 conjoin it with the derived nature-involvement);
2p26's name states the only-through claim, the conclusion is the
biconditional plus the derived `InGod`.

**Stale statements updated.** GAP-18's M3 note said 2p28 and 2p25/2p36
had no rows and that no row existed for 2p24–2p37: 2p24–2p27 now have
rows (2p28, 2p29–2p31, 2p33–2p37 and 2p42 were then still open and are
NOT claimed here — **superseded**: they are mechanised in GAP-67). The Pars V addenda's "unmechanised cited grounds"
lists dropped 2p26 with a dated note (2p17s/2p18s/2p16c2 remain
unmechanised: they are scholia and a corollary, deferred rows).

**Gates.** `lake build`; sorry-grep empty; `scripts/axiom_audit.sh
--check` (563 theorems, all within the whitelist); `scripts/gen_coverage.py
--check` (1270 rows; 1090 lean refs; 1944 incipits; 563/563 theorems;
20 defs + 44 axiom fields); `scripts/relation_inventory.py` (423 declared
fields, 0 holes). Registry 1208 → 1270 rows (9 propositions, 6 deferred,
6 vocabulary, 41 model rows); theorems 513 → 563 (41 in
`GapFillWitness.lean`, 9 in `Propositions.lean`). Rows 2p14–2p18 /
2p24–2p27 status `partial` (the §5 bridges are named at each row).

---

## GAP-67 — closing Part II (2p28–2p31, 2p33–2p37, 2p42): five new vocabulary fields and the priced bridges

**Location**: `Ethica/Pars2/Propositions.lean` —
`prop_228_ideaeConfusae`, `prop_229_ideaIdeaeNonInvolvitMentem`,
`prop_230_durationisCorporisInadaequata`,
`prop_231_durationisRerumSingulariumInadaequata`,
`prop_233_nihilPositivumFalsitatis`, `prop_234_omnisIdeaAdequataVera`,
`prop_235_falsitasInPrivatione`,
`prop_236_ideaeInadaequataeEademNecessitate`,
`prop_237_communeNonConstituitEssentiam`, `prop_242_kindsVerumAFalso`;
registry rows 2p28–2p31, 2p33–2p37, 2p42 (+ deferred 2p28n / 2p29c /
2p29n / 2p31c / 2p35n); vocabulary rows `ont2-confusa`, `ont2-Falsa`,
`ont2-formaFalsitatis`, `ont2-cognitioDurationis`,
`ont2-distinguitVerumAFalso`; `Ethica/Pars2/Ontology.lean`; witness
`Ethica/Pars2/Models/CloseWitness.lean`.

**Issue**: 2p28–2p31, 2p33–2p37 and 2p42 were the last rows missing from
Part II (the residue GAP-66 named as "for the next batch"). Their
demonstrations leap where the register has no machinery: confusion
(2p28), the idea-of-idea's adequacy (2p29), duration-cognition (2p30/31),
the non-positivity of falsity and the truth of adequate ideas
(2p33/2p34), falsity as privation (2p35), the *eadem necessitate*
consequence (2p36), the common property vs essence (2p37), and the
kinds' distinguishing true from false (2p42). Each leap is priced as an
explicit §5 bridge; no new Section III axiom is added (the A27-precedent
test: per-idea / per-cognition claims; three general machinery steps —
`confusa`, `Falsa`, `cognitioDurationis` — are vocabulary plus bridges).

**Per proposition.**

- **2p28** — `prop_228_ideaeConfusae`: **PACKAGING+CONSUMES** (dual label).
  CONSUMES `prop_225_ideaNonInvolvitAdequatamExterni` (real call, the
  demonstratio's *per propositiones 24 et 25 hujus*), giving
  `¬ involvitCognitionemAdequatam i y`; PRICED §5 `hconfusa`: that
  non-involvement yields `¬ IdeaAdequata i ∧ confusa i` for the idea
  referred to the mind (`refertur i m`). CROSS-REFERENCE: 2p24 is cited
  too but its mechanised conclusion has the MIND as subject
  (`¬ involvitCognitionemAdequatam m p`), not the idea `i` — not called.
  The *quatenus ad humanam mentem tantum referuntur* clause is the
  MIND-target slot of `refertur` (the occurrence GAP-18's M3 note named
  as the reason `refertur` is not defined from `InGod`); the *tantum*
  exclusivity is not carried (GAP-18(b)). *claræ et distinctæ* is read as
  `¬ IdeaAdequata` (2p36's own *sive*; D4) — disclosed reading, not a
  tie. New field `confusa`. Scholium row 2p28n deferred.
- **2p29** — `prop_229_ideaIdeaeNonInvolvitMentem`:
  **PACKAGING+CONSUMES** (dual label). CONSUMES
  `prop_227_ideaNonInvolvitAdequatamCorporis` (real call, *per
  propositionem 27 hujus*); PRICED §5 `hadaequatIdea` (the 2p13 + 2p27 →
  A6 step). `prop_213_mindObjectIsBody` cited (*per propositionem 13*) and
  NOT called (its conclusion is the object-existential, not the cognition
  claim). No new field. Deferred rows 2p29c, 2p29n.
- **2p30** — `prop_230_durationisCorporisInadaequata`: **PACKAGING**
  (near-trivial, rule 8), one §5 bridge `hduratio`; DERIVED `InGod c`
  (P15). The demonstratio's A1'/1p21/1p28/2p9c/2p11c route is inside the
  bridge (`prop_211c` mechanised, NOT called — L5). New field
  `cognitioDurationis`. *admodum* (degree) not carried.
- **2p31** — `prop_231_durationisRerumSingulariumInadaequata`:
  **PACKAGING+CONSUMES** (dual label). CONSUMES
  `prop_230_durationisCorporisInadaequata` (real call, *in præcedenti
  propositione demonstravimus*), its universal conclusion passed into the
  §5 bridge `hcommunis` (the *communi rerum singularium proprietate*
  transfer from 1p28's regress); DERIVED `InGod x` (P15). `prop_28_regress`
  not called (L5). No new field. Corollary 2p31c deferred.
- **2p33** — `prop_233_nihilPositivumFalsitatis`: **PACKAGING+CONSUMES**
  (dual label). The reductio: `formaFalsitatis e` + `Idea e` ⇒ `InGod e`
  (CONSUMES `prop_15_omneInDeo`, *per propositionem 15 partis I*) ⇒
  `Vera e` via the `hveritas` bridge (the same shape `prop_232` prices;
  agreement DERIVED from A45), contradicting the §5 bridge `hcontra`.
  CROSS-REFERENCE: 2p32 is cited (*per propositionem præcedentem*);
  `prop_232_omnesIdeaeVerae` is NOT called (it needs `refertur i g`, which
  2p33 does not supply) — the same `hveritas` bridge is re-priced at
  prop_232's shape and `InGod` scope. New field `formaFalsitatis`.
- **2p34** — `prop_234_omnisIdeaAdequataVera`: **PACKAGING+CONSUMES**
  (dual label). CONSUMES `prop_232_omnesIdeaeVerae` (real call, *per
  propositionem 32 hujus*); the 2p11c step is priced as `hadeqRefertur`
  (`IdeaAdequata i → refertur i (god hexists)`). **§5-DISCHARGE**: the
  `hrefertur` bridge is discharged from `prop_15_omneInDeo` under
  `[Pars1Axioms Thing]` and removed from the signature (see the
  discharge-experiment subsection below); remaining bridges `hveritas`,
  `hadeqRefertur`. This is the step the
  `Vera` field doc / GAP-34 recorded as unmechanised — now mechanised as
  the priced reference + prop_232's A45-derived agreement, NOT as a
  register tie between `Vera` and `IdeaAdequata`. *absoluta sive adæquata
  et perfecta* is one apposition; `Perfectio` not conjoined (would be
  inert, L3). Strength: `[Pars2World] [Pars1Axioms] [Pars2Comprehension]`
  (as 2p32 — no causal layer; Pars1Axioms only for the discharged
  `hrefertur` via P15).
- **2p35** — `prop_235_falsitasInPrivatione`: **PACKAGING** (near-trivial,
  rule 8), one §5 bridge `hprivatio` stating `Falsa i ↔ ¬ IdeaAdequata i`.
  CROSS-REFERENCE: 2p33 cited, `prop_233` NOT called (its conclusion does
  not entail the equivalence; no tie between `formaFalsitatis` and
  `Falsa`). *mentes non corpora errare* and *ignorare ≠ errare* not
  carried. *mutilatæ* folded. New field `Falsa`. Strength:
  `[Pars2World]` only. Scholium row 2p35n deferred.
- **2p36** — `prop_236_ideaeInadaequataeEademNecessitate`:
  **PACKAGING+CONSUMES** (dual label). CONSUMES `prop_15_omneInDeo` and
  `prop_29_allDeterminedByDivineNature` (real calls: the P29 route is
  2p36's *eadem necessitate*, A27); PRICED `hveritas` (same shape as
  prop_232's) plus prop_29's `hbridge`. CROSS-REFERENCE: 2p32, 2p7c,
  2p6c, 2p24, 2p28 all cited; none called (2p32 needs `refertur i g`;
  2p7c/2p6c are deferred rows; `prop_228` needs `refertur i m`). The
  *eadem necessitate … ac* comparison is read as the uniform universal
  (no adequacy condition in any premise); a two-place comparator or an
  adequacy-disjunction is NOT encoded (no comparator vocabulary; inert
  branches, L3), and the register's necessity is uniform anyway (A27 via
  prop_29). *inadæquatæ et confusæ* not conjoined (L7, disclosed). No new
  field.
- **2p37** — `prop_237_communeNonConstituitEssentiam`: **PACKAGING**
  (near-trivial, rule 8), one §5 bridge `hD2` (the D2 step turned to the
  conflict with the hypothesis); DERIVED `InGod A` (P15). D2 cited; the
  register's `pertinetEssentiae` carries no dependency content, so the
  citation is priced. Lemma 2's subject term is `communeOmnibusPartiToti`
  (2p38's field); the lemma's own derivation is GAP-41's family. No new
  field.
- **2p42** — `prop_242_kindsVerumAFalso`: **PACKAGING+CONSUMES** (dual
  label). CONSUMES `prop_241_kindsFalsityVerity` (real call, the *per II
  scholium propositionis 40 hujus* classification); PRICED `hdocent` and
  `hprimi`; the *et non primi* limb is DERIVED (`¬ cognitioPrimiGeneris x`
  from 2p41's classification + the two bridges). 2p40s2 quoted (row
  2p40n2). New field `distinguitVerumAFalso`. **Latin note**: the brief
  for this batch quoted 2p42 as *"Secundum et tertium cognitionis genus
  non ex eo oriri potest quod primum"*; `texts/ethica2_la.txt` reads
  *Secundi et tertii et non primi generis cognitio docet nos verum a falso
  distinguere* — the source incipit is carried verbatim and the theorem
  encodes that sentence (L7).

**Vocabulary (L4).** Five new `Pars2World` fields, every one unconstrained
vocabulary with a verbatim Latin anchor, an `ont2-*` row, and a
reconciliation paragraph naming the existing counterparts it is distinct
from: `confusa` (2p28/2p35/2p36 — distinct from `IdeaAdequata`,
`intrinsecasVeraeIdeae`, `Vera`/`Falsa`, the kind predicates),
`Falsa` (2p33/2p35 — distinct from `Vera`, no tie),
`formaFalsitatis` (2p33/2p35 — distinct from `Falsa`, `ModusCogitandi`),
`cognitioDurationis` (2p30/2p31 — distinct from `duratioIndefinita` (D5),
`cognitioEssentiaeDei`, the kinds, `distinguitVerumAFalso`),
`distinguitVerumAFalso` (2p42 — distinct from `Vera`/`Falsa`, the kinds,
Pars IV/V's `intelligit`). No field is hoisted, no field is renamed; the
thirteen existing `Pars2World`-instantiating worlds each gained an
explicit `:= False` line for the five (0 widened from `False`, 0 widened
from an inhabited graph, 0 narrowed).

**Witness (L2).** `Ethica/Pars2/Models/CloseWitness.lean` on the
thirteen-element `Cw` (the `GapFillWitness` `Gw` shape adjusted).
`ideaOf i x := i = idOfC x`, `Idea x := x ≠ body`; A46 holds by
`h₁.trans h₂.symm`, A45 by `Iff.rfl`. `intrinsecasVeraeIdeae x := x = iBody`
— `iBody` is the ONE adequate idea, every other idea inadequate (the
two-sort world 2p35's equivalence and 2p42's bridges need). `Vera x :=
x ≠ body`, `Falsa x := x ≠ body ∧ x ≠ iBody`, `confusa x := x ≠ body ∧
x ≠ iBody`, `formaFalsitatis x := x = body` (body is NOT an `Idea` — the
L2 non-vacuity-outside-the-premise's-sort case: `formaFalsitatis_nonIdea`),
`cognitioDurationis i x := i = iAff1 ∧ (x = body ∨ x = ext)`,
`distinguitVerumAFalso x := x = iBody`, `refertur x y := (x = iAff1 ∧ y =
mind) ∨ (x = iBody ∧ y = god)` (the two pairs 2p28 and 2p34 need),
`communeOmnibusPartiToti x := x = ext`, `cognitioSecundiGeneris x := x =
iBody`. **Exact delta**: 5 new field graphs, all inhabited; 0 widened
from `False`, 0 widened from an inhabited graph, 0 narrowed across the
thirteen other worlds. Non-vacuity outside the premise's sort: `formaFalsitatis`
inhabited only at `body` (not an `Idea`); `involvitCognitionemAdequatam`
inhabited only at `(mind, god)`; `pertinetEssentiae` only at `(iBody, mind)`
— outside the `ext`-pair 2p37 negates. All ten theorems fire
(`witness_228`, `witness_229`, `witness_230`, `witness_231`,
`witness_233`, `witness_234`, `witness_235`, `witness_236`,
`witness_237`, `witness_242`) and the full stack holds
(`witness_fullStackC`). Disclosed limit: `Vera` and `Falsa` are
independent unconstrained fields, so on `Cw` an inadequate idea is both
`Vera` and `Falsa` — the register states no complementarity (that tie is
what 2p34/2p35's bridges price).

**L11 (name vs conclusion).** Flags at every theorem and row: 2p28's name
states the confusion, the conclusion conjoins it with `¬ IdeaAdequata`;
2p29's name states the non-involvement, the conclusion is that negated
relation at `(j, m)`; 2p30/2p31's names state the inadequacy, the
conclusions are the universal inadequacy claim (plus derived `InGod`);
2p33's name states the non-positivity, the conclusion is the refuted
existential over the idea-mode sort; 2p34's name states the adequacy →
truth claim, the conclusion is `Vera i`; 2p35's name states falsity =
privation, the conclusion is the priced equivalence; 2p36's name states
the same-necessity claim, the conclusion conjoins four limbs for an
arbitrary idea; 2p37's name states the essence claim, the conclusion
conjoins derived `InGod` with the universal negation; 2p42's name states
the kind-to-distinguishing claim, the conclusion is
`distinguitVerumAFalso x ∧ ¬ cognitioPrimiGeneris x`.

**Stale statements updated.** GAP-18's M3 note (iv) said 2p28 "is not
mechanised: nothing to re-attempt there" and (vi) said 2p36 "is not
mechanised: no row, nothing to re-attempt" — both now have rows and
theorems (2p28 is the *ad humanam mentem* occurrence of `refertur`, now
`prop_228`'s premise; 2p36 is `prop_236`). GAP-66's closing note ("2p28,
2p29–2p31, 2p33–2p37 and 2p42 remain for the next batch and are NOT
claimed here") is superseded by this section. The `Vera` field doc's
"2p34/2p35 are not mechanised" and `ont2-Vera`'s note are corrected with
a dated note on the row (2p34/2p35 are now mechanised as priced
bridges; `Vera` is still not tied to `IdeaAdequata` or `Falsa`).

**Gates.** `lake build`; sorry-grep empty; `scripts/axiom_audit.sh
--check` (621 theorems, all within the whitelist); `scripts/gen_coverage.py
--check` (1339 rows; 1154 lean refs; 1984 incipits; 621/621 theorems;
20 defs + 44 axiom fields); `scripts/relation_inventory.py` (428 declared
fields, 0 holes). Registry 1270 → 1339 rows (10 propositions, 5 deferred,
5 vocabulary, 49 model rows); theorems 563 → 621 (48 in
`CloseWitness.lean`, 10 in `Propositions.lean`). Rows 2p28–2p31 /
2p33–2p37 / 2p42 status `partial` (the §5 bridges named at each row).
Part II now has all 49 propositions mechanised.


### §5-discharge experiment — the P2p33–P2p36 falsity cluster (D48)

**Question asked.** For each of the four propositions' §5 bridges, can the
bridge's statement be proved from the existing declared vocabulary, the
declared axioms (`Pars1Axioms`, `Pars2Axioms`, `Pars2Comprehension`,
`CausalAxioms`) and earlier theorems only — no new axioms, no new §5
hypotheses? (A bridge occurrence on `hexists : ∃ g, IsGod g` is the
standing 1p11 existence hypothesis threaded everywhere, not a GAP-67
bridge; it is unchanged.)

**Bridge inventory (8 occurrences, 6 distinct shapes).**

| prop | bridge (as declared) | status |
|------|----------------------|--------|
| 2p33 | `hveritas : Idea i → InGod hexists i → agreement → Vera i` | NOT provable |
| 2p33 | `hcontra : Idea e → formaFalsitatis e → ¬ Vera e` | NOT provable |
| 2p34 | `hrefertur : IsGod g → refertur i g → InGod hexists i` | **DISCHARGED** |
| 2p34 | `hveritas` (same shape) | NOT provable |
| 2p34 | `hadeqRefertur : Idea i → IdeaAdequata i → refertur i (god hexists)` | NOT provable |
| 2p35 | `hprivatio : Idea i → (Falsa i ↔ ¬ IdeaAdequata i)` | NOT provable |
| 2p36 | `hveritas` (same shape) | NOT provable |
| 2p36 | `hbridge : sequiturAbsolutaNatura x → Cause (god hexists) x` (prop_29's own bridge) | NOT provable |

**The one discharge — `hrefertur` (2p34).** Its conclusion
`InGod hexists i` is not tied to `refertur`; rather it is unconditional:
`prop_15_omneInDeo` (`Ethica/Pars1/Propositions2.lean`, stated at
`[EthicaWorld Thing] [Pars1Axioms Thing]`) proves `∀ x, InGod hexists x`.
So the bridge is `fun _ _ _ _ => prop_15_omneInDeo hexists _`: proved
inline and removed from `prop_234`'s signature. **Cost disclosed**:
`[Pars1Axioms Thing]` is added to the section (`CausalAxioms` is still
not needed); the theorem is therefore no longer stated at bare
`[Pars2World Thing]`. This is a restriction of the theorem's class
context (the price of calling P15), not a new axiom, field, or register
tie; flagged for the owner as the exact trade made. The same discharge is
available for `prop_232_omnesIdeaeVerae`'s `hrefertur` under
`[Pars1Axioms Thing]`; prop_232 is OUTSIDE this cluster and left
unchanged (its witness and GAP-18 M3 note still describe it).

**Obstructions (not faked; no axiom added).** Every remaining bridge's
conclusion head is an **unconstrained primitive** of the declared worlds,
and no earlier theorem or axiom class constrains it:

- `hveritas` (2p33, 2p34, 2p36): `Vera : Thing → Prop` is a `Pars2World`
  field with no constraint ("vocabulary, no constraint", Ontology doc).
  A45 ties only `objContinetur` and `ideaOf`; `IdeaAdequata` unfolds to
  `Idea ∧ intrinsecasVeraeIdeae`, also unconstrained. No theorem in
  Pars I–II concludes `Vera i` except through this bridge. **Genuine
  missing register link** — a truth-predicate tie
  (`InGod + agreement → Vera`, or `truth` defined from agreement), not a
  GAP-47 degree and not a GAP-33 modal claim. Minimal candidate (owner
  decision, NOT adopted): a Section III axiom field
  `ax_veritas_of_inGod_agreement` (the §6 promotion of this exact
  bridge; A-candidate). Note the bridge's `InGod` scope is what keeps
  A45's universal agreement from making every idea true.
- `hcontra` (2p33): `formaFalsitatis : Thing → Prop` and `Vera` are both
  unconstrained `Pars2World` fields; no register statement relates them
  (disclosed in both field docs). A45 is irrelevant (it concerns
  `objContinetur`/`ideaOf`). **Genuine missing register link**; minimal
  candidate (owner decision, NOT adopted): `formaFalsitatis e → ¬ Vera e`
  as a register tie (A-candidate). Even `hprivatio`-style ties do not
  yield it without a `formaFalsitatis`/`Falsa` link, which prose already
  disclaims.
- `hadeqRefertur` (2p34): `refertur : Thing → Thing → Prop` is an
  unconstrained base-layer `EthicaWorld` field (D24: deliberately not a
  `def` over `InGod`). No theorem concludes `refertur i g`; only
  premises use it (`prop_228`, `prop_232`, `prop_234`). The 2p11c
  *in Deo quatenus mentis essentiam constituit* would need the quatenus
  respect (GAP-18(b), a third parameter the binary relation lacks), or a
  new tie (e.g. `IdeaAdequata i → refertur i (god hexists)`). **Genuine
  missing register link**, distinct from GAP-18(b)'s respect only in
  not needing its full machinery; minimal candidate (owner decision,
  NOT adopted): an `IdeaAdequata → refertur` register tie or a definition
  of the reference for adequate ideas.
- `hprivatio` (2p35): `Falsa : Thing → Prop` is an unconstrained
  `Pars2World` field and `IdeaAdequata` unfolds to `Idea ∧
  intrinsecasVeraeIdeae` with `intrinsecasVeraeIdeae` unconstrained; the
  Ontology doc's own reconciliation says identifying `Falsa` with
  `¬ IdeaAdequata` "would assert 2p35 by abbreviation" and refused it.
  **Genuine missing register link** — no definitional derivation exists;
  minimal candidate (owner decision, NOT adopted): the equivalence as a
  register tie/axiom (the §6 promotion of this bridge; A-candidate), or
  defining `Falsa` from `IdeaAdequata` (which would make 2p35 true by
  abbreviation — the option the register already rejected, disclosed).
- `hbridge` (2p36): this is `prop_29_allDeterminedByDivineNature`'s own
  bridge (GAP-21 family), not a new 2p36 bridge. `sequiturAbsolutaNatura`
  is constrained only in the direction `caditIntellectumInfinitum x →
  sequiturAbsolutaNatura x` (A27), and `Cause` is constrained only by
  `Cause c e → intelligibleThrough e c` (ax4); nothing forces
  `sequiturAbsolutaNatura → Cause (god hexists)`. `prop_25` and
  `prop_29` take the same `hbridge`. **Missing register link (GAP-21)**,
  not GAP-47/GAP-33; minimal candidate (owner decision, NOT adopted):
  the GAP-21 identification `sequiturAbsolutaNatura x → Cause (god
  hexists) x` as a Section III field (already tracked as a candidate in
  GAP-21/the auxiliary-axiom register path).

**Conclusion of the experiment.** 1 of 6 distinct bridge shapes
(`hrefertur`, 1 of 8 occurrences) discharged; the four theorems remain
**partial** (2p34 still carries `hveritas` + `hadeqRefertur`; 2p33 two
bridges; 2p35 one; 2p36 two). No theorem added by the experiment and no registry row
added by it (the tree's live totals are 622 theorems / 1340 rows, which
include the whole-Ethica witness's `ethica_fullStack` and `cmAll_fullStack`
landed in the same shared checkout), no new field or axiom. The
obstructions are uniformly *missing register links over unconstrained
primitives*, not degree (GAP-47) or modality (GAP-33) shortfalls — so a
future discharge attempt on this cluster needs an owner ruling on
promoting a tie (or defining a predicate), not a lemma-proving effort.

---

## GAP-68 — NOTE (not a gap): whole-Ethica consistency witness

**Location**: `Ethica/Models/EthicaWitness.lean`,
`ethica_fullStack` (registered `cmAll_fullStack`, bucket `model`/`pars: 0`).

**Issue (answered, not a gap)**: whether the five Parts' axiom stacks are
jointly satisfiable on ONE world. Before this file the answer was not
exhibited: the Pars II witnesses carry the Pars I/II stack without a Pars
III–V World layer, and the Pars V witness `P5w` carries the World chain with
`Pars5Axioms` only (its widened `eternal` falsifies
`Pars1Axioms.ax_eternal_iff_involvesExistence`).

**Result (kernel-checked)**: the 7-element finite type `Ew` (the `Pw`
universe re-instated on a fresh type) satisfies the full World chain
(`EthicaWorld` → `Pars2World` → `Pars3World` → `Pars4World` → `Pars5World`)
and all eight classes jointly: `Pars1Axioms ∧ CausalAxioms ∧ Pars2Axioms ∧
Pars2Comprehension ∧ Pars2Individuation ∧ Pars2Postulata ∧ Pars4Axioms ∧
Pars5Axioms`. No contradiction between any two Parts' axiom classes was
found.

**Disclosures (L2/L2b)**: the Pars I/II layer is the `Pw` graph profile (the
`Pars2Axioms` fields A1', A2', A3' and A5' are vacuous there, only A4' is
non-vacuous; `Pars2Individuation` is trivially functional because `ideaOf` is
constant). The Pars III/IV/V layers are near-minimal: `Pars3World` 94 of 96
fields `False`, `Pars4World` 150 of 152, `Pars5World` 86 of 92; the inhabited
ones are `destruit`/`inEodemSubjecto` (Pars III), `potentior`/`contrarius`
(Pars IV) and `actio`/`mutatioFieri`/`desinuntContrariaeEsse`/`effectus`/
`essentiaPerCausaeEssentiamExplicatur`/`effectusPotentiaDefiniturPotentiaCausae`
(Pars V). `Pars2Postulata` all six fire non-vacuously; `Pars4Axioms` fires for
every singular thing via the `nextE` cycle; `Pars5Axioms` fire at
`(body, fluid)`. This is a SATISFIABILITY certificate for the axiom stacks,
not a model of the propositions: no Part I–V proposition is fired on `Ew`, and
the existing Part-by-Part witnesses remain the non-vacuity record.

**Excluded**: the modal layer (`ModalEthicaWorld`/`ModalEthicaAxioms` in
`Ethica/Pars1/ModalForm.lean`) — a separate sealed experiment over a
world-indexed universe — is NOT folded in. `StatedAxioms` (the demotion-bench
register) is not instantiated.

**Status**: ✅ closed as a note. Registry 1339 → 1340; theorems 621 → 622.

---

## GAP-69 — NOTE (not a gap): suspected same-stem vocabulary duplicates flagged (owner decision)

**Location**: `docs/vocabulary-audit.md`; rows `ont2-confusa` /
`ont3-ideaConfusa` and `ont2-Falsa` / `ont4-ideaFalsa`.

**Issue**: Two same-stem pairs have identical Lean signatures
(`Thing → Prop`) and identical English glosses, differing only in
anchor/consumer:

- `confusa` (`Ethica.Pars2.confusa`, 2p28/2p35/2p36) vs `ideaConfusa`
  (`Ethica.Pars3.ideaConfusa`, 3d affectuum generalis definitio). Both
  mean "is a confused idea"; `Pars3World` inherits `confusa` from
  `Pars2World`, so both are in scope together at Pars III.
- `Falsa` (`Ethica.Pars2.Falsa`, 2p33/2p35) vs `ideaFalsa`
  (`Ethica.Pars4.ideaFalsa`, 4p1). Both mean "is a false idea";
  `Pars4World` inherits `Falsa`, so both are in scope together at Pars IV.

No register statement ties either pair; the separation is anchor/consumer
only (`prop_228`/`AffectusGeneralis`; `prop_235`/`prop_41`).

**Status**: open owner decision — flagged, NOT merged/renamed (merging
would change theorem statements). Reconciliation/flag lines were added
to both field docs and both registry rows of each pair; no new field,
row, theorem, or axiom was added. Also recorded in the same audit:
`Eternal` is a def-over-field abbreviation of `eternal` and row `1d8`
wording was corrected (no new row); `Contingens` is an exact-name
collision across `Ethica.Pars4` and `Ethica.Pars1.Modal` with distinct
namespaces/layers (reconciled, not renamed).

---


## GAP-70 — §5-discharge sweep across the 248 partial theorems (D50)

**Question.** For every §5 bridge hypothesis on the 248 partial
proposition rows, can its conclusion be proved from the declared
axioms, definitions and earlier theorems without adding any axiom,
field or §5 hypothesis?

**Inventory (final, after the D7 revert below).** 478 bridge
hypothesis occurrences across 232 of the 248 partial proposition rows
(16 rows carry no bridge hypothesis; premises such as `¬ ∃ s,
Attribute x s` are not bridges). The sweep found 7 bridge occurrences
(5 distinct shapes) provable/redundant from existing declarations; 4
occurrences (4 shapes) are discharged at HEAD, one shape (3
occurrences) was reverted on review (D7), 2 occurrences (1 shape) are
provable only by adding `[Pars1Axioms Thing]` and are left with the
witness obstruction below, and the remaining 469 occurrences (347
shapes) are genuine missing register links over unconstrained
primitives and stay priced. 475 occurrences remain priced at HEAD.

**Discharged (4 occurrences, 4 shapes at HEAD).**

- **Reverted on review — Pars I causal coverage, `hdetcover`** (3
  occurrences: `prop_26_determinedByGod` 1p26,
  `prop_26_notSelfDetermining` 1p26b,
  `prop_27_noUndeterminedEffect` 1p27). The sweep proved it inline
  from `CausalAxioms.ax_inGod_under_infinite_intellect` +
  `prop_15_omneInDeo` (under the section's `[CausalAxioms Thing]`),
  no context cost — but the discharge overrode **owner decision D7**
  ("keep the antecedent-priced form; no proof rewrites"), so it is
  **reverted** (see GAP-31's sweep note). The proof is available if
  the owner re-rules.
- **Pars II `hrefertur` on 2p32** (1): `prop_232_omnesIdeaeVerae`
  proves `InGod hexists i` from `prop_15_omneInDeo`; bridge removed.
  Context cost: `[Pars1Axioms Thing]` added to the `prop_232` section
  (no causal layer); `g`/`hg`/`href` remain underscore-marked textual
  premises; `prop_234`'s call and `witness_232` drop the old proof
  argument (the shape lemma `hreferturHolds` stays). `hveritas` stays
  priced.
- **Pars II redundant converse — `hideaordConv` on 2p7** (1):
  `prop_27_parallelism` already assumes `hcause : Cause c e`, the
  bridge's consequent at its used `(c,e)`; forward direction is
  `fun _ => hcause`. No context cost; `ParallelismBench` drops the
  argument and keeps `hideaordConvB` as a shape lemma. `hideaord`
  (GAP-39) stays priced.
- **Pars III tautological bridges** (2): `hconstantius` on
  `prop_331_constantiaFluctuatio` (3p31) and `haugetur` on
  `prop_343_odiumReciprocoAmore` (3p43) each repeat a premise already
  assumed (`hamor` / `hodium`); removed from the signatures, first
  conjunct supplied by the premise. No context cost;
  `ImitatioWitness.witness_343` drops the argument; `hfluctuatio` and
  `hreflexio` stay priced.

**Provable but left (2 occurrences, 1 shape).** `prop_522` and
`prop_523`'s `hinDeo` (`∀ i, Idea i → InGod ⟨g, hg⟩ i`) follows from
`prop_15_omneInDeo` under `[Pars1Axioms Thing]`, but the only Part V
witness `P5w` (Pars5/Models/Witness.lean) does not carry `Pars1Axioms`
and cannot without a model change: its widened `eternal` (trueW,
mindW) falsifies `ax_eternal_iff_involvesExistence` against its
`involvesExistence = godW` (D49 records this). (`Homo = mindW` does
NOT clash with `ax21_hominisEssentiaNonInvolvitExistentiam`: A21 is
`Homo x → ¬ involvesExistence x` and P5w's `involvesExistence` is
godW-only, so A21 holds there; the `eternal` clash above is the real
obstruction.) Discharging these two would force a
witness-model widening/change beyond the sweep's no-new-field scope,
so they stay priced (obstruction = witness model, not missing
register link).

**Obstructions (469 occurrences, 347 shapes; not faked, no axiom
added).** Every remaining bridge's conclusion head is an
unconstrained primitive of the relevant World class, or a negated
existential / missing register tie over such primitives, and no
axiom field or earlier theorem constrains it in the needed direction.
Representative classes: `Vera`/`formaFalsitatis`/`Falsa` (GAP-67
truth/falsity cluster), `refertur` (`hadeqRefertur`, 2p34),
`sequiturAbsolutaNatura → Cause (god hexists)` (GAP-21 `hbridge`),
`tempusIndefinitumInvolvit`/`intensior`/`frequentiorSeuSaepiusViget`
and other unconstrained Pars III–V fields, `hideaform` (GAP-38),
`hconstituiturIdea`/`hmindobject`/`hmindpercipit` (GAP-40),
`hcommAdequata` (GAP-39), `hprivatio` (2p35), and the Pars IV/V
bridge families (GAP-57/GAP-60/GAP-65). None is a GAP-47 degree or
GAP-33 modality claim unless already recorded at its own gap.

**Status**: sweep recorded; rows touched stay `partial` on their
remaining bridges. Registry rows 1p26/1p26b/1p27 KEEP GAP-31 (D7
revert); small note updates at 2p32, 2p7, 3p31, 3p43; no new
theorem/axiom/field. 4 discharges at HEAD; 475 bridge occurrences
remain priced.
Theorems 622, registry rows 1340 unchanged; gates green.

/-
  Spinoza, *Ethica* Pars I — Causation layer.

  This module promotes A4 from its `True` placeholder in
  `Axioms.lean` to substantive form, by introducing the primitive
  relation `Cause : Thing → Thing → Prop` and an "intelligibility
  through" relation `intelligibleThrough`.

  A3 — Spinoza's *ontological-necessitation* axiom — is left as a
  placeholder at this layer (see GAP-7 in `docs/gaps.md`); its proper
  modal form ("∀ world, cause exists → effect exists") awaits the
  modal layer.

  -- P16 vocabulary (first step of GAP-17's resolution path) ---------
  Two further primitives live here, NOT in `Ontology2.lean`:
  `sequiturAbsolutaNatura x` ("x follows from the absolute nature of
  God / of an attribute" — P16, P21, the P28 scholium) and
  `caditIntellectumInfinitum x` ("x can fall within the sphere of an
  infinite intellect" — P16's gloss). Both are class fields of
  `CausalWorld`, i.e. *vocabulary, not axioms*; the one substantive
  constraint (A27, Prop. XVI's content) is a `CausalAxioms` field
  catalogued in `docs/auxiliary_axioms.md` §III. GAP-17's shell
  refinement landed alongside P21–P23: the mediate-side counterpart
  `sequiturModificato` (P22's "quatenus modificatum est") joined the
  `CausalWorld` fields, and both infinite-mode shells in
  `Ontology2.lean` now refine per the resolution path
  (`ImmediateInfiniteMode := Mode ∧ sequiturAbsolutaNatura`,
  `MediateInfiniteMode := Mode ∧ sequiturModificato`).

  A5 (substantive form) is restricted to *substances* below. Without
  this restriction, the Della Rocca closure of GAP-2 (which makes
  `sameNature` derived from `Attribute`, hence substance-only) would
  collectively force `¬ Cause m₁ m₂` for any pair of modes — wiping
  out the finite-mode causation Pars II–V depend on. Restricting A5
  to substances is the soundness fix that avoids this.

  Latin (recap):
    A3. Ex data causa determinata necessario sequitur effectus, et
        contra, si nulla detur determinata causa, impossibile est ut
        effectus sequatur.
    A4. Effectus cognitio a cognitione causae dependet et eandem
        involvit.
    A5. Quae nihil commune cum se invicem habent, etiam per se
        invicem intelligi non possunt, sive conceptus unius alterius
        conceptum non involvit.

  Reading: Spinoza's epistemology is causal-rationalist. To know an
  effect *just is* to know it through its cause; to be intelligible
  through `y` is to stand in a conceptual dependency on `y`. Prop. III
  ("things with nothing in common cannot be cause of each other")
  drops out of A4 + A5(restricted) once both are stated substantively.
-/
import Ethica.Pars1.Definitions
import Ethica.Pars1.Axioms

namespace Ethica.Pars1

universe u

/-- The causal layer extends `EthicaWorld` with the primitives needed
    to give A4-A5 substantive content. We keep this separate from
    `EthicaWorld` so the bare definitional layer stays minimal. -/
class CausalWorld (Thing : Type u) extends EthicaWorld Thing where
  /-- `Cause c e` reads "c is a (determinate) cause of e". -/
  Cause : Thing → Thing → Prop
  /-- `intelligibleThrough x y` : `x` is conceived / understood
      through `y`. The Latin "per … intelligi" / "conceptus … involvit"
      cluster. A4 and A5 both turn on this relation. -/
  intelligibleThrough : Thing → Thing → Prop
  /-- `sequiturAbsolutaNatura x` : "x follows from the absolute
      nature of God / of an attribute of God" — the *ex absoluta
      natura sequitur* relation of Prop. XVI, P21 and the P28
      scholium ("ea quæ ex absoluta ejus natura necessario sequuntur").
      A primitive field of `CausalWorld` per GAP-17's resolution path:
      vocabulary, not an axiom. The single substantive constraint on
      it is A27 (`ax_exNecessitateDivinae` in `CausalAxioms`, the
      content of Prop. XVI). The mediate-mode counterpart
      `sequiturModificato` (below) and the shell refinement
      (`ImmediateInfiniteMode := Mode ∧ sequiturAbsolutaNatura`,
      `Ontology2.lean`) landed alongside P21–P23. -/
  sequiturAbsolutaNatura : Thing → Prop
  /-- `caditIntellectumInfinitum x` : "x can fall within the sphere
      of an infinite intellect" — Prop. XVI's own gloss
      ("omnia quæ sub intellectum infinitum cadere possunt").
      Separated from `sequiturAbsolutaNatura` because Spinoza's
      statement asserts an implication between the two, not an
      identity: the content of Prop. XVI is exactly A27's
      `caditIntellectumInfinitum x → sequiturAbsolutaNatura x`.
      Collapsing the two primitives would make Prop. XVI empty. -/
  caditIntellectumInfinitum : Thing → Prop
  /-- `sequiturModificato x` : "x follows from an attribute of God
      *as modified*" — Prop. XXII's "ex aliquo Dei attributo quatenus
      modificatum est" and the P28 scholium's mediate side ("alia
      mediantibus his primis"). The mediate-side counterpart of
      `sequiturAbsolutaNatura`; second step of GAP-17's resolution
      path, introduced alongside P21–P23 so both infinite-mode shells
      in `Ontology2.lean` could refine.

      Vocabulary, not an axiom — like `sequiturAbsolutaNatura`, no
      substantive constraint is committed on it (P22's content claim
      is §5-hypothesised in `Propositions3.lean`; see GAP-27/28).
      Two flattening caveats, both belonging to the parameterised
      refinement (GAP-18's resolution path):
      (i) *unary over things* — the attribute the modification
      modifies ("aliquo Dei attributo") is an implicit existential;
      (ii) the modifying modification's own necessary-and-infinite
      existence (P22's "tali modificatione quæ et necessario et
      infinita per idem existit") is part of the primitive's intended
      reading, not enforced by the type — the primitive abstracts
      over which modification is at work (it must also serve P28's
      *finite*-modification side later, where the condition differs). -/
  sequiturModificato : Thing → Prop
  /-- `causeOfEssence c x` : "c is the cause of the *essence* of x"
      — Prop. XXV's second half (*"Deus non tantum est causa
      efficiens rerum existentiæ sed etiam essentiæ"*). A third
      `CausalWorld`-layer vocabulary field per GAP-30's resolution
      path (alongside the sequitur pair): **vocabulary, not an
      axiom** — no substantive constraint is committed on it;
      P25's essence-half content is §5-hypothesised
      (`prop_25`'s `hessbridge`, `prop_25_essenceCause`'s `hA4ess`,
      both in `Propositions4.lean`).

      Two flattening caveats, both belonging to GAP-30's machinery
      note (the order-of-essences vs order-of-existences
      distinction, same family as GAP-21's
      order-of-reasons/order-of-causes bridge):
      (i) *no essence-objects* — essences are not Things in the
      universe, so the predicate carries the *mode-of-causation*
      reading over the same thing-pair: `c` causes `x`'s essence,
      as distinct from `c` causing `x`'s existence (`Cause c x`).
      It is deliberately NOT defined as `Cause c x` — collapsing
      the two readings would erase the distinction P24/P25 turn on;
      (ii) *efficient-cause flavour is intended reading, not
      type-enforced* — P25's statement says *causa efficiens …
      essentiæ*; whether the essence-side "causation" is efficient
      in the same sense as the existence-side is precisely the
      interpretive commitment GAP-30 prices. -/
  causeOfEssence : Thing → Thing → Prop
  /-- `finitaDeterminateExistens x` : "x is finite and has a
      determinate existence" — P28's antecedent cluster ("quæ finita
      est et determinatam habet existentiam"). A fourth
      `CausalWorld`-layer vocabulary field (alongside the sequitur
      pair and `causeOfEssence`): **vocabulary, not an axiom** — no
      substantive constraint is committed on it; P28's content is
      §5-hypothesised (GAP-32).

      Two flattening caveats, both belonging to existing gap
      families:
      (i) *finiteness-in-its-kind is unrelativised* — Def. II's
      `finitumInSuoGenere` is substance-only under the GAP-2 closure
      (`sameNature` derived from `Attribute`), so its negation is
      vacuously true of every mode (GAP-26): P28's antecedent
      therefore gets its own unconstrained field rather than a
      vacuous reading. The `hasAttribute`-relativised finiteness
      reading is the GAP-26 family's resolution path.
      (ii) *determinate existence vs duration* — "determinatam habet
      existentiam" carries an existence-status flavour the base
      layer cannot express (duration is Pars II territory, the
      GAP-25 family). -/
  finitaDeterminateExistens : Thing → Prop
  /-- `sequiturModificationeFinita x y` : "x follows from an
      attribute of God as modified by the finite modification y" —
      P28's "a Deo vel aliquo ejus attributo quatenus modificatum est
      modificatione quæ finita est et determinatam habet
      existentiam". A fifth `CausalWorld` field, the
      *finite*-modification side of the follows-from family:
      **vocabulary, not an axiom** (P28's route is §5-hypothesised,
      GAP-32).

      Why a separate field rather than `sequiturModificato`: that
      primitive is the P22 reading — its modifying modification's
      necessary-and-infinite existence is part of the intended
      reading (see `sequiturModificato`'s field doc), and under the
      §5 persistence hypothesis `hpersistMed` (GAP-27) it implies
      `involvesExistence`, which P24 denies of every mode
      (`prop_28_excludes`, `Propositions5.lean`). Sharing the
      primitive would block P28's finite modes with P21/P22's own
      machinery. This resolves the `sequiturModificato` field doc's
      "must also serve P28's *finite*-modification side later, where
      the condition differs" caveat by *not* serving it from the same
      primitive. Two flattening caveats, same family as
      `sequiturModificato`:
      (i) *the modified attribute is an implicit existential*;
      (ii) *y's finiteness is intended reading, not type-enforced* —
      the demonstratio's own identification "hæc causa sive hic
      modus" (the finite modification IS the finite cause-mode) is
      priced as the §5 route hypothesis `hfinroute` in
      `Propositions5.lean` (GAP-32, A40-candidate). -/
  sequiturModificationeFinita : Thing → Thing → Prop

variable {Thing : Type u} [CausalWorld Thing]
open EthicaWorld CausalWorld

/-- Substantive axiomatic backbone for the causal layer.

    `CausalAxioms` extends `Pars1Axioms`: any `EthicaWorld` committed
    to Spinoza's causal-epistemic axioms must also satisfy the
    base-layer axioms. This avoids forcing downstream theorems to
    juggle two typeclass instances.

    Only `ax4_effectIntelligibleThroughCause` is carried as a field:
    a separate `ax3_causeGroundsIntelligibility` field would have a
    *literally identical* signature, so it is omitted. A3's
    ontological-necessitation content (distinct from A4's epistemic
    content) is tracked as GAP-7 and awaits the modal layer. -/
class CausalAxioms (Thing : Type u) [CausalWorld Thing]
    extends Pars1Axioms Thing : Prop where
  /-- A4 (substantive): knowledge of an effect involves knowledge of
      its cause. The mechanised form: if `c` causes `e`, then any
      account of `e` runs through `c` — i.e. `e` is intelligible
      through `c`. -/
  ax4_effectIntelligibleThroughCause :
    ∀ c e : Thing, Cause c e → intelligibleThrough e c

  /-- A5 (substantive, causal form, *substance-restricted*): two
      substances with no shared nature are not intelligible through
      one another.

      The substance-restriction is a soundness requirement: with
      `sameNature` derived as
      `∃ a, Attribute a x ∧ Attribute a y` (GAP-2 path b), the
      substance-implicit nature of `sameNature` would, without this
      restriction, render `¬ Cause m₁ m₂` provable for every pair of
      modes — collapsing the Pars II/III machinery. Restricting A5 to
      substances cleanly preserves Prop. III's substance-side use
      while leaving mode-causation unconstrained at this layer. The
      fully general form awaits the modal layer's `hasAttribute`. -/
  ax5_noCommonNoIntelligibility :
    ∀ x y : Thing, Substance x → Substance y →
      ¬ sameNature x y → ¬ intelligibleThrough x y

  /-- A27 (Prop. XVI, content claim): everything that can fall within
      the sphere of an infinite intellect follows from the absolute
      nature of the divine nature
      (`caditIntellectumInfinitum x → sequiturAbsolutaNatura x`).

      Spinoza's *demonstratio* appeals to a general definitional-
      consequence principle ("ex data cujuscunque rei definitione
      plures proprietates intellectus concludit, quæ revera ex eadem
      necessario sequuntur") and then to Def. VI's absolutely infinite
      attributes. The general principle is not derivable from the
      stated register, so Prop. XVI's content is committed visibly as
      a Section III axiom — the same pattern as A12 (Prop. V) and A13
      (Prop. VII). See `docs/auxiliary_axioms.md` §III.D.

      **What is NOT committed here**: the cardinality clause
      ("infinita infinitis modis" — infinitely many things in
      infinitely many ways) exceeds the project's counting machinery
      (cf. GAP-8a / 1p9); it is tracked as GAP-18 and is NOT part of
      A27. -/
  ax_exNecessitateDivinae :
    ∀ x : Thing, caditIntellectumInfinitum x → sequiturAbsolutaNatura x

  /-- A31 (Section III, `CausalAxioms`): the GAP-24 coverage bridge —
      everything in God falls within the sphere of the infinite
      intellect, `InGod hexists x → caditIntellectumInfinitum x`.

      Promotion history: introduced as the explicit §5 hypothesis
      `hcover` (P18, GAP-24); its promotion trigger fired when P29's
      determinism content (row 1p29) needed the coverage
      *unconditionally* (Task 14 fold-in); the owner ruled the
      §6(a)–(d) promotion at M1 close (DECISIONS D6) and it executes
      here at M2 start (DECISIONS D9).

      **Import-layering note (disclosure)**: this field is declared in
      `Causation.lean`, which sits *below* `Ontology2.lean` in the
      import graph (`InGod` / `god` live there), so the antecedent is
      stated over the spelled-out `InGod` reading — `inAnother x ∨
      x = Classical.choose hex` — rather than the `InGod` name.
      `god hexists` is *by definition* `Classical.choose hexists`
      (`Ontology2.lean`, [ont-god]), so the field is literally the
      GAP-24 bridge `InGod hexists x → caditIntellectumInfinitum x`;
      consumers pass `InGod`-typed hypotheses directly and Lean
      unfolds the two defs. The antecedent quantifies over the
      existence witness `hex : ∃ g, IsGod g` — the same standing
      premise (`hexists`) the consuming theorems already carry — not
      over a God-object the class cannot name.

      **Instance-generality note (disclosure)**: the antecedent's
      EthicaWorld instance is quantified *inside* the field
      (`∀ [inst : EthicaWorld Thing] …`) rather than pinned to the
      class's `CausalWorld` parent path. Reason: the modal layer's
      god-instantiated witnesses (`ModalForm.lean`) carry their own
      `EthicaWorld` instance path (`ModalCausalWorld →
      ModalEthicaWorld`), and the two paths are not defeq at the
      class-generic level (the same diamond the
      `modal_god_witnesses` doc comment documents). Quantifying over
      the reading-instance keeps the field literal — for every
      reading of the Def.-vocabulary under which `x` is in God, `x`
      falls within the infinite intellect's sphere — and makes the
      base-to-modal composition elaborate on either path. At
      single-world call sites the quantifier is discharged by the
      ambient instance and the field reduces to the plain bridge.

      **What is NOT committed**: no cardinality content and no
      converse (the converse direction — cadit → in God — is A27's
      sibling territory and stays unconstrained); see
      `docs/auxiliary_axioms.md` §III.D (A31) and GAP-24 (closed by
      this promotion). -/
  ax_inGod_under_infinite_intellect :
    ∀ [inst : EthicaWorld Thing]
      (hex : ∃ g : Thing, @IsGod Thing inst g) (x : Thing),
      (@inAnother Thing inst x ∨
        x = @Classical.choose Thing (@IsGod Thing inst) hex) →
      caditIntellectumInfinitum x

/-! ## A small helper: symmetry of `sameNature`. -/

set_option linter.unusedSectionVars false in
/-- `sameNature` is symmetric — immediate from the definition. The
    `[CausalWorld Thing]` instance is unused here (only `EthicaWorld`
    is needed), but moving the lemma out of this section adds churn;
    we suppress the linter locally. -/
theorem sameNature_symm {x y : Thing} (h : sameNature x y)
    : sameNature y x := by
  obtain ⟨a, hax, hay⟩ := h
  exact ⟨a, hay, hax⟩

/-! ## Propositio III — substantive form

  Latin: *Quae res nihil commune inter se habent, earum una alterius
         causa esse non potest.*
  Elwes: "Things which have nothing in common cannot be one the
          cause of the other."

  Demonstration: *Si nihil inter se commune habent, ergo (per Axiom 5)
  nec per se invicem possunt intelligi, adeoque (per Axiom 4) una
  alterius causa esse non potest.*

  Mechanisation: contrapositive. Suppose `x` causes `y`. Then by A4
  `y` is intelligible through `x`. But `¬ sameNature x y` (with both
  substances) blocks any such intelligibility by the substance-form
  of A5. Contradiction.

  The hypotheses now require both `x` and `y` to be substances —
  consistent with Spinoza's actual demonstration path through Prop. II,
  even though his Prop. III statement is in terms of "things"
  generally. The general form is recoverable at the modal layer. -/
theorem prop_3_noCommonNoCause [CausalAxioms Thing]
    (x y : Thing) (hx : Substance x) (hy : Substance y)
    (hno_common : ¬ sameNature x y)
    : ¬ Cause x y := by
  intro hcause
  -- A4: x causes y  →  y intelligible through x
  have hint : intelligibleThrough y x :=
    CausalAxioms.ax4_effectIntelligibleThroughCause x y hcause
  -- A5 (substance-restricted, contrapositive direction):
  --   Substance y, Substance x, ¬ sameNature y x → ¬ intelligibleThrough y x
  exact CausalAxioms.ax5_noCommonNoIntelligibility y x hy hx
    (fun h => hno_common (sameNature_symm h)) hint

/-- Symmetric corollary: same conclusion in the other direction.
    Spinoza states Prop. III without privileging a direction; this
    matches that reading. -/
theorem prop_3_noCommonNoCause_symm [CausalAxioms Thing]
    (x y : Thing) (hx : Substance x) (hy : Substance y)
    (hno_common : ¬ sameNature x y)
    : ¬ Cause y x :=
  prop_3_noCommonNoCause y x hy hx
    (fun h => hno_common (sameNature_symm h))

/-! ## Propositio II — Spinoza-textual form (closes GAP-10)

  Latin: *Duae substantiae diversa attributa habentes nihil inter se
         commune habent.*
  Elwes: "Two substances, whose attributes are different, have
          nothing in common."

  Spinoza's *demonstratio*: *Patet etiam ex Def. III. Unaquaeque
  enim debet in se esse, et per se concipi, sive conceptus unius
  conceptum alterius non involvit.*

  The Della-Rocca form `prop_2_distinctSubstancesShareNothing`
  (in `Propositions.lean`) proves `¬ sameNature x y` from disjoint
  attributes by analytic unfolding of `sameNature`. The
  Spinoza-textual form below proves `¬ intelligibleThrough x y`
  from the same hypothesis, routing through A5ₛ — closer to the
  *demonstratio*'s appeal to Def. III + the conceptual-non-involvement
  language ("conceptus unius conceptum alterius non involvit").

  Both forms hold simultaneously; the equivalence is recorded as a
  small lemma below. Closes GAP-10. -/

/-- Prop. II — Spinoza-textual form.

    **Note on the proof routing**:
    this theorem is named "via Def. III" because A5ₛ — which the
    proof invokes — has a substance-restriction whose body unfolds
    to `inItself ∧ perSeConceived` (Def. III). Def. III is
    therefore *encapsulated* in A5ₛ's typing rather than visibly
    chained through the proof body. The truly Spinoza-textual
    demonstration would expand A5ₛ inline using Def. III's
    "conceptus non involvit" language; in the present project
    that expansion is folded into A5ₛ's substance hypotheses by
    the GAP-2 closure (Della-Rocca `sameNature` derivation). The
    name is kept for continuity with GAP-10's title; the proof
    is honest about what it actually consumes. -/
theorem prop_2_via_def3 [CausalAxioms Thing]
    (x y : Thing) (hx : Substance x) (hy : Substance y)
    (hdiff : ∀ a, ¬ (Attribute a x ∧ Attribute a y))
    : ¬ intelligibleThrough x y := by
  have hno : ¬ sameNature x y := by
    intro ⟨a, ha_x, ha_y⟩
    exact hdiff a ⟨ha_x, ha_y⟩
  exact CausalAxioms.ax5_noCommonNoIntelligibility x y hx hy hno

/-- The bridge between Prop. II's two readings — Della-Rocca form
    (`¬ sameNature`) and Spinoza-textual form
    (`¬ intelligibleThrough`) — *is* A5ₛ. This theorem is a
    **documentation alias** making that fact citable by name; it
    has no proof content beyond invoking
    `CausalAxioms.ax5_noCommonNoIntelligibility` (eta-equivalent
    re-statement). -/
theorem prop_2_forms_equivalent [CausalAxioms Thing]
    (x y : Thing) (hx : Substance x) (hy : Substance y) :
    ¬ sameNature x y → ¬ intelligibleThrough x y :=
  CausalAxioms.ax5_noCommonNoIntelligibility x y hx hy

/-- Contrapositive of Prop. III: if `x` causes `y`, both substances,
    they must share a nature. Used by Prop. VI to extract the shared
    attribute from a hypothesised substance-causation.

    Uses `Classical.byContradiction` directly to keep the term-mode
    proof short. The `by_contra` tactic in Lean 4 core would also
    work and is preferred in tactic-mode contexts. -/
theorem cause_implies_sameNature [CausalAxioms Thing]
    (x y : Thing) (hx : Substance x) (hy : Substance y)
    (hcause : Cause x y) : sameNature x y :=
  Classical.byContradiction fun hno =>
    prop_3_noCommonNoCause x y hx hy hno hcause

end Ethica.Pars1

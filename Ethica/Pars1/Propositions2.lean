/-
  Spinoza, *Ethica* Pars I — Propositiones (XV, XVI), continued.

  This file continues `Propositions.lean` into the post-Prop.-XIV arc,
  where the ontology extensions of `Ontology2.lean` (the named `god`,
  `InGod`, natura naturata, the infinite-mode shells) become the
  working vocabulary. Idiom mirrors `Propositions.lean`: each proof
  cites the same Definition / Axiom / Proposition Spinoza cites, and
  every divergence is tracked in `docs/gaps.md`.

  -- Prop. XV ---------------------------------------------------------
  Proved by the reviewer-verified route: the `inAnother` half of the
  A1 partition discharges definitionally (`InGod`'s first disjunct);
  the `inItself` half is the substance case — A8 lifts `inItself` to
  the full `Substance`, `prop_14_onlyGodIsSubstance` (via
  `inGod_of_substance`) identifies every substance with the named
  god, landing in `InGod`'s identity disjunct.

  The second conjunct ("nihil sine Deo esse neque concipi potest") is
  mechanised as the contrapositive of the first. The strong modal
  reading (conceivability of the non-existent without God) exceeds
  the base vocabulary — GAP-19.

  -- Prop. XVI --------------------------------------------------------
  The interpretive crunch (GAP-17). The follows-from relation
  `sequiturAbsolutaNatura` and the infinite-intellect-sphere
  predicate `caditIntellectumInfinitum` were introduced as
  `CausalWorld` fields (vocabulary, not axioms); Prop. XVI's content
  claim is committed as A27 (`CausalAxioms.ax_exNecessitateDivinae`),
  catalogued in `docs/auxiliary_axioms.md` §III.D. The cardinality
  clause ("infinita infinitis modis") exceeds the machinery — GAP-18.
-/
import Ethica.Pars1.Definitions
import Ethica.Pars1.Axioms
import Ethica.Pars1.Causation
import Ethica.Pars1.Propositions
import Ethica.Pars1.Ontology2

namespace Ethica.Pars1

universe u

/-! ### Propositio XV -/

section prop_15
variable {Thing : Type u} [EthicaWorld Thing] [Pars1Axioms Thing]
open EthicaWorld

/-- Prop. XV, first conjunct.

    LA: *Quicquid est, in Deo est et nihil sine Deo esse neque concipi
    potest.*
    EN (Elwes): "Whatsoever is, is in God, and without God nothing
    can be, or be conceived."

    Demonstration route (reviewer-verified), mirroring Spinoza's:
    every thing is `inItself` or `inAnother` (per Axiom 1).
    - `inAnother x`: definitional — `InGod hexists x` unfolds to
      `inAnother x ∨ x = god hexists`, so the first disjunct closes
      the case (this is the mode case of Spinoza's demo: modes, per
      Def. V, are `inAnother`).
    - `inItself x`: the substance case. A8
      (`ax_inItself_iff_perSeConceived`) lifts the `inItself` half to
      the full `Substance` (Def. III), and
      `inGod_of_substance` routes `prop_14_onlyGodIsSubstance` (per
      Prop. XIV) through the named witness into `InGod`'s identity
      disjunct — post-P14, any substance *is* God, and God is in God
      (self-inherence, Def. III).

    Hypothesis-premise discipline (gaps.md §5): God's *existence* is
    Prop. XI's deferred content (row 1p11), so the named witness is
    threaded as an explicit `hexists` hypothesis, exactly as in
    `Ontology2.lean`. Note (reviewer's edge): `InGod` is defined at
    `EthicaWorld` strength; the post-P14 reading `inAnother ⇒ in God`
    is licensed only under `Pars1Axioms` — a model with an `IsGod`
    witness *and* a genuine second-substance `inAnother` relation
    would over-include. This theorem therefore runs under
    `[Pars1Axioms Thing]`. -/
theorem prop_15_omneInDeo (hexists : ∃ g : Thing, IsGod g) :
    ∀ (x : Thing), InGod hexists x := by
  intro x
  rcases Pars1Axioms.ax1_inItselfOrInAnother x with hself | hother
  · -- `inItself` case: the substance case. A8 lifts to full `Substance`
    -- (Def. III); per Prop. XIV any substance is the named god.
    exact inGod_of_substance hexists x
      ⟨hself, (Pars1Axioms.ax_inItself_iff_perSeConceived x).mp hself⟩
  · -- `inAnother` case: definitional — `InGod`'s first disjunct.
    exact Or.inl hother

/-- Prop. XV, second conjunct: "nihil sine Deo esse neque concipi
    potest" — without God nothing can be, or be conceived.

    LA: *…et nihil sine Deo esse neque concipi potest.*
    EN (Elwes): "…and without God nothing can be, or be conceived."

    **Encoding choice (justified)**: mechanised as the contrapositive
    of `prop_15_omneInDeo` — `¬ ∃ x, ¬ InGod hexists x` — i.e. the
    universal-coverage claim over everything that *is* (the `Thing`
    universe). This is exactly what Spinoza's *demonstratio* derives:
    it concludes "ergo nihil sine Deo esse neque concipi potest" from
    the A1 partition (substances + modes exhaust existence, and both
    are in God). The *stronger modal reading* — that nothing even
    *could* exist or be conceived without God, quantifying over
    conceivable non-existents — exceeds the base layer, which has no
    counterfactual-conceivability machinery; it is tracked as GAP-19
    (resolution path: the modal layer, via the GAP-7 machinery). No
    fake encoding of the modal reading is attempted. -/
theorem prop_15_nihilSineDeo (hexists : ∃ g : Thing, IsGod g) :
    ¬ ∃ x : Thing, ¬ InGod hexists x := by
  intro ⟨x, hx⟩
  exact hx (prop_15_omneInDeo hexists x)

end prop_15

/-! ### Propositio XVI -/

section prop_16
variable {Thing : Type u} [CausalWorld Thing] [CausalAxioms Thing]
open EthicaWorld CausalWorld

/-- Prop. XVI, content claim.

    LA: *Ex necessitate divinæ naturæ infinita infinitis modis (hoc
    est omnia quæ sub intellectum infinitum cadere possunt) sequi
    debent.*
    EN (Elwes): "From the necessity of the divine nature must follow
    an infinite number of things in infinite ways-that is, all things
    which can fall within the sphere of infinite intellect."

    **Interpretive crunch (GAP-17 / GAP-18)**. Spinoza's
    *demonstratio* rests on a general definitional-consequence
    principle ("ex data cujuscunque rei definitione plures
    proprietates intellectus concludit, quæ revera ex eadem
    necessario sequuntur") that the stated register does not derive.
    The content claim — everything fathomable by the infinite
    intellect follows from the absolute divine nature — is therefore
    committed visibly as A27 (`CausalAxioms.ax_exNecessitateDivinae`),
    the same pattern as A12 (Prop. V) and A13 (Prop. VII); see
    `docs/auxiliary_axioms.md` §III.D. This theorem is the direct
    invocation.

    **What is NOT carried**: the cardinality clause "infinita
    infinitis modis" (infinitely many things *in infinitely many
    ways*) needs a counting framework the project lacks (cf. GAP-8a /
    1p9) — tracked as GAP-18 and deliberately excluded from A27. -/
theorem prop_16_exNecessitateDivinae :
    ∀ x : Thing, caditIntellectumInfinitum x → sequiturAbsolutaNatura x :=
  fun x hcadit => CausalAxioms.ax_exNecessitateDivinae x hcadit

/-- Prop. XVI, Corollary I.

    LA: *Hinc sequitur Deum omnium rerum quæ sub intellectum
    infinitum cadere possunt, esse causam efficientem.*
    EN (Elwes): "Hence it follows, that God is the efficient cause of
    all that can fall within the sphere of an infinite intellect."

    **Not derivable from the encoding alone — explicit-hypothesis
    form (gaps.md §5)**. Corollary I identifies the order of reasons
    with the order of causes: what *follows from* the divine nature
    is *efficiently caused by* God. No committed axiom links
    `sequiturAbsolutaNatura` to `Cause`, so the missing premise
    (`hbridge`) is supplied as an explicit hypothesis, exactly the
    §5 pattern; the composition with A27 (Prop. XVI) is then
    mechanical. Committing the bridge would be a further Section III
    commitment (A28-candidate) — tracked as GAP-21. -/
theorem prop_16c1_efficientCause
    (hexists : ∃ g : Thing, IsGod g)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      Cause (god hexists) x) :
    ∀ x : Thing, caditIntellectumInfinitum x →
      Cause (god hexists) x :=
  fun x hcadit =>
    hbridge x (CausalAxioms.ax_exNecessitateDivinae x hcadit)

/-- Prop. XVI, Corollary II.

    LA: *Sequitur IIÉ Deum causam esse per se, non vero per accidens.*
    EN (Elwes): "It also follows that God is a cause in himself, and
    not through an accident of his nature."

    The *per se* half is carried by `sequiturAbsolutaNatura` itself:
    what follows, follows from God's *absolute nature* (his essence),
    not from an accidental modification — so the corollary reads as
    "the things that fall under infinite intellect follow from the
    nature of the named God". The *non vero per accidens* half needs
    the contrast relation — following from an attribute *as modified*
    (`sequiturModificato`, the mediate-mode side of GAP-17) — which is
    not yet introduced, so the negative clause is interpretive, not
    mechanised; tracked as GAP-17 (registry row 1p16c2, partial). -/
theorem prop_16c2_causePerSe (hexists : ∃ g : Thing, IsGod g) :
    ∃ g : Thing, IsGod g ∧
      ∀ x : Thing, caditIntellectumInfinitum x →
        sequiturAbsolutaNatura x :=
  ⟨god hexists, god_isGod hexists, fun x hcadit =>
    CausalAxioms.ax_exNecessitateDivinae x hcadit⟩

/-! ## Propositio XVI, Corollary III — GAP'd

  LA: *Sequitur IIIÉ Deum esse absolute causam primam.*
  EN (Elwes): "It follows, thirdly, that God is the absolutely first
  cause."

  **GAP-22**: "absolutely first cause" requires causal-order
  machinery the encoding lacks — a priority/precedence notion over
  causes (nothing causes God; nothing precedes him). The candidate
  encoding `¬ ∃ c, Cause c (god hexists)` is NOT derivable here:
  A4ₛ / A5ₛ are substance-restricted (review §3.1), so mode→substance
  causation is left unconstrained by design, and `Cause` is not
  assumed acyclic. Resolution path and reasons: GAP-22 in
  `docs/gaps.md`; registry row 1p16c3. -/

end prop_16

end Ethica.Pars1

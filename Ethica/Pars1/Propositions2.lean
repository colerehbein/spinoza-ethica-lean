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

  -- Prop. XVII --------------------------------------------------------
  'Acts' has no primitive at this layer (agency machinery is Pars II;
  GAP-9). The base-layer faithful content is what the *demonstratio*
  derives: the acting half rides the P16 machinery (A27 + the GAP-21
  bridge, explicit §5 hypothesis), and the 'a nemine coactus' half is
  proved hypothesis-free from P15 (nothing external to God exists).
  Corollary II's `Free` runs under explicit D7-bridge hypotheses —
  GAP-23; Corollary I's intrinsic half is blocked by the same missing
  commitment GAP-22 prices. The scholium is quoted, not formalised.

  -- Prop. XVIII -------------------------------------------------------
  'Immanent vs transient' is encoded with P15's own vocabulary:
  `InGod` says where the effect lies. Under P15 there is nothing
  outside God, so the theorem collapses to 'all divine causation is
  immanent' — the faithful content (see `prop_18_noTransientEffect`,
  proved hypothesis-free).
-/
import Ethica.Pars1.Definitions
import Ethica.Pars1.Axioms
import Ethica.Pars1.Causation
import Ethica.Pars1.Propositions
import Ethica.Pars1.Ontology2

namespace Ethica.Pars1

universe u

/-! ### Propositio XI — conditional mechanisation (Task 16)

  The full statement — *Deus, sive substantia constans infinitis
  attributis, necessario existit* — is the deferred big payoff
  (registry row 1p11; the four Bennett-1984-§18 reading paths and
  their Section III pricing are documented for the human decision
  gate in `docs/m1-gate-pending-decisions.md`, NOT committed here).
  What the register already delivers without any fresh commitment is
  the conditional form: given that a God exists (the `hexists`
  instantiation hypothesis, the same §5-shaped premise every
  post-P14 theorem carries), his essence involves existence (A13
  applied to `IsGod.1`) and he is eternal (A32). The *unconditional*
  existential and the cardinality clause (*infinitis attributis*,
  GAP-8a) remain the open content. -/

section prop_11_conditional
variable {Thing : Type u} [EthicaWorld Thing] [Pars1Axioms Thing]
open EthicaWorld

/-- Prop. XI — conditional form: the named God's essence involves
    existence and he is eternal. Proof: `IsGod g` carries
    `Substance g`; A13 gives `involvesExistence` (this *is* P7
    instantiated on God — the causa-sui direct reading path's
    conclusion); A32 (Def. VIII bridge) makes him eternal. No fresh
    commitment beyond A13 + A32; the existence premise `hexists` is
    exactly what the reading paths in
    `docs/m1-gate-pending-decisions.md` are meant to license. -/
theorem prop_11_conditional (hexists : ∃ g : Thing, IsGod g) :
    involvesExistence (god hexists) ∧ Eternal (god hexists) := by
  have hinvolves : involvesExistence (god hexists) :=
    Pars1Axioms.ax_substance_involves_existence (god hexists)
      (god_isGod hexists).1
  exact ⟨hinvolves,
    (Pars1Axioms.ax_eternal_iff_involvesExistence (god hexists)).mpr
      hinvolves⟩

end prop_11_conditional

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
    have hps : perSeConceived x := by
      by_cases hattr : ∃ s : Thing, Attribute x s
      · obtain ⟨s, hs⟩ := hattr
        exact Pars1Axioms.ax_attribute_perSe x s hs
      · exact (Pars1Axioms.ax_inItself_iff_perSeConceived x hattr).mp hself
    exact inGod_of_substance hexists x ⟨hself, hps⟩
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

/-- **Mechanical finding on GAP-22's naive encoding** (Task 16, the
    1p16c3 audit): under the P29 machinery, the candidate encoding
    `¬ ∃ c, Cause c (god hexists)` is not merely underivable — it is
    **refuted**: the P29 chain (P15 + the A31 coverage — the promoted
    GAP-24 bridge — + A27 + the GAP-21 `hbridge`) delivers
    `Cause (god hexists) (god hexists)`
    itself, since God is in God (`god_isInGod`) and so falls under
    the coverage. This is *correct*, not a bug: God is *causa sui* —
    the modal layer's A23 (`PSRSelfCause`) independently commits
    substance self-causation at every world. The lesson: "absolutely
    first cause" must be encoded with the self-cause carved out —
    `¬ ∃ c, c ≠ god hexists ∧ Cause c (god hexists)` ("nothing
    *other* than God causes God") — and THAT form is still
    underivable (mode→substance causation is unconstrained by
    design). See GAP-22's updated assessment in `docs/gaps.md`. -/
theorem prop_16c3_selfCause (hexists : ∃ g : Thing, IsGod g)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      Cause (god hexists) x) :
    Cause (god hexists) (god hexists) :=
  hbridge (god hexists)
    (CausalAxioms.ax_exNecessitateDivinae (god hexists)
      (CausalAxioms.ax_inGod_under_infinite_intellect hexists
        (god hexists) (god_isInGod hexists)))

end prop_16

/-! ### Propositio XVII -/

section prop_17
variable {Thing : Type u} [CausalWorld Thing] [CausalAxioms Thing]
open EthicaWorld CausalWorld

/-- Prop. XVII, the 'a nemine coactus' half (hypothesis-free core).

    LA: *… nihil extra ipsum esse potest a quo ad agendum determinetur
    vel cogatur …*
    EN (Elwes): "Wherefore nothing can exist outside himself, whereby
    he can be conditioned or constrained to act."

    **Encoding choice (justified)**: 'agit' (acts) has no primitive at
    this layer — the agency / *conatus* machinery is Pars II (GAP-9,
    Def. VII's second clause "ad agendum determinatur"). The base-layer
    faithful content of Prop. XVII is exactly what the *demonstratio*
    derives, and it splits in two:
    (i) the constraint half mechanised here — "c determines /
        constrains God to act" is encoded as `Cause c (god hexists)`
        (a determinate cause *of* God: the determination relation of
        Def. VII's "ab alio determinetur"), and "external to God" as
        `¬ InGod hexists c` (P15's vocabulary). P15 makes the
        existential class empty, so the claim holds vacuously — which
        is precisely Spinoza's own route, the demonstratio deriving
        the clause from Prop. XV ("nihil extra ipsum esse potest …").
    (ii) the acting half — "ex solis suæ naturæ legibus agit" — rides
        the P16 machinery (A27 + the GAP-21 bridge); see
        `prop_17_deusAgit` below. -/
theorem prop_17_noExternalConstraint (hexists : ∃ g : Thing, IsGod g) :
    ¬ ∃ c : Thing, ¬ InGod hexists c ∧ Cause c (god hexists) := by
  intro ⟨c, hcext, _⟩
  exact hcext (prop_15_omneInDeo hexists c)

/-- Prop. XVII, full statement under the GAP-21 bridge.

    LA: *Deus ex solis suæ naturæ legibus et a nemine coactus agit.*
    EN (Elwes): "God acts solely by the laws of his own nature, and is
    not constrained by anyone."

    **Encoding choice (justified)**: with 'acts' unavailable (GAP-9),
    the divine acting-sphere is quantified through the P16 machinery,
    exactly as the *demonstratio* does ("ex sola divinæ naturæ
    necessitate vel (quod idem est) ex solis ejusdem naturæ legibus
    infinita absolute sequi modo propositione 16 ostendimus"): the
    first conjunct — whatever falls within the infinite intellect's
    sphere, God acts as its cause — is `prop_16c1_efficientCause`'s
    content under the same explicit `hbridge` hypothesis (sequitur →
    `Cause`, uncommitted — GAP-21); the second conjunct is the
    hypothesis-free constraint half above. The GAP-21 bridge is the
    price of the acting half; the constraint half carries none. -/
theorem prop_17_deusAgit (hexists : ∃ g : Thing, IsGod g)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      Cause (god hexists) x) :
    (∀ x : Thing, caditIntellectumInfinitum x →
      Cause (god hexists) x)
    ∧ ¬ ∃ c : Thing, ¬ InGod hexists c ∧ Cause c (god hexists) :=
  ⟨fun x hcadit => prop_16c1_efficientCause hexists hbridge x hcadit,
   prop_17_noExternalConstraint hexists⟩

/-- Prop. XVII, Corollary I.

    LA: *Hinc sequitur IÉ nullam dari causam quæ Deum extrinsece vel
    intrinsece præter ipsius naturæ perfectionem incitet ad agendum.*
    EN (Elwes): "It follows : 1. That there can be no cause which,
    either extrinsically or intrinsically, besides the perfection of
    his own nature, moves God to act."

    **Encoding choice (justified)**: a cause inciting God to act
    (extrinsically or intrinsically) *other than the perfection of his
    own nature* is encoded as `Cause c (god hexists)` with `c ≠ god
    hexists`; the corollary's full content is therefore: every cause of
    God's acting is God himself (`c = god hexists`).

    **Not derivable unconditionally — explicit-hypothesis form (gaps.md
    §5)**. The *extrinsic* half is free (P15: nothing external to God
    exists). The *intrinsic* half — no mode of God causes God — is
    exactly the missing commitment GAP-22 prices (mode→substance
    causation is unconstrained by design, review §3.1, protecting
    finite-mode causation for row 1p28; `Cause` is not assumed
    acyclic). The missing premise is supplied as the explicit
    `hnoModeCause` hypothesis — an A29-candidate in §5 form ("no mode
    causes God's acting"; cf. GAP-22's resolution path). -/
theorem prop_17c1_noIncitingCause (hexists : ∃ g : Thing, IsGod g)
    (hnoModeCause : ∀ c : Thing, Mode c → ¬ Cause c (god hexists)) :
    ∀ c : Thing, Cause c (god hexists) → c = god hexists := by
  intro c hcause
  rcases prop_15_omneInDeo hexists c with hin | heq
  · -- `inAnother c`: A9 lifts the in-half to the full `Mode` (Def. V),
    -- and the A29-candidate hypothesis blocks mode→God causation.
    exact absurd hcause
      (hnoModeCause c ⟨hin,
        (Pars1Axioms.ax_inAnother_iff_conceivedThroughAnother c).mp hin⟩)
  · exact heq

omit [CausalAxioms Thing] in
/-- Prop. XVII, Corollary II — the positive half (God is free).

    LA: *Sequitur IIÉ solum Deum esse causam liberam. Deus enim solus
    ex sola suæ naturæ necessitate existit (per propositionem 11 et
    corollarium I propositionis 14) et ex sola suæ naturæ necessitate
    agit (per propositionem præcedentem). Adeoque (per definitionem 7)
    solus est causa libera.*
    EN (Elwes): "It follows : 2. That God is the sole free cause. For
    God alone exists by the sole necessity of his nature (by Prop. xi.
    and Prop. xiv., Coroll. i.), and acts by the sole necessity of his
    own nature, wherefore God is (by Def. vii.) the sole free cause."

    **Not derivable from `Free`'s thin alias — explicit-hypothesis form
    (gaps.md §5)**. `Free x := freelyExistent x` captures only Def.
    VII's existence-clause (GAP-9), and `freelyExistent` is an
    unconstrained `EthicaWorld` primitive: nothing links it to
    `Substance` / `involvesExistence`, so even "God is free" is out of
    reach of the committed register. The missing premise — D7's
    existence-clause holds of every substance (an A30-candidate: it
    reads A13/P7's "substance involves existence" in Def. VII's
    vocabulary, but the identification is a fresh commitment) — is
    supplied as the explicit `hD7bridge` hypothesis. Tracked as GAP-23.
    The *cause* half of "causa libera" is additionally blocked by
    GAP-21 (nothing forces God to cause anything:
    `caditIntellectumInfinitum` is uninhabited so far as the committed
    register says). -/
theorem prop_17c2_godIsFree (hexists : ∃ g : Thing, IsGod g)
    (hD7bridge : ∀ s : Thing, Substance s → freelyExistent s) :
    Free (god hexists) :=
  hD7bridge _ (god_isGod hexists).1

/-- Prop. XVII, Corollary II — the uniqueness half (the *solum*).

    LA: *… solum Deum esse causam liberam …*
    EN (Elwes): "… God is the sole free cause …"

    Uniqueness of the free cause needs the converse direction:
    whatever is `freelyExistent` is a substance (then P14 routes it to
    the named god). That converse — freedom is substance-exclusive —
    is a further Section III commitment (it excludes freely-existent
    modes, which P29's "omnia ex necessitate divinæ naturæ" would
    otherwise threaten), so it is supplied as the explicit `hD7only`
    hypothesis per §5; the unconditioned form is GAP-23. Under the
    bridge `Free` routes to `Substance`, and the *solum* is then
    exactly P14's content threaded through the named witness (the
    Elwes demonstratio's "per Prop. xi. and Prop. xiv., Coroll. i.").
    The positive half (`prop_17c2_godIsFree`) carries the other D7
    bridge; this half needs only the converse. -/
theorem prop_17c2_soleFreeCause (hexists : ∃ g : Thing, IsGod g)
    (hD7only : ∀ x : Thing, freelyExistent x → Substance x) :
    ∀ x : Thing, Free x → x = god hexists :=
  fun x hfree =>
    prop_14_onlyGodIsSubstance (god hexists) (god_isGod hexists) x
      (hD7only x hfree)

/-! ## Propositio XVII, Scholium — not formalised

  The scholium is quoted structurally; no theorem is attempted.

  (1) Against the "God could have refrained" reading (the triangle
  analogy) — LA: *"Sed hoc idem est ac si dicerent quod Deus potest
  efficere ut ex natura trianguli non sequatur ejus tres angulos
  æquales esse duobus rectis sive ut ex data causa non sequatur
  effectus, quod est absurdum."* EN: "But this is the same as if they
  said, that God could bring it about, that it should follow from the
  nature of a triangle that its three interior angles should not be
  equal to two right angles ; or that from a given cause no effect
  should follow, which is absurd."

  (2) The omnipotence claim — LA: *"a summa Dei potentia sive infinita
  natura infinita infinitis modis hoc est omnia necessario effluxisse
  vel semper eadem necessitate sequi eodem modo ac ex natura trianguli
  ab æterno et in æternum sequitur ejus tres angulos æquari duobus
  rectis."* EN: "in the same way as from the nature of a triangle it
  follows from eternity and for eternity, that its three interior
  angles are equal to two right angles. Wherefore the omnipotence of
  God has been displayed from all eternity, and will for all eternity
  remain in the same state of activity."

  (3) The intellect/will discussion and the *canis* passage — LA:
  *"Porro infra absque ope hujus propositionis ostendam ad Dei naturam
  neque intellectum neque voluntatem pertinere."* EN: "Moreover, I
  will show below, without the aid of this proposition, that neither
  intellect nor will appertain to God's nature." And: *"nec in ulla re
  præterquam in nomine convenire possent; non aliter scilicet quam
  inter se conveniunt canis, signum cæleste et canis, animal
  latrans."* EN: "there would be about as much correspondence between
  the two as there is between the Dog, the heavenly constellation, and
  a dog, an animal that barks."

  The intellect/will fragment is GAP-16-adjacent (the thin-alias
  predicates `Intellect` / `Will` in `Ontology2.lean` cannot carry the
  argument's essence-vs-existence analysis); the argument itself lands
  below P29 (registry row 1p17s, deferred). -/

end prop_17

/-! ### Propositio XVIII -/

section prop_18
variable {Thing : Type u} [CausalWorld Thing] [CausalAxioms Thing]
open EthicaWorld CausalWorld

/-- Prop. XVIII, full statement (immanent half under the bridges).

    LA: *Deus est omnium rerum causa immanens, non vero transiens.*
    EN (Elwes): "God is the indwelling and not the transient cause of
    all things."

    **Encoding choice (justified)**: immanent vs transient is encoded
    with P15's own vocabulary — `InGod hexists x` says where the effect
    x lies. Transient divine causation would be `Cause (god hexists) x`
    with `¬ InGod hexists x`; under P15 there IS nothing outside God,
    so the theorem's faithful content is exactly "all divine
    causation is immanent" — the transient reading is empty on the
    monism, which is the substantive point. The demonstratio's route
    is followed: P15 (all things are in God) + P16 Corollary I (God is
    the cause of what is in him: *"adeoque (per corollarium I
    propositionis 16 hujus) Deus rerum quæ in ipso sunt, est
    causa"*).

    One explicit §5 hypothesis prices the composition:
    - `hbridge` — the GAP-21 sequitur → `Cause` identification (the
      same bridge `prop_16c1_efficientCause` runs under).

    The P16c1-quantifier routing ("omnium rerum" vs
    `caditIntellectumInfinitum`) no longer travels as a §5
    hypothesis: the coverage bridge `InGod hexists x →
    caditIntellectumInfinitum x` ("everything in God falls within the
    sphere of the infinite intellect") was promoted to the
    `CausalAxioms` field `ax_inGod_under_infinite_intellect` (A31) per
    the gaps.md §6(a)–(d) protocol — owner ruling D6, executed at M2
    start (DECISIONS D9). GAP-24 is closed by that promotion; this
    theorem's remaining premise is `hbridge` alone (registry row
    1p18). -/
theorem prop_18_causaImmanens (hexists : ∃ g : Thing, IsGod g)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      Cause (god hexists) x) :
    ∀ x : Thing, InGod hexists x →
      Cause (god hexists) x ∧ InGod hexists x :=
  fun x hin =>
    ⟨prop_16c1_efficientCause hexists hbridge x
      (CausalAxioms.ax_inGod_under_infinite_intellect hexists x hin),
      hin⟩

/-- Prop. XVIII, the 'non vero transiens' half (hypothesis-free core).

    LA: *… non vero transiens …*
    EN (Elwes): "… and not the transient cause …"

    No effect of divine causation lies outside God: transient divine
    causation would be `Cause (god hexists) x` with `¬ InGod hexists x`,
    and P15 makes the outside class empty. This half carries no bridge
    hypothesis at all — the monism alone closes it, which is why the
    P18 statement collapses to "all divine causation is immanent" (see
    the encoding note on `prop_18_causaImmanens`). Registered as row
    1p18b for the coverage audit (the 1p15b / 1p17b pattern), not a
    separate Spinozistic corollary. -/
theorem prop_18_noTransientEffect (hexists : ∃ g : Thing, IsGod g) :
    ∀ x : Thing, Cause (god hexists) x → InGod hexists x :=
  fun x _ => prop_15_omneInDeo hexists x

end prop_18

/-! ### Propositio XIX -/

section prop_19
variable {Thing : Type u} [EthicaWorld Thing] [Pars1Axioms Thing]
open EthicaWorld

/-- Prop. XIX, first conjunct — God is eternal.

    LA: *Deus, sive omnia Dei attributa, æterna sunt.*
    EN (Elwes): "God, and all the attributes of God, are eternal."

    Demonstration route (mirroring Spinoza's): God (per Def. VI) is a
    substance (`IsGod`'s first conjunct), whose existence is of
    substance-nature (per Prop. VII = A13), i.e. his existence follows
    from his essence/definition alone — "or (what is the same thing)
    follows from its definition" — therefore God is eternal (per
    Def. VIII). Mechanically: A13 gives `involvesExistence (god
    hexists)` from `Substance (god hexists)`; the A32 eternity bridge
    (`ax_eternal_iff_involvesExistence`, the base-layer encoding of
    Def. VIII) turns that into `Eternal (god hexists)`.

    God's *existence* is still threaded as the explicit `hexists`
    hypothesis (Prop. XI's deferred content, registry row 1p11): the
    witness is named via `Ontology2.god`, exactly as in the P15–P18
    arc. The modal-layer counterpart (necessary existence at every
    world) is `Modal.prop_19_god_necExists` in `ModalForm.lean`. -/
theorem prop_19_godEternal (hexists : ∃ g : Thing, IsGod g) :
    Eternal (god hexists) :=
  (Pars1Axioms.ax_eternal_iff_involvesExistence _).mpr
    (Pars1Axioms.ax_substance_involves_existence _
      (god_isGod hexists).1)

/-- Prop. XIX, second conjunct — every attribute of God is eternal.

    LA: *…omnia Dei attributa sunt æterna.* The *demonstratio*:
    by Def. IV an attribute of God expresses the essence of the divine
    substance; eternity appertains to the nature of substance (per
    Prop. VII); hence eternity must appertain to each attribute
    ("Ergo unumquodque attributorum æternitatem involvere debet
    adeoque omnia sunt æterna").

    **Encoding note (pre-D23 route — WITHDRAWN)**: before D23 the base
    layer supplied the attribute-as-essence reading the argument needs —
    A10 (`prop_10_attributePerSe`) makes every attribute of a substance
    *per se conceived* (Prop. X), and A8 then lifted that to the full
    Def. III `Substance` for the attribute itself, so that A13 gave
    `involvesExistence a` and A32 (Def. VIII) made it eternal. **That
    route is gone** (D23): A8 no longer infers `inItself` for attributes,
    so nothing above reaches `involvesExistence a` without a premise the
    register cannot derive — see the threaded hypothesis below and GAP-50.

    **A8 is restricted (D23), so the chain needs one premise stated
    openly.** A8 now yields `perSeConceived a → inItself a` only for
    things that are not attributes of anything, and `a` *is* an attribute
    of God. The `inItself a` step is therefore **threaded as an explicit
    hypothesis** rather than derived: this is the precise point at which
    1p19 presupposes that an attribute is itself a substance, which 1p10's
    Scholium declines to infer (*"non possumus tamen inde concludere …
    duas diversas substantias constituere"*). Kernel fact: the remainder of
    the demonstratio is unchanged and A10 still supplies the per-se half.

    **⚠ The threaded premise makes this theorem HOLLOW (reviewer finding;
    kernel-checked below).** `hin` and `ha` together are stronger than what
    the conclusion needs: `prop_14_onlyGodIsSubstance` applied to A10's
    per-se half and to `hin` gives `a = god hexists` *outright* — that is
    `prop_19_attr_is_god`, proved below from this section's own machinery —
    and then `Eternal a` is `Eternal (god hexists)`, i.e.
    `prop_19_godEternal`. The review's derivation, quoted with code markup added: "`hin :
    inItself a` + `Attribute a (god hexists)` yields `a = god hexists`
    outright via `prop_14_onlyGodIsSubstance` and `ax_attribute_perSe`".
    Consequence, stated without softening: this theorem reduces to "if
    God's attribute is God, God is eternal", a one-line corollary of
    `prop_19_godEternal` (row 1p19a). 1p19's second conjunct adds NOTHING
    to its first. Rows 1p19 / 1p19b are marked PARTIAL for that reason, and
    the hollowness is a theorem (`prop_19_attr_is_god`, row 1p19c) rather
    than a footnote.

    **Why the premise cannot just be dropped (and where the real deficit
    is).** Without `inItself a` the attribute is not a `Substance` (Def.
    III is a conjunction), so A13 does not fire and **nothing derives**
    `involvesExistence` of a non-substance: `Eternal x` unfolds to
    `eternal x`, A32 bridges that to `involvesExistence`, and A13
    (`Substance s → involvesExistence s`) is the only **derivation route**,
    the mode side being excluded by `prop_24` (`Mode x → ¬ involvesExistence
    x`, itself under `hD1inSe`). The register cannot *derive* "an attribute
    is eternal and not a substance", which is exactly what 1p19 needs.

    It can still *permit* one — `eternal`/`involvesExistence` are
    unconstrained fields and `Models/AttributeCycle` sets both `True` on a
    non-substance attribute — so the honest statement is 'permitted, never
    derived' (GAP-50's entry: options recorded, none chosen). That is not
    this proof's error.

    Interpretive note, kept separate from both kernel facts: whether the
    threadable premise holds of Spinoza's attributes is GAP-49's open
    question; whether 1p19's attribute conjunct needs a substance-independent
    eternity is GAP-50's. -/
theorem prop_19_attributesEternal (hexists : ∃ g : Thing, IsGod g)
    (a : Thing) (ha : Attribute a (god hexists)) (hin : inItself a) :
    Eternal a := by
  -- P10 (A10): the attribute is per se conceived.
  have hperSe : perSeConceived a :=
    Pars1Axioms.ax_attribute_perSe a (god hexists) ha
  -- Def. III: the attribute is itself a substance — `hin` is threaded,
  -- not derived (A8 is restricted to non-attributes, D23).
  have hsub : Substance a := ⟨hin, hperSe⟩
  -- P7 (A13): substance involves existence.
  have hinv : involvesExistence a :=
    Pars1Axioms.ax_substance_involves_existence a hsub
  -- D8 (A32): existence explained by essence alone is eternity.
  exact (Pars1Axioms.ax_eternal_iff_involvesExistence a).mpr hinv

/-- Prop. XIX, full statement: God, and all the attributes of God,
    are eternal — the Elwes conjunct-pair of the two halves above.

    The attributes half now carries D23's threaded premise
    (`hin : ∀ a, Attribute a (god hexists) → inItself a`); see
    `prop_19_attributesEternal` for why it cannot be derived from the
    restricted A8.

    **⚠ Hollowness, stated on the pair**: given `hin`, the second conjunct
    is not an independent claim. `hin a ha` plus `ha` gives `a = god
    hexists` (`prop_19_attr_is_god`), so `∀ a, Attribute a (god hexists) →
    Eternal a` is `Eternal (god hexists)` read over the attributes of God.
    The conjunction therefore restates its own first conjunct, and the "and"
    in "God, and all the attributes of God, are eternal" is not carried by
    anything in the register (GAP-50: eternity is substance-bound). Registry
    row 1p19 is PARTIAL.

    Textual note: Prop. XIX carries a Scholium in the source (quoted
    structurally, registry row 1p19n), not corollaries. -/
theorem prop_19_godAndAttributesEternal (hexists : ∃ g : Thing, IsGod g)
    (hin : ∀ a : Thing, Attribute a (god hexists) → inItself a) :
    Eternal (god hexists)
    ∧ ∀ a : Thing, Attribute a (god hexists) → Eternal a :=
  ⟨prop_19_godEternal hexists,
   fun a ha => prop_19_attributesEternal hexists a ha (hin a ha)⟩

/-- **Prop. XIX's collapse, kernel-checked** — the premise 1p19b threads
    *is* the identity `a = god`. D23 removed the inference
    `perSeConceived a → inItself a` for attributes; it did not remove the
    consequence that an attribute which IS in itself is the substance it
    qualifies (`prop_14_onlyGodIsSubstance` on A10's per-se half + `hin`).
    With this one line, `Eternal a` for an attribute `a` of God is
    `Eternal (god hexists)`, which is why rows 1p19 / 1p19b are PARTIAL
    and why 1p19's second conjunct adds nothing to its first. Registry row
    1p19c. -/
theorem prop_19_attr_is_god (hexists : ∃ g : Thing, IsGod g)
    (a : Thing) (ha : Attribute a (god hexists)) (hin : inItself a) :
    a = god hexists :=
  prop_14_onlyGodIsSubstance (god hexists) (god_isGod hexists) a
    ⟨hin, Pars1Axioms.ax_attribute_perSe a (god hexists) ha⟩

/-! ## Propositio XIX, Scholium — quoted, not formalised

  LA: *Hæc propositio quam clarissime etiam patet ex modo quo
  (propositione 11) Dei existentiam demonstravi; ex ea inquam
  demonstratione constat Dei existentiam sicut ejus essentiam æternam
  esse veritatem. Deinde (propositione 19 Principiorum Cartesii) alio
  etiam modo Dei æternitatem demonstravi nec opus est eum hic
  repetere.*
  EN (Elwes): "This proposition is also evident from the manner in
  which (in Prop. xi.) I demonstrated the existence of God; it is
  evident, I repeat, from that proof, that the existence of God, like
  his essence, is an eternal truth. Further (in Prop. xix. of my
  "Principles of the Cartesian Philosophy"), I have proved the
  eternity of God, in another manner, which I need not here repeat."

  The scholium's content ("existence, like essence, is an eternal
  truth") is exactly what Prop. XX Corollary I formalises below; the
  cross-reference to the *Principles* proof is quotation, not
  mechanisation. Registry row 1p19n. -/

end prop_19

/-! ### Propositio XX -/

section prop_20
variable {Thing : Type u} [CausalWorld Thing] [CausalAxioms Thing]
open EthicaWorld CausalWorld

/-- Prop. XX — God's existence and God's essence are one and the same.

    LA: *Dei existentia et ejus essentia unum et idem sunt.*
    EN (Elwes): "The existence of God and his essence are one and the
    same."

    **Encoding choice (justified)**: "one and the same" is encoded in
    the causation vocabulary of Def. I (*causa sui*) as the
    clause-equivalence A11 instantiated on the named God: God's
    *existence* (`involvesExistence`) and his *essence-as-nature*
    (`natureRequiresExistence` — his nature cannot be conceived except
    as existent) are coextensive. Nothing over and above the essence
    explains God's existence; conversely his essence cannot be
    conceived without it. This is the base-layer reading of the
    *demonstratio*'s "illud ipsum quod essentiam Dei constituit,
    constituit simul ipsius existentiam"; the modal reading of the
    identity (necessarily, in every world) lives at the S5 layer as
    `Modal.prop_20_existenceEssenceUnity` (A18: essential existence ↔
    existence at every world). -/
theorem prop_20_existenceEssence (hexists : ∃ g : Thing, IsGod g) :
    involvesExistence (god hexists) ↔
      natureRequiresExistence (god hexists) :=
  Pars1Axioms.ax_causaSui_iff _

/-- Prop. XX, the *causa sui* full form: God is self-caused in the
    complete Def. I sense — his essence involves existence, i.e. the
    very thing that constitutes his essence constitutes his existence.
    The half of the identity that feeds P21+ (the attributes express
    an existence-explaining essence; see the *demonstratio*'s "Eadem
    ergo Dei attributa quæ Dei æternam essentiam explicant, ejus simul
    æternam existentiam explicant"). -/
theorem prop_20_godIsCausaSui (hexists : ∃ g : Thing, IsGod g) :
    causaSui (god hexists) :=
  Pars1Axioms.ax_substance_involves_existence _ (god_isGod hexists).1

/-- Prop. XX, Corollary I.

    LA: *Hinc sequitur IÉ Dei existentiam sicut ejus essentiam
    æternam esse veritatem.*
    EN (Elwes): "Hence it follows that God's existence, like his
    essence, is an eternal truth."

    Both halves of the corollary are in hand: his existence involves
    existence (A13 on the named God — the essence side, the "truth"
    status his essence has), and his existence is eternal (A32 =
    Def. VIII, the P19 content the corollary routes through — the
    corollary's *demonstratio* cites P20, whose own route cites P19).
    "Eternal truth" as truth-predicate machinery is Pars II (A6);
    what is mechanised is the eternity claim about existence itself,
    which is exactly the corollary's load-bearing content. -/
theorem prop_20c1_existenceEternal (hexists : ∃ g : Thing, IsGod g) :
    involvesExistence (god hexists) ∧ Eternal (god hexists) :=
  ⟨prop_20_godIsCausaSui hexists, prop_19_godEternal hexists⟩

/-! ## Propositio XX, Corollary II — GAP'd

  LA: *Sequitur IIÉ Deum sive omnia Dei attributa esse immutabilia.
  Nam si ratione existentiæ mutarentur, deberent etiam (per
  propositionem præcedentem) ratione essentiæ mutari hoc est (ut per
  se notum) ex veris falsa fieri, quod est absurdum.*
  EN (Elwes): "Secondly, it follows that God, and all the attributes
  of God, are unchangeable. For if they could be changed in respect to
  existence, they must also be able to be changed in respect to
  essence—that is, obviously, be changed from true to false, which is
  absurd."

  **GAP-25**: "immutabilia" (unchangeable) requires change/duration
  machinery the base layer lacks — a *mutation-in-respect-to* relation
  (`changesInRespectTo : Thing → Thing → Prop` or a modal-layer
  world-relative reading: "no two worlds differ in God's existence or
  essence"). P20 itself proves the essence-existence unity, so the
  *demonstratio*'s modus tollens is expressible only once a
  change-in-respect-to primitive exists; no committed axiom connects
  any such relation to `Eternal` / `involvesExistence`. Resolution
  path: modal layer (world-relative essence/existence invariance:
  `∀ w w', eternal-status of god identical across worlds`), or Pars II
  duration machinery. GAP'd honestly; no fake encoding. Registry row
  1p20c2. -/

end prop_20

end Ethica.Pars1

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

    Two explicit §5 hypotheses price the composition:
    - `hbridge` — the GAP-21 sequitur → `Cause` identification (the
      same bridge `prop_16c1_efficientCause` runs under);
    - `hcover` — the P16c1 quantifier runs over
      `caditIntellectumInfinitum`, while "omnium rerum" quantifies
      over everything in God; the coverage bridge `InGod →
      caditIntellectumInfinitum` ("everything in God falls within the
      sphere of the infinite intellect") is uncommitted — GAP-24. -/
theorem prop_18_causaImmanens (hexists : ∃ g : Thing, IsGod g)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      Cause (god hexists) x)
    (hcover : ∀ x : Thing, InGod hexists x →
      caditIntellectumInfinitum x) :
    ∀ x : Thing, InGod hexists x →
      Cause (god hexists) x ∧ InGod hexists x :=
  fun x hin =>
    ⟨prop_16c1_efficientCause hexists hbridge x (hcover x hin), hin⟩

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

end Ethica.Pars1

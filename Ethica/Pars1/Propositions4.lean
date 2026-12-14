/-
  Spinoza, *Ethica* Pars I — Propositiones (XXIV–XXV), the
  essence/existence arc.

  This file continues `Propositions3.lean` into the P24–P25 arc,
  where the essence–existence distinction becomes load-bearing.
  Idiom mirrors the sibling files: each proof cites the same
  Definition / Axiom / Proposition Spinoza cites, and every
  divergence is tracked in `docs/gaps.md`.

  -- Prop. XXIV --------------------------------------------------------
  The *demonstratio* is one line — *Patet ex definitione 1. Id enim
  cujus natura (in se scilicet considerata) involvit existentiam,
  causa est sui et ex sola suæ naturæ necessitate existit* — Def. I
  only (the task draft's D5/P15 guess is not what the source says).
  Its force against modes rests on a suppressed Def.-I reading: a
  thing whose essence, *considered in itself*, involves existence is
  *causa sui*, hence in se (Def. III); a produced thing (a mode, Def.
  V) is in alio, and A1ₑ makes the halves exclusive. The in-se bridge
  is supplied as the explicit `hD1inSe` hypothesis per §5 — GAP-29,
  A35-candidate.

  -- Prop. XXV --------------------------------------------------------
  Two halves: God is the efficient cause of the existence of things
  AND of their essence. The existence half rides the P16 machinery
  (A27 + the GAP-21 `hbridge`, the `prop_16c1_efficientCause`
  pattern). The essence half needs essence-cause vocabulary the
  register lacked: the new `CausalWorld` field `causeOfEssence`
  (vocabulary, not an axiom — GAP-30). Two routes are mechanised,
  mirroring the two the text offers:
  the scholium's route (P16: essence as well as existence is
  concluded from the divine nature) under the essence-side
  order-of-reasons → causes bridge `hessbridge` — GAP-30,
  A36-candidate; and the *demonstratio*'s own reductio (¬cause of
  essence → A4 → the essence conceivable without God → P15 absurd)
  under the A4-essence bridge `hA4ess` (GAP-30) plus P15's
  conceivability half `hconc` (GAP-19), kept as separate hypotheses
  per the `hpersist`/`hpersistMed` pattern. The corollary
  (particular things are nothing but modes) is proved from P4 + P14;
  the scholium is quoted, not formalised.
-/
import Ethica.Pars1.Definitions
import Ethica.Pars1.Axioms
import Ethica.Pars1.Causation
import Ethica.Pars1.Propositions
import Ethica.Pars1.Ontology2
import Ethica.Pars1.Propositions2
import Ethica.Pars1.Propositions3

namespace Ethica.Pars1

universe u

/-! ### Propositio XXIV -/

section prop_24
variable {Thing : Type u} [EthicaWorld Thing] [Pars1Axioms Thing]
open EthicaWorld

/-- Prop. XXIV — the essence of things produced by God does not
    involve existence.

    LA: *Rerum a Deo productarum essentia non involvit existentiam.*
    EN (Elwes): "The essence of things produced by God does not
    involve existence."

    **Not derivable unconditionally — explicit-hypothesis form
    (gaps.md §5)**. The *demonstratio* is one line: *Patet ex
    definitione 1. Id enim cujus natura (in se scilicet considerata)
    involvit existentiam, causa est sui et ex sola suæ naturæ
    necessitate existit* — Def. I alone. Its force against produced
    things is a suppressed Def.-I reading: a thing whose essence,
    *considered in itself*, involves existence is *causa sui*
    (Def. I), hence in se (the "self" of self-caused, read through
    Def. III); a produced thing is a mode — in alio (Def. V) — and
    A1ₑ makes the halves exclusive, so it cannot also be in se.
    The register commits `causaSui x := involvesExistence x`
    (Def. I, first clause) and only A13's direction
    (`Substance → involvesExistence`); nothing links
    `involvesExistence` back to `inItself`, so a mode with an
    existence-involving essence is a model of the stated register.
    The in-se bridge — `hD1inSe : ∀ x, causaSui x → inItself x` — is
    therefore supplied as the explicit hypothesis per §5 (an
    A35-candidate tracked as GAP-29); the conclusion is then A1ₑ's
    exclusivity applied to the mode's `inAnother` half.

    Note: `causaSui x` unfolds definitionally to `involvesExistence x`
    (Definitions.lean), so `hD1inSe` fires directly on the
    hypothesised `hinv : involvesExistence x`. -/
theorem prop_24
    (hD1inSe : ∀ x : Thing, causaSui x → inItself x)
    (x : Thing) (hmode : Mode x) : ¬ involvesExistence x := by
  intro hinv
  exact Pars1Axioms.ax1_exclusive x ⟨hD1inSe x hinv, hmode.1⟩

/-- Corollary of Prop. XXIV — God is the cause of the *being* of
    things.

    LA: *Hinc sequitur Deum non tantum esse causam ut res incipiant
    existere sed etiam ut in existendo perseverent sive (ut termino
    scholastico utar) Deum esse causam essendi rerum.*
    EN (Elwes): "Hence it follows that God is not only the cause of
    things coming into existence, but also of their continuing in
    existence, that is, in scholastic phraseology, God is cause of
    the being of things (essendi rerum)."

    **Mechanised contrast (the corollary's two committed halves)**:
    for every produced thing `x` (a mode), the essence half — the
    essence involves neither existence nor duration — is mechanised
    on its existence conjunct by `prop_24` (`¬ involvesExistence x`;
    the *duration* conjunct has no primitive — `duratio` is Pars II
    territory, the GAP-25 family); and the positive half — the
    corollary's own citation *ad cujus solam naturam pertinet
    existere (per corollarium I propositionis 14)* — is A13 (P7)
    instantiated on the named God: `causaSui (god hexists)`, exactly
    the *causa-sui* full form (`prop_20_godIsCausaSui`'s content).

    **What is NOT carried** (doc-comment honesty, registry row
    1p24c): the begin/persevere distinction (*"ut res incipiant
    existere ... ut in existendo perseverent"*) needs duration
    machinery the base layer lacks — `Cause` is undifferentiated, so
    the distinction flattens (GAP-25's duration family); the
    *"earum essentia neque suæ existentiæ ... potest esse causa"*
    clause needs essence-cause vocabulary — GAP-30; and the
    *"Deum esse causam essendi rerum"* clause rides the P16c1
    efficient-cause machinery (GAP-21, row 1p16c1) rather than
    restating it here. -/
theorem prop_24c (hexists : ∃ g : Thing, IsGod g)
    (hD1inSe : ∀ x : Thing, causaSui x → inItself x)
    (x : Thing) (hmode : Mode x) :
    ¬ involvesExistence x ∧ causaSui (god hexists) :=
  ⟨prop_24 hD1inSe x hmode,
   Pars1Axioms.ax_substance_involves_existence (god hexists)
     (god_isGod hexists).1⟩

end prop_24

/-! ### Propositio XXV -/

section prop_25
variable {Thing : Type u} [CausalWorld Thing] [CausalAxioms Thing]
open EthicaWorld CausalWorld

/-- Prop. XXV — God is the efficient cause not only of the existence
    of things, but also of their essence.

    LA: *Deus non tantum est causa efficiens rerum existentiæ sed
    etiam essentiæ.*
    EN (Elwes): "God is the efficient cause not only of the
    existence of things, but also of their essence."

    **Two halves, two bridges (explicit-hypothesis form, gaps.md
    §5)**:
    - *Existence half*: exactly the P16 Corollary I machinery —
      A27 (`ax_exNecessitateDivinae`) composed with the GAP-21
      `hbridge` (sequitur → `Cause`), reused from
      `prop_16c1_efficientCause`.
    - *Essence half*: "cause of essence" has no object to attach
      causation to — essences are not Things in the universe — so
      the new `CausalWorld` field `causeOfEssence c x` carries the
      mode-of-causation reading (vocabulary, not an axiom; row
      ont-causeOfEssence). The mechanised route is the *scholium*'s
      own: *"Ex ea [propositione 16] enim sequitur quod ex data
      natura divina tam rerum essentia quam existentia debeat
      necessario concludi"* — from P16, essence as well as existence
      is concluded from the divine nature. A27 delivers the
      follows-from fact; converting it into essence-*causation* is
      the essence-side order-of-reasons → causes identification
      `hessbridge` (`sequiturAbsolutaNatura x → causeOfEssence
      (god hexists) x`) — the same shape as GAP-21's efficient-cause
      bridge, one level up (order of essences vs order of
      existences) — supplied as an explicit hypothesis (an
      A36-candidate tracked as GAP-30).

    The *demonstratio*'s own reductio route (A4 + P15) is mechanised
    separately as `prop_25_essenceCause` (registry row 1p25b); the
    two routes are independent commitments and a caller believing
    only one need not pay for the other. -/
theorem prop_25 (hexists : ∃ g : Thing, IsGod g)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      Cause (god hexists) x)
    (hessbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      causeOfEssence (god hexists) x)
    (x : Thing) (hcadit : caditIntellectumInfinitum x) :
    Cause (god hexists) x ∧ causeOfEssence (god hexists) x :=
  ⟨prop_16c1_efficientCause hexists hbridge x hcadit,
   hessbridge x (CausalAxioms.ax_exNecessitateDivinae x hcadit)⟩

omit [CausalAxioms Thing] in
/-- Prop. XXV — the *demonstratio*'s own reductio route (the essence
    half, audit row 1p25b).

    LA: *Si negas, ergo rerum essentiæ Deus non est causa adeoque
    (per axioma 4) potest rerum essentia sine Deo concipi : atqui
    hoc (per propositionem 15) est absurdum. Ergo rerum etiam
    essentiæ Deus est causa.*
    EN (Elwes): "If this be denied, then God is not the cause of the
    essence of things; and therefore the essence of things can (by
    Ax. iv.) be conceived without God. This (by Prop. xv.) is
    absurd. Therefore, God is the cause of the essence of things."

    **Not derivable unconditionally — explicit-hypothesis form
    (gaps.md §5)**. The reductio needs two commitments the stated
    register does not derive, supplied as *separate* hypotheses per
    the `hpersist`/`hpersistMed` pattern (a caller believing only
    one need not pay for the other):
    - `hA4ess` — the A4-flavoured essence bridge: if God is *not*
      the cause of `x`'s essence, the essence is conceived without
      God. "Conceived without God" is read in the intelligibility
      vocabulary as ¬ `intelligibleThrough x (god hexists)` — not
      conceived through God. Uncommitted (an A36-candidate sibling
      of `hessbridge`) — GAP-30.
    - `hconc` — P15's *conceivability* half: *"nihil sine Deo …
      neque concipi potest"* / *"per solum Deum concipi potest"* —
      everything is intelligible through God (alone). The base
      layer mechanised only the esse half of P15's second conjunct
      (row 1p15b); the conceivability half exceeds the base
      vocabulary — GAP-19 (modal conceivability machinery).

    The proof is then the reductio itself: assume ¬ `causeOfEssence`,
    the essence-bridge yields not-conceived-through-God, and the
    P15 conceivability half contradicts it. Audit row (the 1p15b /
    1p17b pattern) for the *demonstratio* route, registered
    separately from the scholium route of `prop_25`. -/
theorem prop_25_essenceCause (hexists : ∃ g : Thing, IsGod g)
    (hA4ess : ∀ x : Thing, ¬ causeOfEssence (god hexists) x →
      ¬ intelligibleThrough x (god hexists))
    (hconc : ∀ x : Thing, intelligibleThrough x (god hexists)) :
    ∀ x : Thing, causeOfEssence (god hexists) x :=
  fun x => Classical.byContradiction fun hnc =>
    hA4ess x hnc (hconc x)

end prop_25

/-! ### Propositio XXV, Corollary -/

section prop_25c
variable {Thing : Type u} [EthicaWorld Thing] [Pars1Axioms Thing]
open EthicaWorld

/-- Corollary of Prop. XXV — particular things are nothing but
    modifications of the attributes of God.

    LA: *Res particulares nihil sunt nisi Dei attributorum
    affectiones sive modi quibus Dei attributa certo et determinato
    modo exprimuntur.*
    EN (Elwes): "Individual things are nothing but modifications of
    the attributes of God, or modes by which the attributes of God
    are expressed in a fixed and definite manner."

    **Encoding choice (justified)**: the *demonstratio* ("patet ex
    propositione 15 et definitione 5") routes the A1 partition:
    everything is substance or mode (P4), and post-P14 the only
    substance is God himself — so every particular thing, i.e. every
    thing other than God, is a mode. Mechanised hypothesis-free
    (given God's existence, row 1p11's deferred content): P4's
    partition + P14 route the substance case into the identity with
    the named God, which `hnotgod` excludes.

    **What is NOT carried by THIS theorem**: the refinement *"modi
    quibus Dei attributa certo et determinato modo exprimuntur"* —
    modes as attribute-*expressions*. It is mechanised separately, as
    `prop_25c_modiExprimunt` below, now that the relation `exprimit`
    exists (row `ont-exprimit`); the classification half here is
    unchanged and complete.

    **Signature note (Task 12 review fold-in)**: the corollary
    consumes only the base layer (`EthicaWorld` + `Pars1Axioms`) —
    A1's partition and P14 — so it now lives in its own section
    carrying exactly those instances, rather than inheriting the
    unused `[CausalWorld Thing]` / `[CausalAxioms Thing]` section
    binders of the P25 block. -/
theorem prop_25c (hexists : ∃ g : Thing, IsGod g)
    (x : Thing) (hnotgod : ¬ x = god hexists) : Mode x := by
  rcases prop_4_partition x with hsub | hmod
  · exact absurd (prop_14_onlyGodIsSubstance (god hexists)
      (god_isGod hexists) x hsub) hnotgod
  · exact hmod

/-- **1p25c, the expression half — modes express the attributes of God**
    (registry row `1p25c-exprimit`).

    LA (whole corollary, verbatim): *"Res particulares nihil sunt nisi
    Dei attributorum affectiones sive modi quibus Dei attributa certo
    et determinato modo exprimuntur."*
    Demonstratio (whole, verbatim): *"patet ex propositione 15 et
    definitione 5."*

    **Kernel facts.** The conclusion is `Mode x ∧ ∃ a, Attribute a
    (god hexists) ∧ exprimit x a ∧ expressesEternalEssence a`. Its
    first conjunct is `prop_25c`'s DERIVED classification, and its last
    is Def. VI's fourth conjunct applied to the attribute (`IsGod`'s
    `∀ a, Attribute a g → expressesEternalEssence a`) — neither is
    assumed here. Its middle conjunct is the corollary's own
    expression clause, carried by the relation `exprimit` (row
    `ont-exprimit`).

    **The priced step, per GAP-46's rule.** The relation exists; the
    STEP from `Mode y` to *"`y` expresses some attribute of God"* is
    NOT derivable from it — `exprimit` is unconstrained vocabulary, and
    D5 defines a mode as *"id quod in alio est"* without naming an
    attribute it expresses. So that single step travels as the named
    §5 hypothesis `hmodiExprimit` (GAP-48), universal because *"patet"*
    is universal: the corollary claims it of *res particulares* as a
    class. The demonstratio's *per propositionem 15* route (whatever is,
    is in God) supplies the *in alio* side but not the *expressions*
    side, and *per definitionem 5* supplies only `Mode`. This is
    therefore case (i) of GAP-46's rule — a missing commitment, priced —
    and not case (ii): the vocabulary it needs is now present.

    **Why the `expressesEternalEssence a` conjunct is in the
    conclusion** — it appears in neither 1p25c's Latin nor the
    demonstratio's *patet*, so it needs an accounting. It is there
    because `Attribute a (god hexists)` carries NO essence content on
    this register: `intellectPerceivesAsEssence` is unconstrained
    vocabulary, so "attribute of God" would otherwise be a bare
    relational tag with nothing of Def. VI in it. The conjunct states
    the clause that makes the tag mean what Def. VI says an attribute
    is, and it is not idle: `prop_36`'s step-2 bridge
    (`hpotentiaExprimit`) now CONSUMES it as an antecedent, since 1p34
    substitutes the divine ESSENCE for the divine power. It is
    therefore neither decoration nor a second result — dropping it
    would leave Def. VI's fourth leg with no consumer anywhere in the
    development, which is exactly the state review of `eafd37c`
    flagged as an unposed leg (D21, GAP-48's resolution path).

    **Not formalised, disclosed**: *"certo et determinato modo"* — the
    determinacy of the expression is carried by the relation's name and
    the citation, with no mode-of-expression operator in the register
    (the same flattening as `exprimitPotentiam`, row
    ont3-exprimitPotentiam). -/
theorem prop_25c_modiExprimunt (hexists : ∃ g : Thing, IsGod g)
    (x : Thing) (hnotgod : ¬ x = god hexists)
    (hmodiExprimit : ∀ y : Thing, Mode y →
      ∃ a : Thing, Attribute a (god hexists) ∧ exprimit y a) :
    Mode x ∧ ∃ a : Thing, Attribute a (god hexists) ∧ exprimit x a
      ∧ expressesEternalEssence a := by
  have hx : Mode x := prop_25c hexists x hnotgod
  obtain ⟨a, hattr, hexpr⟩ := hmodiExprimit x hx
  exact ⟨hx, a, hattr, hexpr, (god_isGod hexists).2.2.2 a hattr⟩

/-! ## Propositio XXV, Scholium — quoted, not formalised

  LA: *Hæc propositio clarius sequitur ex propositione 16. Ex ea
  enim sequitur quod ex data natura divina tam rerum essentia quam
  existentia debeat necessario concludi et ut verbo dicam eo sensu
  quo Deus dicitur causa sui, etiam omnium rerum causa dicendus est,
  quod adhuc clarius ex sequenti corollario constabit.*
  EN (Elwes): "This proposition follows more clearly from Prop.
  xvi. For it is evident thereby that, given the divine nature, the
  essence of things must be inferred from it, no less than their
  existence — in a word, God must be called the cause of all
  things, in the same sense as he is called the cause of himself.
  This will be made still clearer by the following corollary."

  The scholium's content — essence as well as existence concluded
  from the divine nature; God cause of all things in the same sense
  as *causa sui* — is exactly what the essence-half mechanisation
  (row 1p25) rides; the *eo sensu quo Deus dicitur causa sui* clause
  is the essence-side reading whose identification is priced at
  GAP-30. Quotation, not mechanisation. Registry row 1p25s (the
  1p19n pattern). -/

end prop_25c

end Ethica.Pars1

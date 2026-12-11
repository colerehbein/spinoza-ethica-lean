/-
  Spinoza, *Ethica* Pars I — Propositiones (XXXII–XXXVI), closing
  Part I: the will's necessity, the impossibility of an alternative
  production, divine power, and universal productivity.

  This file continues `Propositions6.lean` into the P32–P36 arc,
  which closes Pars I's proposition list. Idiom mirrors the sibling
  files: each proof cites the same Definition / Axiom / Proposition
  Spinoza cites, and every divergence is tracked in `docs/gaps.md`.

  -- Prop. XXXII --------------------------------------------------------
  The statement classifies the will in Def. VII's vocabulary: *not*
  a free cause, only a necessary one. The mechanisation is honest
  about the split:
  - the *non-libera* half: a volition is a mode of thought (P31's
    classification), so under the GAP-23 converse bridge
    (`hD7only`: freedom is substance-exclusive) it cannot be
    `Free` — Def. VII's existence-clause vocabulary. The *cause*
    half of "causa libera" (a free CAUSE, not merely a free thing)
    needs the agency machinery — GAP-9, as in P17c2;
  - the *necessaria* half: Def. VII's right disjunct ("ab alio
    determinatur") read in the `Cause` vocabulary — the P29
    machinery (the unconditional GAP-24 coverage `hcover` + the
    GAP-21 `hbridge`) delivers God's determination for every
    thing, will included.
  Corollary I ("God does not act from freedom of the will") needs
  the acting-side reading — GAP-9; quoted, not formalised. Corollary
  II (will and intellect relate to God as all natural things) is
  mechanised as the P29 machinery instantiated on the thought-mode
  aliases (row 1p32c2).

  -- Prop. XXXIII -------------------------------------------------------
  Genuinely modal: the counterfactual ("could not have been produced
  otherwise") exceeds the register's vocabulary — the conditional
  "if things could have been of another nature, God's nature would
  be other" has no encoding in either the base layer or the modal
  layer (new GAP-35). What the demonstratio *terminates* in is
  mechanised: the P14 Corollary I uniqueness reductio — any second
  god collapses into the named God — plus the necessity premises
  (rows 1p16 / 1p29). A selective S5 fragment is mechanised in
  `ModalForm.lean` (`prop_33_productionAtEveryWorld`: production by
  God is world-invariant, A21) — the *order*-clause and the
  counterfactual stay GAP'd (GAP-35). Both scholia are
  quoted-not-formalised (the 1p19n pattern); scholium I's
  contingent/necessary/impossible definitions are GAP-33's
  contingency-vocabulary territory.

  -- Prop. XXXIV --------------------------------------------------------
  "Dei potentia est ipsa ipsius essentia." The new vocabulary
  `PotentiaDei` (Ontology2, row ont-PotentiaDei) packages the
  demonstratio's own reading — "potentia Dei qua ipse et omnia sunt
  et agunt" — as causa-sui self-sustenance (Def. I) plus universal
  causation (the P16c1 machinery). The theorem derives power from
  the essence's necessity (A13 / P11 + P16 machinery), which is the
  demonstratio's derivation; the full identity (power as an object
  identical with essence) flattens — essences are not Things
  (GAP-30's machinery note).

  -- Prop. XXXV ---------------------------------------------------------
  "Quicquid concipimus in Dei potestate esse, id necessario est."
  The conception half ("concipimus") properly needs the A6
  idea/ideatum machinery — GAP-34; the mechanised antecedent is
  P16's gloss `caditIntellectumInfinitum` (priced from the
  antecedent, no monism collapse). The necessity half composes A27
  (Prop. XVI) with the GAP-27 persistence hypothesis into the
  flattened essential-existence reading (`Eternal`); the modal S5
  fragment (`prop_35_necessaryExistence`: existence at every world,
  via A21 + A3-first-clause) restores the necessitation reading.

  -- Prop. XXXVI --------------------------------------------------------
  "Nihil existit ex cujus natura aliquis effectus non sequatur."
  The "existit" antecedent is absorbed per the P27/P30 precedent
  (under P15's monism every thing is in scope). The demonstratio's
  route — x expresses the divine power (P34's identification) in a
  determinate way, hence (per P16) some effect follows from it —
  needs the essence→effect productivity bridge
  (`hproductivity`: sequiturAbsolutaNatura x → ∃ y, Cause x y),
  a fresh §5 commitment — GAP-36, A41-candidate. The "expression"
  half ("certo et determinato modo exprimuntur") awaits the
  hasAttribute machinery — GAP-16.
-/
import Ethica.Pars1.Definitions
import Ethica.Pars1.Axioms
import Ethica.Pars1.Causation
import Ethica.Pars1.Propositions
import Ethica.Pars1.Ontology2
import Ethica.Pars1.Propositions2
import Ethica.Pars1.Propositions3
import Ethica.Pars1.Propositions4
import Ethica.Pars1.Propositions5
import Ethica.Pars1.Propositions6

namespace Ethica.Pars1

universe u

/-! ### Propositio XXXII -/

section prop_32
variable {Thing : Type u} [EthicaWorld Thing] [Pars1Axioms Thing]
open EthicaWorld

/-- Prop. XXXII — the *non-libera* half: the will cannot be called
    a free cause.

    LA: *Voluntas non potest vocari causa libera sed tantum
    necessaria.*
    EN (Elwes): "Will cannot be called a free cause, but only a
    necessary cause."

    **Explicit-hypothesis form (gaps.md §5)**: the GAP-23 converse
    bridge `hD7only` — freedom is substance-exclusive (`freelyExistent
    x → Substance x`) — is the §5 hypothesis that makes Def. VII's
    classification bite. Route: a volition is a mode of thought
    (P31's classification: `Will` unfolds to `NaturaNaturata`, whose
    first conjunct is `Mode x`); a free thing is a substance
    (`hD7only`); P1's disjointness excludes the conjunction. So the
    will cannot be free in Def. VII's sense.

    **What is NOT carried**: the *cause* half of "causa libera" —
    being a free CAUSE of something, not merely free — needs the
    agency/acting machinery (GAP-9, exactly as in P17c2's cause
    half); and the demonstratio's finite/infinite volition
    distinction rides the mode-classification (GAP-16). The
    *necessaria* half is row 1p32b. -/
theorem prop_32_willNotFree (hexists : ∃ g : Thing, IsGod g)
    (hD7only : ∀ x : Thing, freelyExistent x → Substance x)
    (x : Thing) (hwill : Will hexists x) : ¬ Free x :=
  fun hfree =>
    prop_1_substanceDisjointFromModes x (hD7only x hfree) hwill.1

/-! ## Propositio XXXII, Corollary I — quoted, not formalised

  LA: *Hinc sequitur IÉ Deum non operari ex libertate voluntatis.*
  EN (Elwes): "Hence it follows, first, that God does not act
  according to freedom of the will."

  The corollary's negative core — no volition is free — is exactly
  row 1p32 (`prop_32_willNotFree`); the "operari ex libertate"
  reading (God's ACTING from will-freedom) needs the agency
  machinery (GAP-9, Def. VII's second clause), as in P17's acting
  half. Quotation, not mechanisation. Registry row 1p32c1 (the
  1p19n pattern). -/

end prop_32

section prop_32b
variable {Thing : Type u} [CausalWorld Thing] [CausalAxioms Thing]
open EthicaWorld CausalWorld

/-- Prop. XXXII — the *necessaria* half (audit row 1p32b, the
    1p15b pattern).

    LA: *… sed tantum necessaria …*
    EN (Elwes): "… but only a necessary cause."

    Def. VII's right disjunct — *necessaria autem, vel potius
    coacta, quae ab alio determinatur ad existendum et operandum
    certa ac determinata ratione* — read in the `Cause` vocabulary:
    the will is determined by another. The P29 machinery (the
    unconditional GAP-24 coverage `hcover` composed with P15 +
    A27, and the GAP-21 `hbridge`) delivers God's determination for
    every thing, will included — the demonstratio's own route
    ("Quocunque igitur modo sive finita sive infinita concipiatur,
    causam requirit a qua ad existendum et operandum determinetur").

    Same hypothesis set as row 1p29 (`hcover` — GAP-24, A31-candidate;
    `hbridge` — GAP-21, A28-candidate); one §5 hypothesis set per
    caller. -/
theorem prop_32_willNecessary (hexists : ∃ g : Thing, IsGod g)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      Cause (god hexists) x)
    (hcover : ∀ x : Thing, InGod hexists x →
      caditIntellectumInfinitum x)
    (x : Thing) (_hwill : Will hexists x) :
    Cause (god hexists) x :=
  (prop_29_allDeterminedByDivineNature hexists hbridge hcover x).2

/-- Prop. XXXII, Corollary II — will and intellect relate to God's
    nature as all natural things do (audit row 1p32c2).

    LA: *Sequitur IIÉ voluntatem et intellectum ad Dei naturam ita
    sese habere ut motus et quies et absolute ut omnia naturalia
    quæ (per propositionem 29) a Deo ad existendum et operandum
    certo modo determinari debent.*
    EN (Elwes): "It follows, secondly, that will and intellect
    stand in the same relation to the nature of God as do motion,
    and rest, and absolutely all natural phenomena, which must be
    conditioned by God (Prop. xxix.) to exist and act in a
    particular manner."

    The "same relation" is the P29 machinery instantiated on the
    thought-mode aliases (P31's co-listing): for `x` that is
    intellect or will, `x` follows from the absolute nature and is
    God-caused — exactly what P29 delivers for *everything*. The
    motion-and-rest comparison itself is quotation (no motion
    vocabulary in the register). -/
theorem prop_32c2_intellectWillLikeAllNature
    (hexists : ∃ g : Thing, IsGod g)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      Cause (god hexists) x)
    (hcover : ∀ x : Thing, InGod hexists x →
      caditIntellectumInfinitum x)
    (x : Thing) (_h : Intellect hexists x ∨ Will hexists x) :
    sequiturAbsolutaNatura x ∧ Cause (god hexists) x :=
  prop_29_allDeterminedByDivineNature hexists hbridge hcover x

end prop_32b

/-! ### Propositio XXXIII -/

section prop_33
variable {Thing : Type u} [EthicaWorld Thing] [Pars1Axioms Thing]
open EthicaWorld

/-- Prop. XXXIII — the demonstratio's terminal reductio step: there
    is no second god (any `IsGod` coincides with the named God).

    LA: *Res nullo alio modo neque alio ordine a Deo produci
    potuerunt quam productæ sunt.*
    EN (Elwes): "Things could not have been brought into being by
    God in any manner or in any order different from that which has
    in fact obtained."

    **Encoding choice (justified)**: the *demonstratio*'s route is
    genuinely counterfactual — "si res alterius naturæ potuissent
    esse vel alio modo ad operandum determinari … Dei etiam natura
    alia posset esse quam jam est" — and that conditional exceeds
    both the base layer and the modal layer's vocabulary (no
    counterfactual connective, no "divine nature otherwise" object;
    new GAP-35). What the demonstratio *terminates* in is
    mechanised here: "consequenter duo vel plures possent dari
    Dii, quod (per corollarium I propositionis 14) est absurdum" —
    the P14 Corollary I uniqueness routed through the named witness
    (`god_unique`): any `IsGod` witness IS God. The necessity
    premises ("res omnes ex data Dei natura necessario sequutæ
    sunt (per propositionem 16) et ex necessitate naturæ Dei
    determinatæ … (per propositionem 29)") are already mechanised
    at rows 1p16 / 1p29; the S5 fragment — production by God is
    world-invariant — is `prop_33_productionAtEveryWorld`
    (`ModalForm.lean`, row mprop_33). -/
theorem prop_33_noSecondGod (hexists : ∃ g : Thing, IsGod g)
    (g' : Thing) (hg' : IsGod g') : g' = god hexists :=
  god_unique hexists g' hg'

/-! ## Propositio XXXIII, Scholium I — quoted, not formalised

  LA: *Quoniam his luce meridiana clarius ostendi nihil absolute in
  rebus dari propter quod contingentes dicantur, explicare jam
  paucis volo quid nobis per contingens erit intelligendum sed
  prius quid per necessarium et impossibile. Res aliqua necessaria
  dicitur vel ratione suæ essentiæ vel ratione causæ. … At res
  aliqua nulla alia de causa contingens dicitur nisi respectu
  defectus nostræ cognitionis.*
  EN (Elwes): "As I have thus shown, more clearly than the sun at
  noonday, that there is nothing to justify us in calling things
  contingent, I wish to explain briefly what meaning we shall
  attach to the word contingent …" etc.

  The scholium's necessary/impossible/contingent definitions are
  exactly the contingency/necessity modal vocabulary the base
  layer lacks — the GAP-33 machinery note is this scholium's own
  territory (its epistemic reading of "contingens", "respectu
  defectus nostræ cognitionis", additionally needs the idea/
  ideatum machinery — GAP-34's family). Quotation, not
  mechanisation. Registry row 1p33s1 (the 1p19n pattern). -/

/-! ## Propositio XXXIII, Scholium II — quoted, not formalised

  LA: *Ex præcedentibus clare sequitur res summa perfectione a Deo
  fuisse productas quandoquidem ex data perfectissima natura
  necessario secutæ sunt. … Fateor hanc opinionem quæ omnia
  indifferenti cuidam Dei voluntati subjicit … minus a vero
  aberrare quam illorum qui statuunt Deum omnia sub ratione boni
  agere.*
  EN (Elwes): "It clearly follows from what we have said, that
  things have been brought into being by God in the highest
  perfection …" etc.

  The scholium's anti-absolute-will argument rides Def. VII's
  vocabulary whose bridges are GAP-23's (`hD7bridge` / `hD7only`),
  and its perfection-vs-alternative-production step is the same
  counterfactual conditional as the proposition itself — GAP-35.
  Quotation, not mechanisation. Registry row 1p33s2 (the 1p19n
  pattern). -/

end prop_33

/-! ### Propositio XXXIV -/

section prop_34
variable {Thing : Type u} [CausalWorld Thing] [CausalAxioms Thing]
open EthicaWorld CausalWorld

/-- Prop. XXXIV — God's power is God's essence: the divine power,
    read as the demonstratio's "potentia Dei qua ipse et omnia sunt
    et agunt", is derived from the essence's necessity alone.

    LA: *Dei potentia est ipsa ipsius essentia.*
    EN (Elwes): "God's power is identical with his essence."

    **Encoding choice (justified)**: the register has no power
    primitive; the new `PotentiaDei` vocabulary (Ontology2, row
    ont-PotentiaDei) packages the demonstratio's own reading —
    *ex sola enim necessitate Dei essentiæ sequitur Deum esse
    causam sui (per propositionem 11) et (per propositionem 16
    ejusque corollarium) omnium rerum. Ergo potentia Dei qua ipse
    et omnia sunt et agunt, est ipsa ipsius essentia* — as
    causa-sui self-sustenance (Def. I via A13 / P7) plus universal
    causation (P16 Corollary I machinery). The theorem IS the
    demonstratio's derivation: from the divine essence's necessity
    to the two power-facts. Same hypothesis set as rows 1p29 /
    1p32b (`hcover` — GAP-24; `hbridge` — GAP-21).

    **What is NOT carried**: the full identity claim ("potentia EST
    ipsa ipsius essentia") as an identification between two
    objects — essences are not Things in the universe (the GAP-30
    machinery note), so the essence side has no object to be
    identical with; the mechanised content is the derivational
    direction (essence → power) in the packaged vocabulary. The
    "et agunt" (acting) clause is agency territory (GAP-9). -/
theorem prop_34_potentiaEssentia (hexists : ∃ g : Thing, IsGod g)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      Cause (god hexists) x)
    (hcover : ∀ x : Thing, InGod hexists x →
      caditIntellectumInfinitum x) :
    PotentiaDei hexists := by
  refine ⟨Pars1Axioms.ax_substance_involves_existence (god hexists)
    (god_isGod hexists).1, ?_⟩
  intro x
  exact hbridge x
    (CausalAxioms.ax_exNecessitateDivinae x
      (hcover x (prop_15_omneInDeo hexists x)))

end prop_34

/-! ### Propositio XXXV -/

section prop_35
variable {Thing : Type u} [CausalWorld Thing] [CausalAxioms Thing]
open EthicaWorld CausalWorld

/-- Prop. XXXV — whatever is conceived in God's power, necessarily
    exists (the flattened essential-existence reading).

    LA: *Quicquid concipimus in Dei potestate esse, id necessario
    est.*
    EN (Elwes): "Whatsoever we conceive to be in the power of God,
    necessarily exists."

    **Encoding choice (justified)**: the conception half
    ("concipimus") properly needs the A6 idea/ideatum machinery —
    GAP-34; the mechanised antecedent is P16's own gloss
    `caditIntellectumInfinitum` ("omnia quæ sub intellectum
    infinitum cadere possunt"), priced *from the antecedent* — no
    monism collapse, no dead-antecedent absorption (the demonstratio
    routes "in Dei potestate" through P34's essence-identification
    and then "ex ea necessario sequatur", i.e. through A27's
    follows-from relation). The necessity half composes A27
    (Prop. XVI) with the GAP-27 persistence hypothesis `hpersist`
    (A33-candidate: what follows from the absolute nature involves
    existence) into the base layer's flattened essential-existence
    reading (`Eternal`, A32).

    **What is NOT carried**: the modal necessitation ("id necessario
    est" as existence at every world) is the S5 fragment
    `prop_35_necessaryExistence` (`ModalForm.lean`, row mprop_35);
    the conception half itself awaits Pars II — GAP-34. -/
theorem prop_35_conceivedNecessary (x : Thing)
    (hcadit : caditIntellectumInfinitum x)
    (hpersist : ∀ y : Thing, sequiturAbsolutaNatura y →
      involvesExistence y) : Eternal x :=
  prop_21_eternal hpersist x
    (CausalAxioms.ax_exNecessitateDivinae x hcadit)

end prop_35

/-! ### Propositio XXXVI -/

section prop_36
variable {Thing : Type u} [CausalWorld Thing] [CausalAxioms Thing]
open EthicaWorld CausalWorld

/-- Prop. XXXVI — nothing exists from whose nature some effect does
    not follow: every thing is productive.

    LA: *Nihil existit ex cujus natura aliquis effectus non
    sequatur.*
    EN (Elwes): "There is no cause from whose nature some effect
    does not follow."

    **Encoding choice (justified)**: the "existit" antecedent is
    absorbed per the P27/P30 precedent — under P15's monism every
    thing is in scope, so the theorem is stated unconditionally
    with disclosure. The demonstratio's route: everything expresses
    God's essence in a certain and determinate way (P25c), i.e.
    (per P34) expresses the divine power which is cause of all
    things; hence (per P16) some effect follows from it. The
    missing link is the *essence→effect productivity bridge*
    `hproductivity` — from the follows-from fact to x's own
    effectivity (`sequiturAbsolutaNatura x → ∃ y, Cause x y`) — a
    fresh §5 commitment (GAP-36, A41-candidate: the demonstratio's
    own "adeoque (per propositionem 16) ex eo aliquis effectus
    sequi debet", the definitional-consequence principle applied to
    determinate expressions of the divine nature, one level down
    from A27's GAP-17 crunch).

    **What is NOT carried**: the "expression" half ("certo et
    determinato modo exprimuntur") needs the hasAttribute
    machinery (GAP-16); "effectus" is read in the `Cause`
    vocabulary (x causes some y), the sequitur-family refinement
    awaiting the parameterised machinery (GAP-18's family). -/
theorem prop_36_effectFollows (hexists : ∃ g : Thing, IsGod g)
    (hcover : ∀ x : Thing, InGod hexists x →
      caditIntellectumInfinitum x)
    (hproductivity : ∀ x : Thing, sequiturAbsolutaNatura x →
      ∃ y : Thing, Cause x y)
    (x : Thing) : ∃ y : Thing, Cause x y :=
  hproductivity x
    (CausalAxioms.ax_exNecessitateDivinae x
      (hcover x (prop_15_omneInDeo hexists x)))

end prop_36

end Ethica.Pars1

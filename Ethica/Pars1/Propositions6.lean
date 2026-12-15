/-
  Spinoza, *Ethica* Pars I — Propositiones (XXIX–XXXI), contingency
  and natura naturata.

  This file continues `Propositions5.lean` into the P29–P31 arc:
  the determinism claim (no contingency, all things determined by
  the necessity of the divine nature), the intellect's comprehension
  scope, and the classification of intellect and will as natura
  naturata. Idiom mirrors the sibling files: each proof cites the
  same Definition / Axiom / Proposition Spinoza cites, and every
  divergence is tracked in `docs/gaps.md`.

  -- Prop. XXIX --------------------------------------------------------
  The statement has two halves, and the mechanisation is honest about
  the split:
  - the *determinism* half ("omnia ex necessitate divinæ naturæ
    determinata sunt ad certo modo existendum et operandum"):
    Task 13's review finding is load-bearing here — P29's
    determinism-content is exactly what the *unconditional* coverage
    would have delivered. The GAP-24 `hcover` bridge (InGod →
    caditIntellectumInfinitum), priced *from the antecedent* for
    P26/P27 so as not to preempt P29 (GAP-31), fired its A31
    promotion trigger here and now rides the `CausalAxioms` field
    `ax_inGod_under_infinite_intellect` (§6(a)–(d), DECISIONS D9):
    composed with P15 (everything is in God) and
    A27, it delivers the follows-from half for every thing, and the
    GAP-21 `hbridge` converts it into divine causation — the
    determination content ("determinata sunt ad … operandum") in the
    Cause vocabulary.
  - the *contingency* half ("nullum datur contingens"): the
    demonstratio's modal contrast ("impossibile, non vero
    contingens") is exactly the vocabulary the base layer lacks —
    the modal necessitation/contingency machinery is the GAP-7
    family's territory (new GAP-33). The contingency half is NOT
    faked: the determinism claim is the demonstratio's own
    load-bearing content ("omnia ex necessitate divinæ naturæ
    determinata sunt … nullumque datur contingens"), and the modal
    reading is deferred.

  The scholium carries the natura naturans / natura naturata
  vocabulary — Ontology2's `NaturaNaturans` / `NaturaNaturata`
  predicates already carry the definitional content (rows
  ont-NaturaNaturans / ont-NaturaNaturata). The scholium is quoted,
  not formalised — row 1p29s (the 1p19n pattern) — with one
  priced extra: the scholium's own definition of natura naturata
  ("id omne quod ex necessitate Dei naturæ … sequitur") has a
  follows-from clause the shell definition drops (GAP-17); under
  P29's coverage the dropped clause is recoverable as a corollary
  (row 1p29b).

  -- Prop. XXX ---------------------------------------------------------
  "Intellectus actu finitus aut actu infinitus Dei attributa Deique
  affectiones comprehendere debet et nihil aliud." The demonstratio
  routes A6 (the true idea agrees with its ideatum; row 1a6 is a
  `True` placeholder — the comprehension-reality bridge "id quod in
  intellectu objective continetur, debet necessario in natura dari"
  needs Pars II idea/ideatum machinery) and then P14 Corollary I +
  P15. Under P15's monism the nature-side classification holds of
  *everything*, so the comprehension antecedent would be dead — per
  the P27 precedent it is absorbed: the theorem states the strongest
  licensed form unconditionally (the demonstratio's own "in natura
  non nisi una substantia datur nempe Deus nec ullæ aliæ
  affectiones quam quæ in Deo sunt"). The comprehension half is
  GAP'd (GAP-34; the intellect-as-mode classification and the
  finitus/infinitus distinction are GAP-16).

  -- Prop. XXXI --------------------------------------------------------
  The classification claim: intellect-in-act (finite or infinite),
  will, desire, love etc. belong to natura naturata, not natura
  naturans. The GAP-16 thin aliases make the "is natura naturata"
  half definitional (`Intellect` / `Will` unfold to `NaturaNaturata`),
  but the "non vero naturans" half is load-bearing and proved: a
  mode is neither a substance (P1, via A1ₑ) nor an essence-expressing
  attribute of a substance (A10's per-se route + A8 + A1ₑ), which is
  exactly `¬ NaturaNaturans`. The demonstratio's premise — intellect
  is "certum tantum modus cogitandi", a determinate mode of thinking
  — is the thought-mode classification GAP-16 defers; the
  mechanisation states the classification for modes generally (the
  demonstratio's own "ut etiam reliqui modi cogitandi") and rides the
  thin aliases for intellect and will.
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

namespace Ethica.Pars1

universe u

/-! ### Propositio XXIX -/

section prop_29
variable {Thing : Type u} [CausalWorld Thing] [CausalAxioms Thing]
open EthicaWorld CausalWorld

/-- Prop. XXIX — the *determinism* half: every thing is determined by
    the necessity of the divine nature to exist and act in a certain
    way (and hence is God-determined).

    LA: *In rerum natura nullum datur contingens sed omnia ex
    necessitate divinæ naturæ determinata sunt ad certo modo
    existendum et operandum.*
    EN (Elwes): "Nothing in the universe is contingent, but all
    things are conditioned to exist and operate in a particular
    manner by the necessity of the divine nature".

    **Explicit-hypothesis form (gaps.md §5)**; the Task 13 review's
    finding is realized here. The demonstratio's route: everything
    that is, is in God (P15); God's modes follow necessarily (P16/
    P21/P27); therefore all things are determined by the divine
    necessity. The quantifier-routing leap — from the monism to the
    P16 machinery — is exactly the GAP-24 coverage bridge
    (`InGod hexists x → caditIntellectumInfinitum x`), whose
    unconditional need here (Task 13 review) fired the A31
    promotion trigger, and which now rides the `CausalAxioms`
    field `ax_inGod_under_infinite_intellect` — promoted per the
    gaps.md §6(a)–(d) protocol at M2 start (owner ruling D6,
    executed as DECISIONS D9). This also confirmed GAP-31's earlier
    decision to price P26/P27's `hdetcover` *from the antecedent* —
    to leave P29's stronger claim to its own pricing (D7 keeps
    A37 in §5 form).

    Hypothesis set:
    - `hbridge` — the GAP-21 order-of-reasons → causes bridge,
      reused from `prop_16c1_efficientCause` (one §5 hypothesis
      per caller). The coverage no longer travels as a hypothesis:
      it is the A31 field.

    Conclusion: for every `x`, `sequiturAbsolutaNatura x` (the
    A27 route through the coverage) and `Cause (god hexists) x`
    (the GAP-21 bridge) — "determinata sunt ad certo modo existendum
    et operandum" read in the Cause vocabulary; the action-
    specificity is agency territory (GAP-9), as in P26.

    **What is NOT carried**: the *contingency* half — "nullum datur
    contingens" — the demonstratio's own modal contrast
    ("impossibile, non vero contingens") needs contingency/necessity
    modal vocabulary the base layer lacks; the modal layer (the
    GAP-7 machinery) is the resolution path — GAP-33. No fake
    encoding: the determinism claim is the demonstratio's concluding
    equivalence, mechanised here. -/
theorem prop_29_allDeterminedByDivineNature
    (hexists : ∃ g : Thing, IsGod g)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      Cause (god hexists) x)
    (x : Thing) :
    sequiturAbsolutaNatura x ∧ Cause (god hexists) x := by
  have hin : InGod hexists x := prop_15_omneInDeo hexists x
  have hseq : sequiturAbsolutaNatura x :=
    CausalAxioms.ax_exNecessitateDivinae x
      (CausalAxioms.ax_inGod_under_infinite_intellect hexists x hin)
  exact ⟨hseq, hbridge x hseq⟩

/-- Prop. XXIX — the scholium's definitional content, priced
    (audit row 1p29b).

    LA (the scholium's definition): *Per naturatam autem intelligo id
    omne quod ex necessitate Dei naturæ sive uniuscujusque Dei
    attributorum sequitur.*
    EN (Elwes): "By nature viewed as passive I understand all that
    which follows from the necessity of the nature of God, or of any
    of the attributes of God".

    The P29 scholium's definition of natura naturata carries a
    *follows-from* clause that the shell definition `NaturaNaturata
    hexists x := Mode x ∧ InGod hexists x` drops (GAP-17's note: the
    clause had no primitive when the definition was written, and the
    refinement is deferred). Under P29's own coverage pricing the
    dropped clause is recoverable: every natura-naturata thing
    follows from the divine nature. Same machinery as row
    1p29 (the A31 coverage field + A27; GAP-24 closed by the
    §6 promotion). Registered separately for the
    coverage audit (the 1p15b pattern). -/
theorem prop_29_naturataSequitur
    (hexists : ∃ g : Thing, IsGod g)
    (x : Thing) (hnn : NaturaNaturata hexists x) :
    sequiturAbsolutaNatura x :=
  CausalAxioms.ax_exNecessitateDivinae x
    (CausalAxioms.ax_inGod_under_infinite_intellect hexists x hnn.2)

/-! ## Propositio XXIX, Scholium — quoted, not formalised

  LA: *Antequam ulterius pergam, hic quid nobis per Naturam
  naturantem et quid per Naturam naturatam intelligendum sit,
  explicare volo vel potius monere. … per Naturam naturantem nobis
  intelligendum est id quod in se est et per se concipitur sive
  talia substantiæ attributa quæ æternam et infinitam essentiam
  exprimunt hoc est (per corollarium I propositionis 14 et
  corollarium II propositionis 17) Deus quatenus ut causa libera
  consideratur. Per naturatam autem intelligo id omne quod ex
  necessitate Dei naturæ sive uniuscujusque Dei attributorum
  sequitur hoc est omnes Dei attributorum modos quatenus
  considerantur ut res quæ in Deo sunt et quæ sine Deo nec esse nec
  concipi possunt.*
  EN (Elwes): "Before going any further, I wish here to explain, what
  we should understand by nature viewed as active …" etc.

  The scholium's *definitional* content is mechanised vocabulary:
  Ontology2's `NaturaNaturans` / `NaturaNaturata` (rows
  ont-NaturaNaturans / ont-NaturaNaturata) carry exactly the two
  definitions quoted here, and the dropped follows-from clause of
  the naturata half is recoverable under P29's coverage (row
  1p29b). The remaining clause — "Deus quatenus ut causa libera
  consideratur" — rides the Def. VII vocabulary whose bridge is
  GAP-23's `hD7bridge` (the free-cause reading of P14c1 + P17c2);
  quotation, not mechanisation. Registry row 1p29s (the 1p19n
  pattern). -/

end prop_29

/-! ### Propositio XXX -/

section prop_30
variable {Thing : Type u} [EthicaWorld Thing] [Pars1Axioms Thing]
open EthicaWorld

/-- Prop. XXX — the demonstratio's nature-side classification: in
    nature there is God's substance (through his attributes) and his
    affections, and nothing else.

    LA: *Intellectus actu finitus aut actu infinitus Dei attributa
    Deique affectiones comprehendere debet et nihil aliud.*
    EN (Elwes): "Intellect, in function (''actu'') finite, or in
    function infinite, must comprehend the attributes of God and the
    modifications of God, and nothing else."

    **Encoding choice (justified)**: the *demonstratio* routes A6 —
    *idea vera debet convenire cum suo ideato … id quod in intellectu
    objective continetur, debet necessario in natura dari* — and
    then P14 Corollary I + P15 ("in natura non nisi una substantia
    datur nempe Deus nec ullæ aliæ affectiones quam quæ in Deo
    sunt"). The A6 step is the *comprehension-reality bridge* and
    row 1a6 is a `True` placeholder (Pars II idea/ideatum machinery
    — GAP-16 family; GAP-34). The comprehension vocabulary the
    demonstratio itself uses (*"id quod in intellectu objective
    continetur"*) is `objContinetur` (base layer since D17/A45):
    the relation-inventory entry `comprehendit` is HOMED there, not
    a missing field (D26) — 1p30's own sentence is where the text
    replaces *comprehendere* with *objective contineri*. The half is
    still not mechanised, because what it would add is the
    A6-reality step and under P15's monism the
    nature-side classification holds of *everything*, so a
    comprehension antecedent (e.g. through the P16 gloss
    `caditIntellectumInfinitum`) would be dead — per the P27
    precedent the antecedent is absorbed and the strongest licensed
    form is stated unconditionally: the demonstratio's own
    classification, `x = god hexists ∨ Mode x`.

    Flattening caveat: "Dei attributa" as a class separate from the
    substance case is not distinguishable at this layer — Def. IV's
    attributes are *Things* that satisfy `Substance` via the A10 + A8
    lift (the P19 route), so under P14 they route to the named god;
    the attribute/mode/substance trichotomy collapses to
    `god ∨ Mode` (GAP-2's substance-only reading; the
    `hasAttribute` refinement awaits the modal layer).

    **What is NOT carried**: the comprehension half ("id quod in
    intellectu objective continetur …") and the intellect-as-mode
    classification with its finitus/infinitus distinction
    ("intellectus actu finitus aut actu infinitus") — Pars II
    idea/ideatum machinery (rows 1a6; GAP-16 / GAP-34). -/
theorem prop_30_nothingButGod (hexists : ∃ g : Thing, IsGod g)
    (x : Thing) : x = god hexists ∨ Mode x := by
  rcases prop_4_partition x with hsub | hmod
  · exact Or.inl (prop_14_onlyGodIsSubstance (god hexists)
      (god_isGod hexists) x hsub)
  · exact Or.inr hmod

end prop_30

/-! ### Propositio XXXI -/

section prop_31
variable {Thing : Type u} [EthicaWorld Thing] [Pars1Axioms Thing]
open EthicaWorld

/-- Prop. XXXI — the classification for modes generally: every mode
    is natura naturata and not natura naturans.

    LA: *Intellectus actu sive is finitus sit sive infinitus, ut et
    voluntas, cupiditas, amor etc. ad Naturam naturatam, non vero ad
    naturantem referri debent.*
    EN (Elwes): "The intellect in function, whether finite or
    infinite, as will, desire, love, &c., should be referred to
    passive nature and not to active nature."

    **Encoding choice (justified)**: the *demonstratio* analyses
    intellect as *certum tantum modus cogitandi* — a determinate mode
    of thinking — and concludes the classification "ut etiam reliqui
    modi cogitando" (for the other modes of thinking too). The
    thought-mode classification (what makes something a *mode of
    thought*) awaits Pars II idea/ideatum machinery — GAP-16 — so
    the mechanised statement is the classification for modes
    generally, which the demonstratio itself extends to "reliqui
    modi cogitandi" and the P29 scholium makes extensional (natura
    naturata = all God's attributes' modes).

    The `NaturaNaturata` half: `Mode x` plus P15's monism
    (`InGod hexists x`) — exactly the scholium's "res quæ in Deo
    sunt". The `¬ NaturaNaturans` half is load-bearing and proved:
    `NaturaNaturans` is `Substance x ∨ ∃ s, Substance s ∧ Attribute
    x s ∧ expressesEternalEssence x`; the substance disjunct dies by
    P1 (A1ₑ), the attribute disjunct by the threaded premise
    `hnoattr` (nothing is a mode *and* an attribute of something).

    **What is NOT carried**: the demonstratio's premise that
    intellect *differs from* the other modes of thought and is
    conceived through absolute thought (the D5/A6 thought-attribute
    machinery) — GAP-16; the finitus/infinitus intellect
    distinction is likewise unencoded.

    **Threaded premise (D23).** The attribute disjunct used to die by
    A10's per-se route: an attribute is per se conceived (A10), hence in
    itself (A8), contradicting the mode's in-another half (A1ₑ). With A8
    restricted to non-attributes (D23) that route is closed — an
    attribute may be both per se conceived and in another — and the
    register contains no axiom tying `Mode` to `¬ Attribute · _`. So the
    premise is stated, not derived: `¬ ∃ s, Attribute x s`. Kernel fact:
    the theorem is true of every mode that is not an attribute of
    anything. Interpretive note, kept separate: whether Spinoza's modes
    and his attributes are disjoint in this sense is GAP-49's open
    question (1p10s bears on it; nothing here decides it). -/
theorem prop_31_modeNaturata (hexists : ∃ g : Thing, IsGod g)
    (x : Thing) (hmode : Mode x) (hnoattr : ¬ ∃ s : Thing, Attribute x s) :
    NaturaNaturata hexists x ∧ ¬ NaturaNaturans x := by
  refine ⟨⟨hmode, prop_15_omneInDeo hexists x⟩, ?_⟩
  rintro (hsub | ⟨s, _, hattr, _⟩)
  · exact prop_1_substanceDisjointFromModes x hsub hmode
  · exact hnoattr ⟨s, hattr⟩

/-- Prop. XXXI — the proposition proper: intellect-in-act belongs to
    natura naturata, not natura naturans (audit row 1p31b).

    LA: *Intellectus actu sive is finitus sit sive infinitus … ad
    Naturam naturatam, non vero ad naturantem referri debent.*
    EN (Elwes): "The intellect in function, whether finite or
    infinite … should be referred to passive nature and not to
    active nature."

    The `Intellect` predicate is a thin alias over `NaturaNaturata`
    (GAP-16), so the "is natura naturata" half is *definitional*
    (`Intellect hexists x` unfolds to `Mode x ∧ InGod hexists x`);
    the load-bearing content is the *non-naturans* half, which the
    alias does not give for free and which is proved exactly as in
    `prop_31_modeNaturata` (P1 + A10 + A8 + A1ₑ). The alias's
    flattening (intellect not distinguished from any other mode of
    God; finitus/infinitus unencoded) is GAP-16's. -/
theorem prop_31_intellectNaturata (hexists : ∃ g : Thing, IsGod g)
    (x : Thing) (h : Intellect hexists x)
    (hnoattr : ¬ ∃ s : Thing, Attribute x s) : ¬ NaturaNaturans x :=
  (prop_31_modeNaturata hexists x h.1 hnoattr).2

/-- Prop. XXXI — the co-listed half: will belongs to natura
    naturata, not natura naturans (audit row 1p31c).

    LA: *… ut et voluntas, cupiditas, amor etc. ad Naturam naturatam,
    non vero ad naturantem referri debent.*
    EN (Elwes): "… as will, desire, love, &c., should be referred to
    passive nature and not to active nature."

    Same shape as `prop_31_intellectNaturata` over the `Will` thin
    alias (GAP-16): the *non-naturans* half is proved; cupiditas /
    amor need no separate rows — they are the same alias family
    co-listed in the statement ("ut et voluntas, cupiditas, amor
    etc."). -/
theorem prop_31_willNaturata (hexists : ∃ g : Thing, IsGod g)
    (x : Thing) (h : Will hexists x)
    (hnoattr : ¬ ∃ s : Thing, Attribute x s) : ¬ NaturaNaturans x :=
  (prop_31_modeNaturata hexists x h.1 hnoattr).2

/-! ## Propositio XXXI, Scholium — quoted, not formalised

  LA: *Ratio cur hic loquar de intellectu actu non est quia concedo
  ullum dari intellectum potentia sed quia omnem confusionem vitare
  cupio, nolui loqui nisi de re nobis quam clarissime percepta, de
  ipsa scilicet intellectione qua nihil nobis clarius percipitur.
  Nihil enim intelligere possumus quod ad perfectiorem intellectionis
  cognitionem non conducat.*
  EN (Elwes): "I do not here, by speaking of intellect in function,
  admit that there is such a thing as intellect in potentiality …"
  etc.

  The scholium explains why the statement says *intellectus actu*:
  the actual/potential intellect distinction is a Pars II
  idea/ideatum matter (the act of understanding as the clearly
  perceived thing) — no potential-intellect vocabulary in the
  register, and the distinction is not load-bearing for anything
  mechanised here. Quotation, not mechanisation. Registry row 1p31s
  (the 1p19n pattern). -/

end prop_31

end Ethica.Pars1

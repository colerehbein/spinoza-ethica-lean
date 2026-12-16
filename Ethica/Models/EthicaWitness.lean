/-
  Spinoza, *Ethica* — WHOLE-ETHICA CONSISTENCY WITNESS.

  Kernel-checked finding: ONE finite type `Ew` (seven elements) carries the
  entire base `World` chain — `EthicaWorld` → `Pars2World` → `Pars3World` →
  `Pars4World` → `Pars5World` — AND an instance of EVERY axiom class across
  all five Parts:

      Pars1Axioms ∧ CausalAxioms ∧ Pars2Axioms ∧ Pars2Comprehension ∧
      Pars2Individuation ∧ Pars2Postulata ∧ Pars4Axioms ∧ Pars5Axioms

  on that single world (`ethica_fullStack`).  Before this file no single
  world exhibited the five Parts' axiom stacks jointly: the Pars II witnesses
  carry `Pars1Axioms`/`CausalAxioms`/`Pars2Axioms`/`Pars2Comprehension`/
  `Pars2Individuation` (`CloseWitness.lean`) or `Pars2Postulata`
  (`PostulateWitness.lean`) but no `Pars3World`/`Pars4World`/`Pars5World`
  layer; the Pars V witness `P5w` carries the whole `World` chain and
  `Pars5Axioms` only, and its widened graphs (`eternal` gains `trueW`/`mindW`,
  etc.) falsify `Pars1Axioms.ax_eternal_iff_involvesExistence`, so the
  Pars I/II stacks cannot be added to `P5w`.

  **What the world is (L2 — triviality disclosed up front).** `Ew` re-instates
  the seven-element `Pw` universe and the `Pw` graph profile of
  `PostulateWitness.lean` on a fresh type (base layer + Pars II hub + the
  `Pars1Axioms`/`CausalAxioms`/`Pars2Axioms`/`Pars2Comprehension`/
  `Pars2Postulata` instances are the `Pw` instances, alpha-renamed).  On top
  of that, the Pars III/IV/V layers are declared FRESH with every unconstrained
  vocabulary field `False` except the minimum the two later axiom classes
  need:

    * `Pars3World` (96 fields): 94 `False`; `destruit _ _ := True`;
      `inEodemSubjecto a b := a = body ∧ b = fluid`.
    * `Pars4World` (152 fields): 150 `False`; `potentior _ _ := True`;
      `contrarius a b := a = body ∧ b = fluid`.
    * `Pars5World` (92 fields): 86 `False`; `actio := body | fluid`;
      `mutatioFieri := body`; `desinuntContrariaeEsse := True`;
      `effectus`, `essentiaPerCausaeEssentiamExplicatur` and
      `effectusPotentiaDefiniturPotentiaCausae := (body, fluid)`.

  So the Pars III/IV/V vocabulary is deliberately near-minimal: this file is
  a SATISFIABILITY certificate for the axiom stacks, NOT a model of the
  propositions.  No proposition of Parts I–V is fired on `Ew`; the existing
  Part-by-Part witnesses remain the non-vacuity record for the propositions.
  The witness does not touch any existing graph: every existing witness
  world (`P5w`, `P4w`, the Pars III worlds, the Pars II worlds) and every
  `Pars2World` instance is unchanged.

  **Non-vacuity, itemised (L2b).** Non-vacuous on `Ew`:
    - `Pars1Axioms`: A1/A2/A1ₑ/A9/A11/A32 hold by construction of the base
      layer (`inItself`/`perSeConceived`/`involvesExistence` = `x = god`,
      `inAnother`/`conceivedThroughAnother` = `x ≠ god`, `eternal` = `x = god`);
      A12/A13/A14/A15 are inhabited through `god` (the unique substance, with
      itself as attribute); A7/A8/A10 hold (the `Pw` proofs, reused verbatim).
    - `CausalAxioms`: `Cause`, `intelligibleThrough`, `sequiturAbsolutaNatura`,
      `caditIntellectumInfinitum`, `sequiturModificato`, `causeOfEssence` are
      TOTAL (`True`) on `Ew` (the `Pw` reading); A4, A5ₛ, A27 and A31 hold
      (A5ₛ fires only on `god`, which shares its own attribute).
    - `Pars2Postulata`: ALL SIX postulates fire non-vacuously (the `Pw`
      witnessing: post. 1 `fluid ≠ soft` parts; post. 2 fluid/soft/hard;
      posts. 3/4/6 the distinct external bodies `ext1 ≠ ext2`; post. 5
      `impingit fluid soft`).
    - `Pars4Axioms`: fires for EVERY singular thing (`x ≠ god`) — the
      `nextE` map sends `god ↦ body ↦ fluid ↦ soft ↦ hard ↦ ext1 ↦ ext2 ↦
      body`, so every one of the six singular elements has a DISTINCT
      singular `nextE x` with `potentior (nextE x) x` and `destruit (nextE x)
      x`.  (`potentior`/`destruit` are total; no order axioms are committed
      on `potentior` — per row `4a1` the axiom does not state irreflexivity
      or transitivity, and totality satisfies it.)
    - `Pars5Axioms`: Axioma I fires at `(body, fluid)` (`actio` both,
      `inEodemSubjecto`, `contrarius`, `mutatioFieri body`, cessation), not
      vacuously; Axioma II fires at every `(body, fluid)`-shaped pair
      (`effectus`): its CONSEQUENT field
      `effectusPotentiaDefiniturPotentiaCausae e c` is definitionally
      identical to the SECOND ANTECEDENT field
      `essentiaPerCausaeEssentiamExplicatur e c` (both `e = body ∧ c =
      fluid`), which is what the instance proof `:= hc` uses.
  VACUOUS on `Ew` (disclosed): `Pars2Axioms` A1', A2', A3' and A5' hold
  through empty antecedents (`Homo`, `Affectus`, `percipitur` are `False` in
  the inherited `Pw` hub — the `Pw` disclosure, carried over); only A4'
  (`afficitur body fluid`/`soft`) is non-vacuous.  `Pars2Individuation` holds
  because `ideaOf i _ := (i = god)` is constant (functional trivially — the
  `IndividuationWitness`/`CloseWitness` worlds are the non-vacuous record);
  `Pars2Comprehension` holds with `objContinetur i _ := (i = god)`, so both
  sides of the biconditional are the same proposition (`Iff.rfl`).

  **Domain caveat (L2b).** The world is NOT a "Spinoza model": `god` is the
  only substance, everything else is a mode; the Pars III/IV/V fields are
  almost all empty and the two populated cases are thin (`body`/`fluid`).
  What is certified is exactly the consistency claim: the eight axiom
  classes listed above have a COMMON model, so no two of them contradict each
  other at the level of their stated class fields.

  **Modal layer EXCLUDED.** `Ethica/Pars1/ModalForm.lean`
  (`ModalEthicaWorld` / `ModalEthicaAxioms`) is a separate, sealed experiment
  over a world-indexed universe (`Thing → World → Prop`) with its own
  diamond-prone instance paths; it is NOT folded into `Ew`, and no modal
  class is instantiated or claimed here.  Also not claimed: `StatedAxioms`
  (the demotion-bench register of `Models/Counterexamples.lean`) is not
  instantiated; only the requested eight classes are.

  Theorems registered (kind `model`, whole-Ethica bucket `pars: 0`):
  `ethica_fullStack` (row `cmAll_fullStack`).
-/

import Ethica.Pars1.Axioms
import Ethica.Pars1.Causation
import Ethica.Pars2.Composition
import Ethica.Pars2.Postulata
import Ethica.Pars4.Definitions
import Ethica.Pars5.Definitions

namespace Ethica.Models.EthicaWitness

open Ethica.Pars1 Ethica.Pars2 Ethica.Pars3 Ethica.Pars4 Ethica.Pars5
open EthicaWorld Pars2World Ethica.Pars1.CausalWorld

/-! ## The seven-element world — the `Pw` universe (PostulateWitness.lean)
    re-instated on a fresh type -/

/-! ## The seven-element world -/

/-- The witness universe, seven elements: `god` (the one substance),
    `body` (the human body), `fluid`/`soft`/`hard` (the three post. 2
    kinds of parts), `ext1`/`ext2` (two distinct external bodies). -/
inductive Ew
  | god | body | fluid | soft | hard | ext1 | ext2

/-! ## Distinctness plumbing (def-level, kernel-checked injection) -/

/-- Witness distinctness: kernel-checked constructor injection (the
    `Bool.noConfusion` idiom of `ParallelismBench.lean`). -/
def body_ne_god : Ew.body ≠ Ew.god := fun h => Ew.noConfusion h
def fluid_ne_god : Ew.fluid ≠ Ew.god := fun h => Ew.noConfusion h
def soft_ne_god : Ew.soft ≠ Ew.god := fun h => Ew.noConfusion h
def god_ne_body : Ew.god ≠ Ew.body := fun h => Ew.noConfusion h
def god_ne_fluid : Ew.god ≠ Ew.fluid := fun h => Ew.noConfusion h
def body_ne_fluid : Ew.body ≠ Ew.fluid := fun h => Ew.noConfusion h
def fluid_ne_soft : Ew.fluid ≠ Ew.soft := fun h => Ew.noConfusion h
def ext1_ne_ext2 : Ew.ext1 ≠ Ew.ext2 := fun h => Ew.noConfusion h
def ext1_ne_body : Ew.ext1 ≠ Ew.body := fun h => Ew.noConfusion h
def ext2_ne_body : Ew.ext2 ≠ Ew.body := fun h => Ew.noConfusion h

/-! ## The base layer — one shared `EthicaWorld` path -/

/-- Only `god` is in itself / per se conceived / existence-involving;
    everything else is in another (a mode), conceived through another,
    constrained. Attribute-perception: only `god` itself is perceived
    as constituting essence (the bench precedent). -/
instance ethicaWorldE : EthicaWorld Ew where
  inItself x                    := x = Ew.god
  perSeConceived x              := x = Ew.god
  involvesExistence x           := x = Ew.god
  natureRequiresExistence x     := x = Ew.god
  inAnother x                   := x ≠ Ew.god
  conceivedThroughAnother x     := x ≠ Ew.god
  limitedBy _ _                 := False
  intellectPerceivesAsEssence _ a := a = Ew.god
  absolutelyInfinite x          := x = Ew.god
  expressesEternalEssence _     := True
  -- Expression relation (row ont-exprimit): empty, disclosed. This
  -- witness exists to discharge the postulata, not expression; the
  -- modes here (`ext1`, `ext2`, `body`) express nothing, and that is
  -- stated rather than papered over with `True`.
  exprimit _ _                  := False
  freelyExistent x              := x = Ew.god
  constrained x                 := x ≠ Ew.god
  eternal x                     := x = Ew.god
  -- A6 vocabulary (row ont-objContinetur): `Ew.god` is the only idea
  -- (`Idea _ := True`, `ideaOf i _ := i = Ew.god` in `pars2HubE`), so a
  -- comprehension relation has one candidate idea to be about. What is
  -- forced is that OBJECT, not the relation: the field is unconstrained
  -- vocabulary (`Definitions.lean`: "a world may make it empty or
  -- total"), so reading it as total here is a choice, disclosed
  -- (see `benchPars2Comprehension` below).
  objContinetur i _             := i = Ew.god
  -- Quatenus relation (row ont-refertur): empty — this witness is
  -- body-side (the postulata); the inhabited `refertur` is
  -- `Models/ReferturWitness.lean` (disclosed).
  refertur _ _                  := False

/-- All Pars I base axioms hold on `Ew`: the A1/A2 disjunctions are
    classical excluded instances of `x = god` ( Classical.choice is on
    the audit whitelist); the iff-fields are `Iff.rfl` (both sides
    unfold to the same predicate); the A5ₛ restriction fires only on
    `god`, which shares its own attribute. -/
instance pars1AxiomsE : Pars1Axioms Ew where
  ax1_inItselfOrInAnother := fun x => Classical.em (x = Ew.god)
  ax1_exclusive := fun _ h => h.2 h.1
  ax2_perSeOrThroughAnother := fun x => Classical.em (x = Ew.god)
  ax3_causationDeterminate          := trivial
  ax4_effectKnowledgeFromCause      := trivial
  ax5_nothingInCommonNoUnderstanding := trivial
  ax6_trueIdeaAgreesWithIdeatum     := trivial
  ax7_conceivableAsNonExistent      := fun _ h h' => h h'
  ax_inItself_iff_perSeConceived    := fun _ _ => Iff.rfl
  ax_inAnother_iff_conceivedThroughAnother := fun _ => Iff.rfl
  ax_attribute_perSe                := fun _ _ h => h.2
  ax_causaSui_iff                   := fun _ => Iff.rfl
  ax_substanceIdByAttribute         :=
    fun _ _ _ h₁ h₂ => h₁.1.1.trans h₂.1.1.symm
  ax_substance_involves_existence   := fun _ h => h.1
  ax_substance_has_attribute := by
    intro s h
    have hs : s = Ew.god := h.1
    subst hs
    exact ⟨Ew.god, ⟨⟨rfl, rfl⟩, rfl⟩⟩
  ax_IsGod_has_attribute_of         := fun g _ _ hg _ h₃ => ⟨hg.1, h₃.2⟩
  ax_eternal_iff_involvesExistence  := fun _ => Iff.rfl

/-- The causal layer on `Ew`: `Cause` total, `intelligibleThrough`
    universal (the cheapest reading consistent with A4 — the bench
    caveat), both follows-from primitives universal, the finite-side
    vocabulary empty. -/
instance causalWorldE : CausalWorld Ew where
  toEthicaWorld                  := ethicaWorldE
  Cause _ _                      := True
  intelligibleThrough _ _        := True
  sequiturAbsolutaNatura _       := True
  caditIntellectumInfinitum _    := True
  sequiturModificato _           := True
  causeOfEssence _ _             := True
  finitaDeterminateExistens _    := False
  sequiturModificationeFinita _ _ := False

/-- All causal axioms hold on `Ew`. A5ₛ fires only where both elements
    are substances — i.e. both are `god` — and `sameNature god god`
    holds (witnessed by `god` itself as the shared attribute); A27 and
    the A31 coverage field are trivial against the universal
    primitives. -/
instance causalAxiomsE : CausalAxioms Ew where
  toPars1Axioms := pars1AxiomsE
  ax4_effectIntelligibleThroughCause _ _ _ := trivial
  ax_exNecessitateDivinae _ _              := trivial
  ax_inGod_under_infinite_intellect _ _ _  := trivial
  ax5_noCommonNoIntelligibility := by
    intro x y hx hy hno _
    have h₁ : x = Ew.god := hx.1
    have h₂ : y = Ew.god := hy.1
    subst h₁; subst h₂
    exact hno ⟨Ew.god, ⟨⟨rfl, rfl⟩, rfl⟩, ⟨⟨rfl, rfl⟩, rfl⟩⟩

/-! ## The D10 hub over `Ew` — the Pars II vocabulary, read
       non-trivially on the postulate side -/

/-- The hub over `Ew` (one shared `EthicaWorld` — the
    `ParallelismBench` pattern). Postulate vocabulary non-trivial:
    `body` is the human body and a particular thing; its parts are
    exactly `fluid`/`soft`/`hard`; the three kinds hold of exactly one
    element each; `impingit` holds exactly of (fluid, soft); the
    external vocabulary is witnessed by `ext1`/`ext2` — and
    `afficiturExterno` is read MAXIMALLY: `afficiturExterno _ _ :=
    True`, so it holds of ALL body-pairs (every body affected by every
    body), a stronger encoding than the ext1/ext2 witnessing alone
    (disclosed here and at the header above). Mind-side vocabulary
    empty (disclosed — the postulates are body-side); the 2p38–2p41
    arc's new vocabulary (`communeOmnibusPartiToti`,
    `communeHumanoExterno`, `sequiturExIdea`, the three kinds of
    knowledge) is likewise empty here — the witness targets the
    postulates, and the new fields are unconstrained vocabulary. -/
instance pars2HubE : Pars2CausalWorld Ew where
  -- GAP-67: the Part II closing block's five vocabulary fields — read
  -- `False` in this world (not inhabited here; width unchanged).
  confusa _ := False
  Falsa _ := False
  formaFalsitatis _ := False
  cognitioDurationis _ _ := False
  distinguitVerumAFalso _ := False
  toCausalWorld := causalWorldE
  Cogitatio _             := True
  Extensio _              := True
  Corpus x                := x = Ew.body ∨ x = Ew.ext1 ∨ x = Ew.ext2
  pertinetEssentiae _ _   := True
  Idea _                  := True
  ideaOf i _              := i = Ew.god
  intrinsecasVeraeIdeae _ := True
  duratioIndefinita _     := False
  Perfectio _             := True
  ResSingularis x         := x ≠ Ew.god
  Homo _                  := False
  ModusCogitandi _        := True
  Affectus _              := False
  inEodemIndividuo _ _    := False
  afficitur c _           := c = Ew.body
  percipitur _            := False
  Mens _                  := False
  CorpusHumanum x         := x = Ew.body
  parsCorporis p c        :=
    c = Ew.body ∧ (p = Ew.fluid ∨ p = Ew.soft ∨ p = Ew.hard)
  Fluidum x               := x = Ew.fluid
  Molle x                 := x = Ew.soft
  Durum x                 := x = Ew.hard
  afficiturExterno _ _    := True
  indigetAdConservandum c _ := c = Ew.body
  ExternumAd y c          := y ≠ c
  impingit p q            := p = Ew.fluid ∧ q = Ew.soft
  movetPotest c _         := c = Ew.body
  disponitPotest c _      := c = Ew.body
  communeOmnibusPartiToti _ := False
  communeHumanoExterno _    := False
  sequiturExIdea _ _        := False
  cognitioPrimiGeneris _    := False
  cognitioSecundiGeneris _  := False
  cognitioTertiiGeneris _   := False
  -- the 2p43–2p49 vocabulary (GAP-44): empty in this model — the
  -- witness is body-side (Mens empty), so the closing arc's theorems
  -- are vacuous here (the `commune*` precedent, disclosed).
  necessarioContemplatur _ _ := False
  contingenterContemplatur _ _ := False
  subSpecieAeternitatis _ _ := False
  involvitEssentiamDei _    := False
  cognitioEssentiaeDei _    := False
  Affirmatio _              := False
  Negatio _                 := False
  involvitAffirmationem _ _ := False
  -- the 2p32 truth predicate (row ont2-Vera): empty here — this witness
  -- is body-side; the inhabited `Vera` is `Models/ReferturWitness.lean`.
  Vera _ := False
  -- Aversion relation (row ont-aversatur, Pars II–III layer): empty — this
  -- witness is body-side; the inhabited `aversatur` is
  -- `Ethica/Pars3/Models/AversioWitness.lean`.
  aversatur _ _ := False
  secluditExistentiam := fun _ _ => False
  recordatur := fun _ _ => False
  imaginatur := fun _ _ => False
  -- GAP-66 (P2p14–18, P2p24–27): the six new Pars II vocabulary fields, empty on this world (disclosed).
  aptaAdPluraPercipiendum _ := False
  compositaExPluribusIdeis _ := False
  involvitNaturam _ _ := False
  involvitCognitionemAdequatam _ _ := False
  utPraesensContemplatur _ _ := False
  simulAffectumSemel _ _ _ := False

/-- Pars II's five stated axioms hold on `Ew` (2a1/2a2/2a3/2a5 fire
    vacuously through their empty antecedents — `Homo`/`Affectus`/
    `percipitur` empty, the bench precedent, disclosed; 2a4 is
    witnessed non-vacuously by the body `body` affected by the two
    DISTINCT modifications `fluid` and `soft`). -/
instance pars2AxiomsE : Pars2Axioms Ew where
  ax21_hominisEssentiaNonInvolvitExistentiam _ hx := hx.elim
  ax22_homoCogitat _ hx                           := hx.elim
  ax23_affectusIndigentIdea _ _ ha                := ha.elim
  ax24_corpusMultisModisAfficitur :=
    ⟨Ew.body, Ew.fluid, Ew.soft, Or.inl rfl, rfl, rfl, fluid_ne_soft⟩
  ax25_nullaResSingularisPraeterCorporaEtCogitandiModos _ _ hp :=
    hp.elim

/-- **A6 (A45) holds on this world**: `ideaOf i x` and
    `objContinetur i x` are the same proposition (`i = Ew.god`), so the
    agreement biconditional is `Iff.rfl` — the god-idea objectively
    contains every thing (the 2p3 shape). -/
instance pars2ComprehensionE : Pars2Comprehension Ew where
  ax6_ideaAgreesWithIdeatum _ _ _ := Iff.rfl

/-- All six postulate fields hold on `Ew` — each "plurimis" gets its
    distinct witnesses: post. 1's two distinct parts (`fluid` ≠
    `soft`), post. 2's three distinct kinds, posts. 3/4/6's two
    distinct external bodies (`ext1` ≠ `ext2`), post. 5's fluid-impinges-
    on-soft core under an external body. -/
instance pars2PostulataE : Pars2Postulata Ew where
  ax2post1_compositumExIndividuis :=
    ⟨Ew.body, rfl, body_ne_god,
      ⟨Ew.fluid, Ew.soft,
        ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr (Or.inl rfl)⟩,
        fluid_ne_soft, fluid_ne_god, soft_ne_god⟩⟩
  ax2post2_quaedamFluidaQuaedamMolliaDura :=
    ⟨Ew.body, Ew.fluid, Ew.soft, Ew.hard,
      rfl,
      ⟨rfl, Or.inl rfl⟩,
      ⟨rfl, Or.inr (Or.inl rfl)⟩,
      ⟨rfl, Or.inr (Or.inr rfl)⟩,
      rfl, rfl, rfl⟩
  ax2post3_afficiturABExternis :=
    ⟨Ew.body, Ew.fluid, Ew.ext1, Ew.ext2,
      rfl,
      ⟨rfl, Or.inl rfl⟩,
      Or.inr (Or.inl rfl), Or.inr (Or.inr rfl),
      ext1_ne_ext2, trivial, trivial⟩
  ax2post4_indigetMultisCorporibus :=
    ⟨Ew.body, Ew.ext1, Ew.ext2,
      rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl),
      ext1_ne_ext2, rfl, rfl⟩
  ax2post5_parsFluidaImpingitInMollem :=
    ⟨Ew.body, Ew.fluid, Ew.soft, Ew.ext1,
      rfl,
      ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr (Or.inl rfl)⟩,
      rfl, rfl, ext1_ne_body, ⟨rfl, rfl⟩⟩
  ax2post6_potestMovereEtDisponere :=
    ⟨Ew.body, Ew.ext1, Ew.ext2,
      rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl),
      ext1_ne_ext2, ext1_ne_body, ext2_ne_body,
      rfl, rfl, rfl, rfl⟩

instance pars2IndividuationE : Pars2Individuation Ew where
  ax46_ideaIndividuatur i j _ _ _ hi hj :=
    (show i = Ew.god from hi).trans (show j = Ew.god from hj).symm

/-! ## The Pars III layer — 94 of 96 fields `False`, two inhabited -/

set_option linter.unusedVariables false in
instance pars3WorldE : Pars3World Ew where
  toPars2World := pars2HubE.toPars2World
  CausaAdequata _ _ := False
  CausaInadaequata m e := False
  affectioCorporis x c := False
  augetPotentiam _ _ := False
  minuitPotentiam _ _ := False
  transitioAdMajoremPerfectionem a := False
  transitioAdMinoremPerfectionem a := False
  imaginatioDefixa _ := False
  determinat _ _ := False
  oriturEx k i := False
  essentiaDeterminataAdAgendum x h := False
  destruit _ _ := True
  causaExterna _ _ := False
  inEodemSubjecto a b := a = Ew.body ∧ b = Ew.fluid
  conatus c x := False
  estActualisEssentia e h := False
  tempusFinitumInvolvit _ := False
  conscius _ c := False
  conatusAdImaginandum _ _ := False
  conatusAdRecordandum _ _ := False
  simulAffecta _ _ _ := False
  afficiturMente m a := False
  causaPerAccidens _ _ := False
  causaPerSe _ _ := False
  similis y m := False
  Amor m x := False
  Odium m x := False
  imagoRei i x := False
  junctaImaginiTemporis i := False
  affectusExImagine m a i := False
  idemImagoEtConstitutio _ _ := False
  ponitExistentiam _ _ := False
  imaginaturAlterumAffectum _ _ _ := False
  causaExternaAffectus x p := False
  opponitur _ _ := False
  exprimitPotentiam _ := False
  conatusAdAffirmandum _ _ := False
  conatusAdNegandum _ _ := False
  conducitAdLaetitiam _ := False
  conducitAdTristitiam _ := False
  conatusAdPromovendum _ _ := False
  conatusAdAmovendum _ _ := False
  aspicitCumLaetitia _ _ := False
  conatusAdAgendum _ _ := False
  causaInternaAffectus _ _ := False
  potitur _ _ := False
  invidet _ _ := False
  conatusAdPotiendum _ _ _ := False
  eiusdemClassis _ _ := False
  ponitPotentiam _ _ := False
  imaginatioParumTangens _ := False
  imaginaturInesse _ _ _ := False
  inconstans a := False
  dubitatDeEventu m x := False
  causaDubitandiSublata _ _ := False
  imagoReiPraeteritae _ := False
  praeterSpemEvenit _ := False
  Malum e := False
  evenit e y := False
  benefecit x y := False
  malefecit _ _ := False
  plusJustoSentit m x := False
  minusJustoSentit m x := False
  contristaturExAlteriusFelicitate _ _ := False
  gaudetExAlteriusMalo _ _ := False
  gaudetExAlteriusBono _ _ := False
  contristaturExAlteriusMalo _ _ := False
  contemplaturSeSuamquePotentiam m := False
  contemplaturSuamImpotentiam m := False
  creditFecisseLiberoDecreto m f := False
  imaginaturLaudari m x := False
  imaginaturVituperari _ _ := False
  cupit m x := False
  cupitPotiri _ _ := False
  memoriaFovet _ _ _ := False
  memoriaCoercet _ _ := False
  conatusAdBenefaciendum _ _ := False
  miseret _ _ := False
  conatusAdMalumInferendum _ _ := False
  metuit _ _ := False
  conatusAdVitandumMalum _ _ := False
  cumPericuloQuodAequalesMetuunt _ _ := False
  coerceturTimorePericuliQuodAequalesAudent _ _ := False
  coerceturAdmiratione _ _ := False
  conatusAdFaciendum _ _ := False
  conatusAdOmittendum _ _ := False
  placetHominibus _ := False
  displicetHominibus _ := False
  immoderata _ := False
  convivium _ := False
  potatio _ := False
  divitiae _ := False
  commixtioCorporum _ := False
  ideaConfusa _ := False
  affirmatVimExistendi _ _ := False
  determinatAdHocPotiusQuamAdIllud _ _ := False

/-! ## The Pars IV layer — 150 of 152 fields `False`, two inhabited -/

set_option linter.unusedVariables false in
instance pars4WorldE : Pars4World Ew where
  toPars3World := pars3WorldE
  certoScimusUtile a := False
  certoScimusImpedireQuominusBonumCompotes a := False
  necessarioPonitExistentiam _ _ := False
  necessarioSecluditExistentiam _ _ := False
  causaDeterminataAdProduci _ _ := False
  nescimusAnCausaDeterminata _ _ := False
  diversumTrahunt a b := False
  ejusdemGeneris a b := False
  affectusErgaRemTemporalem m a x := False
  potestasEfficiendiPerLegesSuaeNaturae a := False
  ideaFalsa a := False
  positivumIdeae i p := False
  tolliturPraesentiaVeri p t := False
  parsNaturae a := False
  absqueAliisConcipiNonPotest a := False
  potentior _ _ := True
  limitataPotentia a := False
  infiniteSuperaturPotentiaExternorum a := False
  mutationemPatitur h c := False
  intelligiturPerSolamNaturam _ _ := False
  definiturPotentiaNostra p f := False
  definiturPotentiaCausaeExternae p x := False
  superatReliquasActiones p m := False
  adhaeretPertinaciter p m := False
  coerceturPer a b := False
  tolliturPer a b := False
  cognitioBoniEtMali c := False
  intensior a b := False
  causamInPraesentiAdesseImaginatur m x := False
  causamNonAdesseImaginatur m x := False
  remCitoAffuturamImaginatur m x := False
  remLongeFuturamImaginatur m x := False
  remNonDiuPraeteritamImaginatur m x := False
  remDiuPraeteritamImaginatur m x := False
  remUtNecessariamImaginatur m x := False
  scimusInPraesentiNonExistere x := False
  remPraeteritamImaginatur m x := False
  affectusErgaRem m a x := False
  restinguiturPer a b := False
  respicitFuturum i := False
  cupiditasPraesentiumSuavium d := False
  faciliusCoercetur c d := False
  faciliusRestinguitur c d := False
  versaturCirca i x := False
  cupiditasPraesentium d := False
  judicatBonum m x := False
  judicatMalum m x := False
  suumUtileQuaerit m := False
  neglegitSuumUtile m := False
  impotens m := False
  cupitBeateVivere m := False
  cupitExistere m := False
  priusConcipiPotest x y := False
  determinaturExIdeisInadaequatis m := False
  determinaturExEoQuodIntelligit m := False
  exVirtuteAgit m := False
  exVirtuteAbsoluteAgit m := False
  exDuctuRationisAgit m := False
  exFundamentoSuumUtileQuaerendi m := False
  alteriusReiCausaConservareConatur m x := False
  exRationeConatur x m := False
  intelligit m x := False
  adIntelligendumConducit x := False
  judicatUtileSibi m x := False
  rationeUtitur m := False
  certoScimusBonumAutMalum x := False
  reveraConducitAdIntelligendum x := False
  impeditIntelligere x := False
  summumMentisBonum b := False
  deiCognitio c := False
  summaMentisVirtus m := False
  deumCognoscit m := False
  naturaDiversa x m := False
  juvatAgendiPotentiam x m := False
  coercetAgendiPotentiam x m := False
  communeHabetCumNatura x m := False
  malumPerCommune x m := False
  contrarius a b := a = Ew.body ∧ b = Ew.fluid
  naturaConvenit x m := False
  passionibusObnoxius m := False
  naturaDiscrepat x m := False
  affectibusPassionumConflictatur m := False
  homoVarius m := False
  homoInconstans m := False
  summumBonumVirtutemSectantium b := False
  aequeGaudetDeSummoBono m b := False
  sectaturVirtutem m := False
  cupitBonumAlteri m b n := False
  disponitCorpusHumanumPluribusModisAffici x := False
  aptumRedditCorpusAdCorporaExternaPluribusModisAfficienda x := False
  corpusMinusAptumReddit y := False
  utileHomini x := False
  noxiumHomini y := False
  conservatMotusQuietisRationem x := False
  aliamMotusQuietisRationemInducit y := False
  conducitAdCommunemSocietatem x := False
  efficitUtHominesConcorditerVivant x := False
  inducitDiscordiamInCivitatem y := False
  directeBona a := False
  directeMala a := False
  Hilaritas h := False
  Melancholia m := False
  excessumHabet a := False
  Titillatio ti := False
  Dolor d := False
  excessumHabetAmor m x := False
  bonumEstOdium m x := False
  conaturDestruere m x := False
  compensatOdiumAmore m x := False
  perSeBonus a := False
  perSeMala a := False
  malumEstExistimatio m x := False
  malumEstDespectus m x := False
  favorRationiRepugnat m x := False
  favorCumRationeConvenit m x := False
  favorExRationeOritur m x := False
  exRationeOritur a := False
  summaAcquiescentia a := False
  virtusEst a := False
  inutilis a := False
  maximaSuiIgnorantia m := False
  maximamAnimiImpotentiamIndicat m := False
  parasitorumSeuAdulatorumPraesentiamAmat m := False
  generosorumPraesentiamOdit m := False
  gloriaRationiRepugnat a := False
  cupiditasExRatione c := False
  exAffectuPassionisDeterminatur m a := False
  rationeDeterminariPotest m a := False
  adUnamVelAliquotNecOmnesPartesRefertur a := False
  rationemUtilitatisTotiusHominisHabet a := False
  exRationisDictamineConcipit m x := False
  aequeAfficiturDeReFuturaPraeteritaPraesenti m x := False
  metuDucitur m := False
  bonumTimoreMaliAgit m := False
  cognitioMali c := False
  inadaequataCognitio c := False
  majusBonum x y := False
  minusMalum x y := False
  exRationisDuctuSequitur m x := False
  bonumFuturumMajusQuamPraesens x y := False
  malumPraesensMinusQuamFuturum x y := False
  deNullaReMinusQuamDeMorteCogitat m := False
  sapientiaNonMortisSedVitaeMeditatioEst m := False
  liberNascitur m := False
  nullumBoniEtMaliConceptumFormat m := False
  aequeMagnaVirtusInDeclinandisSuperandisPericulis m := False
  vivitInterIgnaros m := False
  beneficiaIgnarorumDeclinareStudet m := False
  gratissimusErgaInvicem m n := False
  doloMaloAgit m := False
  cumFideAgit m := False
  magisLiberInCivitateQuamInSolitudine m := False

/-! ## The Pars V layer — 86 of 92 fields `False`, six inhabited -/

set_option linter.unusedVariables false in
instance pars5WorldE : Pars5World Ew where
  toPars4World := pars4WorldE
  ordoEtConnexioIdearumInMente m := False
  ordoEtConnexioAffectionumCorporis b := False
  causaeExternaeCogitatio m c := False
  affectusAliisCogitationibusJunctus a i := False
  animiFluctuatio m := False
  claramDistinctamIdeamFormat m a := False
  desinitEssePassio m a := False
  clarumDistinctumConceptumFormat m x := False
  simpliciterImaginatur m x := False
  maximusAffectus a := False
  omnesResUtNecessariasIntelligit m := False
  majoremInAffectusPotentiamHabet m := False
  minusAbAffectibusPatitur m := False
  utAbsentemContemplatur m x := False
  idemSemperManet a := False
  aCausisExternisNonFovetur b := False
  pluribusCausisSimulConcurrentibusExcitatur a := False
  paucioribusCausisExcitatur b := False
  actio x := x = Ew.body ∨ x = Ew.fluid
  mutatioFieri x := x = Ew.body
  desinuntContrariaeEsse _ _ := True
  effectus e c := e = Ew.body ∧ c = Ew.fluid
  essentiaPerCausaeEssentiamExplicatur e c := e = Ew.body ∧ c = Ew.fluid
  effectusPotentiaDefiniturPotentiaCausae e c := e = Ew.body ∧ c = Ew.fluid
  adPluresDiversasCausasRefertur a := False
  adUnamSolamVelPaucioresCausasRefertur b := False
  causasCumAffectuSimulContemplatur m a := False
  minusNoxius a b := False
  minusPatiturPerAffectum m a b := False
  minusAfficiturErgaUnamquamqueCausam m a b := False
  affectibusNaturaeContrariisNonConflictatur m := False
  potestatemHabetOrdinandiAffectionesCorporisSecundumIntellectum m := False
  adPluresResRefertur i := False
  adPaucioresResRefertur j := False
  frequentiorSeuSaepiusViget i j := False
  mentemMagisOccupat m i j := False
  clareEtDistincteIntelligit m x := False
  faciliusImaginiJungitur i j k := False
  pluribusAliisImaginibusJuncta i := False
  paucioribusAliisImaginibusJuncta j := False
  potestOmnesAffectionesAdDeiIdeamReferre m := False
  eoMagisDeumAmatQuoMagisSeSuosqueAffectusIntelligit m g := False
  amorErgaDeumJunctusOmnibusCorporisAffectionibus m g := False
  amorErgaDeumAbOmnibusCorporisAffectionibusFovetur m g := False
  amorErgaDeumMentemMaximeOccupat m g := False
  expersPassionum g := False
  nulloLaetitiaeAutTristitiaeAffectuAfficitur g := False
  ideaDeiInNobisAdequata m := False
  conaturUtDeusIpsumContraAmet m g := False
  inquinaturInvidia m g := False
  inquinaturZelotypia m g := False
  eoMagisFoveturQuoPluresHominesEodemAmorisVinculoCumDeoJunctosImaginatur m g := False
  duranteCorpore m := False
  mensCumCorporeAbsoluteDestruiPotest m := False
  quoMagisResSingularesIntelligitEoMagisDeumIntelligit m := False
  summusMentisConatusSummaVirtusEstResTertioCognitionisGenereIntelligere m := False
  aptiorAdResTertioCognitionisGenereIntelligendum m := False
  quoAptiorEoMagisCupitResTertioCognitionisGenereIntelligere m := False
  exTertioCognitionisGenereOriturSummaMentisAcquiescentia m := False
  conatusSeuCupiditasCognoscendiResTertioCognitionisGenere m := False
  cupiditasCognoscendiTertioGenereExPrimoOritur m := False
  cupiditasCognoscendiTertioGenereExSecundoOritur m := False
  intelligitSubSpecieAeternitatis m x := False
  concipitCorporisPraesentemActualemExistentiam m := False
  concipitCorporisEssentiamSubSpecieAeternitatis m := False
  cognoscitSeEtCorpusSubSpecieAeternitatis m := False
  scitSeInDeoEsseEtPerDeumConcipi m g := False
  tertiumCognitionisGenusPendetAMenteUtAFormaliCausa m := False
  delectaturTertioCognitionisGenere m := False
  concomitanteIdeaDeiTanquamCausa m := False
  amorDeiIntellectualis m g := False
  amorDeiIntellectualisEstAeternus m g := False
  deusSeIpsumAmatAmoreIntellectualiInfinito g := False
  amorMentisErgaDeumEstIpseDeiAmorQuoDeusSeIpsumAmat m g := False
  amorMentisErgaDeumParsEstInfinitiAmorisQuoDeusSeIpsumAmat m g := False
  contrariusAmoriIntellectuali m g x := False
  potestTollereAmoremIntellectualem m g x := False
  quoPluresResSecundoEtTertioGenereIntelligit m := False
  minusPatiturAbAffectibusMalis m := False
  mortemMinusTimet m := False
  corpusAdPlurimaAptumHabet m b := False
  maximaParsMentisEstAeterna m := False
  plusPerfectionisHabet x := False
  magisAgit x := False
  minusPatitur x := False
  perfectior x := False
  scitMentemAeternamEsse m := False
  pietatemEtReligionemEtQuaeAdAnimositatemEtGenerositatemReferunturPrimaHabet m := False
  beatitudoEstVirtutisPraemium m := False
  beatitudoEstIpsaVirtus m := False
  gaudetBeatitudineQuiaLibidinesCoercet m := False
  potestasLibidinesCoercendiExBeatitudineOritur m := False

/-! ## The two later stated axioms, discharged -/

/-- A successor on the six singular elements: every singular thing has a
    DISTINCT singular thing that can destroy it (the `4a1` shape).  Private
    so the theorem-audit enumeration (`^theorem` at column 0) stays clean. -/
private def nextE : Ew → Ew
  | .god => .body
  | .body => .fluid
  | .fluid => .soft
  | .soft => .hard
  | .hard => .ext1
  | .ext1 => .ext2
  | .ext2 => .body

private theorem nextE_ne (x : Ew) : nextE x ≠ x := by
  cases x <;> simp [nextE]

private theorem nextE_ne_god (x : Ew) : nextE x ≠ Ew.god := by
  cases x <;> simp [nextE]

/-- Pars IV's stated AXIOMA holds on `Ew`: every singular thing has a
    distinct singular `nextE`-image, total `potentior`/`destruit`. -/
instance pars4AxiomsE : Pars4Axioms Ew where
  ax41_nullaResSingularisPotentissima x _ :=
    ⟨nextE x, show ResSingularis (nextE x) from nextE_ne_god x, nextE_ne x, trivial, trivial⟩

/-- The two stated Pars V AXIOMATA hold on `Ew`: Axioma I at `(body, fluid)`,
    Axioma II at `(body, fluid)` (its conclusion equal to its antecedent). -/
instance pars5AxiomsE : Pars5Axioms Ew where
  ax51_duaeContrariaeActionesInEodemSubjecto a b _ _ hind _ := by
    rcases hind with ⟨rfl, rfl⟩
    exact ⟨Or.inl rfl, trivial⟩
  ax52_effectusPotentiaDefiniturPotentiaCausae _ _ _ hc := hc

/-! ## The finding -/

/-- **Whole-Ethica consistency witness.**  The single finite world `Ew`
    satisfies every axiom class of all five Parts simultaneously:

      `Pars1Axioms ∧ CausalAxioms ∧ Pars2Axioms ∧ Pars2Comprehension ∧
       Pars2Individuation ∧ Pars2Postulata ∧ Pars4Axioms ∧ Pars5Axioms`

    Kernel-checked by `inferInstance`-style proof.  Non-vacuity and
    triviality are itemised in the file header (the Pars I/II stack is the
    `Pw` profile; the Pars III/IV/V vocabulary is near-minimal — a
    satisfiability certificate, not a model of the propositions).  The modal
    layer (`ModalEthicaWorld`/`ModalEthicaAxioms`) is excluded. -/
theorem ethica_fullStack :
    Pars1Axioms Ew ∧ CausalAxioms Ew ∧ Pars2Axioms Ew ∧
    Pars2Comprehension Ew ∧ Pars2Individuation Ew ∧ Pars2Postulata Ew ∧
    Pars4Axioms Ew ∧ Pars5Axioms Ew :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance,
   inferInstance, inferInstance, inferInstance, inferInstance⟩

end Ethica.Models.EthicaWitness

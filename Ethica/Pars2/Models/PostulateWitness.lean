/-
  Spinoza, *Ethica* Pars II — satisfiability witness for the POSTULATA.

  The finding (kernel-checked): all SIX `Pars2Postulata` fields are
  simultaneously satisfiable over a SEVEN-element world that also
  carries the FULL committed register (every `Pars1Axioms`,
  `CausalAxioms` and `Pars2Axioms` field, on the D10 hub over one
  shared `EthicaWorld` — the `Models/ParallelismBench.lean` pattern).
  This discharges GAP-41's constructibility note (which required a
  world with at least three elements — post. 1's body + two distinct
  parts — and the postulate vocabulary read non-trivially).

  The witness universe (`Pw`, seven elements):
  - `god`  — the one substance (God);
  - `body` — the human body (`CorpusHumanum`);
  - `fluid`, `soft`, `hard` — the three post. 2 kinds of parts;
  - `ext1`, `ext2` — two DISTINCT external bodies (posts. 3/4/6).

  Every postulate field is discharged NON-VACUOUSLY — each "plurimis"
  gets its distinct witnesses per the 2a4 two-witness precedent:
  - post. 1: `body` is a human body and a particular thing, with two
    DISTINCT particular parts (`fluid` ≠ `soft`);
  - post. 2: three DISTINCT parts of the same body, one of each kind
    (`fluid` / `soft` / `hard`);
  - post. 3: the part `fluid` affected by the external body `ext1`,
    the body itself affected by the DISTINCT external body `ext2`;
  - post. 4: `body` needs two DISTINCT external bodies (`ext1` ≠
    `ext2`) for its preservation;
  - post. 5: the fluid part `fluid` impinges on the soft part `soft`
    under an external body relative to `body`;
  - post. 6: `body` can move and can arrange two DISTINCT external
    bodies.

  Postulate vocabulary read non-trivially (disclosed): `parsCorporis`
  holds exactly of the three parts of `body`; `Fluidum`/`Molle`/
  `Durum` hold of exactly one element each; `afficiturExterno` holds
  of the human body and its parts against any external body — and
  STRONGER than that wording suggests: the encoding is
  `afficiturExterno _ _ := True`, so the relation holds of ALL pairs
  (every body affected by every body — the maximal reading, disclosed
  here and at the `pars2HubW` instance below);
  `indigetAdConservandum`/`movetPotest`/`disponitPotest` hold of the
  human body; `impingit` holds exactly of the (fluid, soft) pair;
  `ExternumAd y c` is otherness (`y ≠ c`). The MIND-side vocabulary is
  deliberately empty (`Homo`, `Mens`, `Affectus`, `percipitur` all
  empty — the postulates are body-side commitments), which keeps
  2a1/2a2/2a3/2a5 vacuous through their empty antecedents and 2a4
  witnessed non-vacuously (the bench precedent, disclosed).

  Airtight caveat (disclosed): the set is satisfiable TODAY; a future
  constraint on the still-unconstrained vocabulary could still make
  it jointly inconsistent — rerun this witness after any such change.
  The witness also carries A6 (M3 Task 1): `Idea _ := True` with
  `ideaOf i _ := i = Pw.god` forces `objContinetur i _ := i = Pw.god`
  (the `pars2ComprehensionW` instance), so the comprehension axiom is
  satisfied NON-vacuously here (the god-idea contains every thing — the
  2p3 shape).

  The witness satisfies the ENCODED postulate fields, not the text's
  full content (the motion/rest mechanics, the recursive composition
  operator, the surface-change machinery — GAP-41's disclosures are
  unaffected).

  Theorems registered (kind `model`, pars 2):
  `postulateWitness_holds`, `witness_fullStack`,
  `postulateWitness_threeElements`. All plumbing is `def`-level.
-/
import Ethica.Pars2.Postulata
import Ethica.Pars2.Composition

namespace Ethica.Pars2.Models.PostulateWitness

open Ethica.Pars1 Ethica.Pars2
open EthicaWorld Pars2World Ethica.Pars1.CausalWorld

/-! ## The seven-element world -/

/-- The witness universe, seven elements: `god` (the one substance),
    `body` (the human body), `fluid`/`soft`/`hard` (the three post. 2
    kinds of parts), `ext1`/`ext2` (two distinct external bodies). -/
inductive Pw
  | god | body | fluid | soft | hard | ext1 | ext2

/-! ## Distinctness plumbing (def-level, kernel-checked injection) -/

/-- Witness distinctness: kernel-checked constructor injection (the
    `Bool.noConfusion` idiom of `ParallelismBench.lean`). -/
def body_ne_god : Pw.body ≠ Pw.god := fun h => Pw.noConfusion h
def fluid_ne_god : Pw.fluid ≠ Pw.god := fun h => Pw.noConfusion h
def soft_ne_god : Pw.soft ≠ Pw.god := fun h => Pw.noConfusion h
def god_ne_body : Pw.god ≠ Pw.body := fun h => Pw.noConfusion h
def god_ne_fluid : Pw.god ≠ Pw.fluid := fun h => Pw.noConfusion h
def body_ne_fluid : Pw.body ≠ Pw.fluid := fun h => Pw.noConfusion h
def fluid_ne_soft : Pw.fluid ≠ Pw.soft := fun h => Pw.noConfusion h
def ext1_ne_ext2 : Pw.ext1 ≠ Pw.ext2 := fun h => Pw.noConfusion h
def ext1_ne_body : Pw.ext1 ≠ Pw.body := fun h => Pw.noConfusion h
def ext2_ne_body : Pw.ext2 ≠ Pw.body := fun h => Pw.noConfusion h

/-! ## The base layer — one shared `EthicaWorld` path -/

/-- Only `god` is in itself / per se conceived / existence-involving;
    everything else is in another (a mode), conceived through another,
    constrained. Attribute-perception: only `god` itself is perceived
    as constituting essence (the bench precedent). -/
instance ethicaWorldW : EthicaWorld Pw where
  inItself x                    := x = Pw.god
  perSeConceived x              := x = Pw.god
  involvesExistence x           := x = Pw.god
  natureRequiresExistence x     := x = Pw.god
  inAnother x                   := x ≠ Pw.god
  conceivedThroughAnother x     := x ≠ Pw.god
  limitedBy _ _                 := False
  intellectPerceivesAsEssence _ a := a = Pw.god
  absolutelyInfinite x          := x = Pw.god
  expressesEternalEssence _     := True
  -- Expression relation (row ont-exprimit): empty, disclosed. This
  -- witness exists to discharge the postulata, not expression; the
  -- modes here (`ext1`, `ext2`, `body`) express nothing, and that is
  -- stated rather than papered over with `True`.
  exprimit _ _                  := False
  freelyExistent x              := x = Pw.god
  constrained x                 := x ≠ Pw.god
  eternal x                     := x = Pw.god
  -- A6 vocabulary (row ont-objContinetur): `Pw.god` is the only idea
  -- (`Idea _ := True`, `ideaOf i _ := i = Pw.god` in `pars2HubW`), so a
  -- comprehension relation has one candidate idea to be about. What is
  -- forced is that OBJECT, not the relation: the field is unconstrained
  -- vocabulary (`Definitions.lean`: "a world may make it empty or
  -- total"), so reading it as total here is a choice, disclosed
  -- (see `benchPars2Comprehension` below).
  objContinetur i _             := i = Pw.god
  -- Quatenus relation (row ont-refertur): empty — this witness is
  -- body-side (the postulata); the inhabited `refertur` is
  -- `Models/ReferturWitness.lean` (disclosed).
  refertur _ _                  := False

/-- All Pars I base axioms hold on `Pw`: the A1/A2 disjunctions are
    classical excluded instances of `x = god` ( Classical.choice is on
    the audit whitelist); the iff-fields are `Iff.rfl` (both sides
    unfold to the same predicate); the A5ₛ restriction fires only on
    `god`, which shares its own attribute. -/
instance pars1AxiomsW : Pars1Axioms Pw where
  ax1_inItselfOrInAnother := fun x => Classical.em (x = Pw.god)
  ax1_exclusive := fun _ h => h.2 h.1
  ax2_perSeOrThroughAnother := fun x => Classical.em (x = Pw.god)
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
    have hs : s = Pw.god := h.1
    subst hs
    exact ⟨Pw.god, ⟨⟨rfl, rfl⟩, rfl⟩⟩
  ax_IsGod_has_attribute_of         := fun g _ _ hg _ h₃ => ⟨hg.1, h₃.2⟩
  ax_eternal_iff_involvesExistence  := fun _ => Iff.rfl

/-- The causal layer on `Pw`: `Cause` total, `intelligibleThrough`
    universal (the cheapest reading consistent with A4 — the bench
    caveat), both follows-from primitives universal, the finite-side
    vocabulary empty. -/
instance causalWorldW : CausalWorld Pw where
  toEthicaWorld                  := ethicaWorldW
  Cause _ _                      := True
  intelligibleThrough _ _        := True
  sequiturAbsolutaNatura _       := True
  caditIntellectumInfinitum _    := True
  sequiturModificato _           := True
  causeOfEssence _ _             := True
  finitaDeterminateExistens _    := False
  sequiturModificationeFinita _ _ := False

/-- All causal axioms hold on `Pw`. A5ₛ fires only where both elements
    are substances — i.e. both are `god` — and `sameNature god god`
    holds (witnessed by `god` itself as the shared attribute); A27 and
    the A31 coverage field are trivial against the universal
    primitives. -/
instance causalAxiomsW : CausalAxioms Pw where
  toPars1Axioms := pars1AxiomsW
  ax4_effectIntelligibleThroughCause _ _ _ := trivial
  ax_exNecessitateDivinae _ _              := trivial
  ax_inGod_under_infinite_intellect _ _ _  := trivial
  ax5_noCommonNoIntelligibility := by
    intro x y hx hy hno _
    have h₁ : x = Pw.god := hx.1
    have h₂ : y = Pw.god := hy.1
    subst h₁; subst h₂
    exact hno ⟨Pw.god, ⟨⟨rfl, rfl⟩, rfl⟩, ⟨⟨rfl, rfl⟩, rfl⟩⟩

/-! ## The D10 hub over `Pw` — the Pars II vocabulary, read
       non-trivially on the postulate side -/

/-- The hub over `Pw` (one shared `EthicaWorld` — the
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
instance pars2HubW : Pars2CausalWorld Pw where
  -- GAP-67: the Part II closing block's five vocabulary fields — read
  -- `False` in this world (not inhabited here; width unchanged).
  confusa _ := False
  Falsa _ := False
  formaFalsitatis _ := False
  cognitioDurationis _ _ := False
  distinguitVerumAFalso _ := False
  toCausalWorld := causalWorldW
  Cogitatio _             := True
  Extensio _              := True
  Corpus x                := x = Pw.body ∨ x = Pw.ext1 ∨ x = Pw.ext2
  pertinetEssentiae _ _   := True
  Idea _                  := True
  ideaOf i _              := i = Pw.god
  intrinsecasVeraeIdeae _ := True
  duratioIndefinita _     := False
  Perfectio _             := True
  ResSingularis x         := x ≠ Pw.god
  Homo _                  := False
  ModusCogitandi _        := True
  Affectus _              := False
  inEodemIndividuo _ _    := False
  afficitur c _           := c = Pw.body
  percipitur _            := False
  Mens _                  := False
  CorpusHumanum x         := x = Pw.body
  parsCorporis p c        :=
    c = Pw.body ∧ (p = Pw.fluid ∨ p = Pw.soft ∨ p = Pw.hard)
  Fluidum x               := x = Pw.fluid
  Molle x                 := x = Pw.soft
  Durum x                 := x = Pw.hard
  afficiturExterno _ _    := True
  indigetAdConservandum c _ := c = Pw.body
  ExternumAd y c          := y ≠ c
  impingit p q            := p = Pw.fluid ∧ q = Pw.soft
  movetPotest c _         := c = Pw.body
  disponitPotest c _      := c = Pw.body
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

/-- Pars II's five stated axioms hold on `Pw` (2a1/2a2/2a3/2a5 fire
    vacuously through their empty antecedents — `Homo`/`Affectus`/
    `percipitur` empty, the bench precedent, disclosed; 2a4 is
    witnessed non-vacuously by the body `body` affected by the two
    DISTINCT modifications `fluid` and `soft`). -/
instance pars2AxiomsW : Pars2Axioms Pw where
  ax21_hominisEssentiaNonInvolvitExistentiam _ hx := hx.elim
  ax22_homoCogitat _ hx                           := hx.elim
  ax23_affectusIndigentIdea _ _ ha                := ha.elim
  ax24_corpusMultisModisAfficitur :=
    ⟨Pw.body, Pw.fluid, Pw.soft, Or.inl rfl, rfl, rfl, fluid_ne_soft⟩
  ax25_nullaResSingularisPraeterCorporaEtCogitandiModos _ _ hp :=
    hp.elim

/-- **A6 (A45) holds on this world**: `ideaOf i x` and
    `objContinetur i x` are the same proposition (`i = Pw.god`), so the
    agreement biconditional is `Iff.rfl` — the god-idea objectively
    contains every thing (the 2p3 shape). -/
instance pars2ComprehensionW : Pars2Comprehension Pw where
  ax6_ideaAgreesWithIdeatum _ _ _ := Iff.rfl

/-! ## The POSTULATA discharged non-vacuously -/

/-- All six postulate fields hold on `Pw` — each "plurimis" gets its
    distinct witnesses: post. 1's two distinct parts (`fluid` ≠
    `soft`), post. 2's three distinct kinds, posts. 3/4/6's two
    distinct external bodies (`ext1` ≠ `ext2`), post. 5's fluid-impinges-
    on-soft core under an external body. -/
instance pars2PostulataW : Pars2Postulata Pw where
  ax2post1_compositumExIndividuis :=
    ⟨Pw.body, rfl, body_ne_god,
      ⟨Pw.fluid, Pw.soft,
        ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr (Or.inl rfl)⟩,
        fluid_ne_soft, fluid_ne_god, soft_ne_god⟩⟩
  ax2post2_quaedamFluidaQuaedamMolliaDura :=
    ⟨Pw.body, Pw.fluid, Pw.soft, Pw.hard,
      rfl,
      ⟨rfl, Or.inl rfl⟩,
      ⟨rfl, Or.inr (Or.inl rfl)⟩,
      ⟨rfl, Or.inr (Or.inr rfl)⟩,
      rfl, rfl, rfl⟩
  ax2post3_afficiturABExternis :=
    ⟨Pw.body, Pw.fluid, Pw.ext1, Pw.ext2,
      rfl,
      ⟨rfl, Or.inl rfl⟩,
      Or.inr (Or.inl rfl), Or.inr (Or.inr rfl),
      ext1_ne_ext2, trivial, trivial⟩
  ax2post4_indigetMultisCorporibus :=
    ⟨Pw.body, Pw.ext1, Pw.ext2,
      rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl),
      ext1_ne_ext2, rfl, rfl⟩
  ax2post5_parsFluidaImpingitInMollem :=
    ⟨Pw.body, Pw.fluid, Pw.soft, Pw.ext1,
      rfl,
      ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr (Or.inl rfl)⟩,
      rfl, rfl, ext1_ne_body, ⟨rfl, rfl⟩⟩
  ax2post6_potestMovereEtDisponere :=
    ⟨Pw.body, Pw.ext1, Pw.ext2,
      rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl),
      ext1_ne_ext2, ext1_ne_body, ext2_ne_body,
      rfl, rfl, rfl, rfl⟩

/-! ## The finding -/

/-- The six POSTULATA hold on the witness world — the satisfiability
    witness proper: every field discharged NON-VACUOUSLY (distinct
    witnesses for every "plurimis"), over the FULL committed register
    (see `postulateWitness_fullStack`). -/
theorem postulateWitness_holds : Pars2Postulata Pw := inferInstance

/-- The witness carries the FULL committed register — every
    `Pars1Axioms`, `CausalAxioms` and `Pars2Axioms` field on the D10
    hub over one shared `EthicaWorld` (the `ParallelismBench`
    pattern) — AND all six postulate fields. Joint satisfiability of
    the stated postulates with the register, kernel-checked. Airtight
    caveat (disclosed): satisfiable TODAY; a future constraint on the
    still-unconstrained vocabulary could still make it jointly
    inconsistent — rerun this witness after any such change.

    Name note: the theorem is named `witness_fullStack` (not
    `postulateWitness_fullStack`) so the axiom-audit's single-line
    `#print axioms` output stays under Lean's message wrap width —
    the audit's parser is line-shaped (see the script's §3); a longer
    name wraps the whitelisted axiom list `[propext, Classical.choice,
    Quot.sound]` across lines and the gate fails CLOSED on wrapped
    lines (unparsable probe line, exit 1). -/
theorem witness_fullStack :
    Pars1Axioms Pw ∧ CausalAxioms Pw ∧ Pars2Axioms Pw ∧ Pars2Postulata Pw :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- The witness world has at least three elements — kernel-checked:
    the ≥3-element requirement of GAP-41's constructibility note
    (post. 1's body + two distinct parts). -/
theorem postulateWitness_threeElements :
    ∃ x y z : Pw, x ≠ y ∧ y ≠ z ∧ x ≠ z :=
  ⟨Pw.god, Pw.body, Pw.fluid, god_ne_body, body_ne_fluid, god_ne_fluid⟩

/-- Sanity: the human body is a particular thing distinct from God. -/
example : ResSingularis Pw.body := body_ne_god

/-- Sanity: the fluid part impinges on the soft part (post. 5's core
    relation is inhabited, not vacuous). -/
example : impingit Pw.fluid Pw.soft := ⟨rfl, rfl⟩

end Ethica.Pars2.Models.PostulateWitness

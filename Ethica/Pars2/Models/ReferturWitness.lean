/-
  Spinoza, *Ethica* Pars II — non-vacuity witness for the quatenus relation
  `refertur` (row `ont-refertur`) and for 2p32's priced hypotheses.

  The finding this file closes (kernel-checked): every other `EthicaWorld`
  instance in the repository reads `refertur _ _ := False`, and
  `prop_232_omnesIdeaeVerae`'s hypothesis `hrefertur` would then be
  satisfiable only vacuously. GAP-46's second standing process rule (added
  after the `exprimit` review) demands that every newly added relation ship
  with an INHABITED witness and at least one theorem whose hypothesis it can
  satisfy non-vacuously. The `PostulateWitness` precedent — and the pair of
  `ExpressionWitness` files for `exprimit` — is the pattern applied here.

  The witness universe (`Rw`, three elements):
  - `god`  — the one substance (God);
  - `idea` — an idea (`Idea Rw.idea`, a thing distinct from God);
  - `modus` — a particular thing that is NOT an idea (`Idea Rw.modus` is
    false), so `Idea` is not the universal predicate on this world.

  The quatenus relation is read `refertur x y := y = Rw.god`: every thing is
  referred to God, and it is the TARGET that the relation is total on.
  `refertur Rw.idea Rw.god` holds by `rfl`; `refertur` is empty at any other
  target (`refertur Rw.idea Rw.modus` unfolds to `Rw.modus = Rw.god`, false).
  This is the free choice that turns the world into a witness — the field is
  unconstrained vocabulary (`Ethica/Pars1/Definitions.lean`: a world may make
  it empty or total), and `Models/PostulateWitness.lean` reads the SAME
  `Pars2World` class with `refertur _ _ := False`. Disclosed: the witness
  shows the relation INHABITED and 2p32's hypotheses satisfiable; it does not
  show that `refertur` distinguishes God-references from mind-references
  (2p28's target), nor that the quatenus *respect* is expressible (the binary
  relation has no slot for it — GAP-18's M3 note).

  The truth predicate `Vera` (row `ont2-Vera`) is read `x = god ∨ x = idea` —
  the same two things that satisfy `Idea`. It is therefore inhabited
  (`Vera Rw.idea`) and its content is not vacuous; it is NOT tied to
  agreement or to `intrinsecasVeraeIdeae` anywhere.

  What is kernel-checked here (all nine facts, every proof closed, none by
  `False.elim`):
  - `referturInhabited` — `∃ x y : Rw, refertur x y` (the relation has a
    non-empty graph: `(idea, god)`);
  - `veraInhabited` — `∃ i : Rw, Vera i`;
  - `isGodR` — `IsGod Rw.god`;
  - `hreferturHolds` — the exact shape of the former 2p32 bridge
    `hrefertur` (now DISCHARGED from the theorem, retained as a lemma),
    `∀ i g, IsGod g → refertur i g → InGod hexists i`, proved with the
    hypotheses DISCARDED (the relation is total on `god`, and `InGod` is
    `inAnother x ∨ x = god`, discharged classically);
  - `hveritasHolds` — the exact shape of 2p32's remaining hypothesis, proved by
    `Idea → Vera` (the two predicates coincide here), the agreement premise
    discarded;
  - `witness_232` — `prop_232_omnesIdeaeVerae` instantiated at
    `(i, g) = (idea, god)` with `hveritas` discharged by
    `hveritasHolds` (`hrefertur` is now internal, P15): the conclusion is
    INHABITED (`Vera idea`, `InGod idea`, agreement from A45) — the
    theorem fires, non-vacuously;
  - `witness_fullStack` — the full committed register holds on `Rw`
    (`Pars1Axioms` + `CausalAxioms` + `Pars2Axioms` + `Pars2Comprehension` on
    the D10 hub), jointly with the witness.

  What the witness does NOT show (disclosed, per GAP-46's relation rule): the
  relation's content — `refertur` is total on the target here and empty on
  every other instance; a world where `refertur` holds of some target other
  than God (2p28's *ad mentem*) is not built; the quatenus respect is not
  statable anywhere; and the agreement premise's derivation uses A45 directly
  (as in the theorem), not 2p7c.

  Theorems registered (kind `model`, Pars II) — nine rows: `cm2p32_referturInhabited`,
  `cm2p32_veraInhabited`, `cm2p32_isGodR`, `cm2p32_hreferturHolds`,
  `cm2p32_hveritasHolds`, `cm2p32_witness232`, `cm2p32_witnessFullStack`.
-/
import Ethica.Pars2.Composition
import Ethica.Pars2.Propositions

namespace Ethica.Pars2.Models.ReferturWitness

open Ethica.Pars1 Ethica.Pars2
open EthicaWorld Pars2World Ethica.Pars1.CausalWorld

/-! ## The three-element world -/

/-- The witness universe: `god` (the one substance), `idea` (an idea), and
    `modus` (a thing that is not an idea). -/
inductive Rw
  | god | idea | modus

/-! ## Distinctness plumbing (def-level, kernel-checked injection) -/

def idea_ne_god : Rw.idea ≠ Rw.god := fun h => Rw.noConfusion h
def modus_ne_god : Rw.modus ≠ Rw.god := fun h => Rw.noConfusion h
def modus_ne_idea : Rw.modus ≠ Rw.idea := fun h => Rw.noConfusion h
def god_ne_idea : Rw.god ≠ Rw.idea := fun h => Rw.noConfusion h

/-! ## The base layer — only `god` is a substance -/

/-- The base `EthicaWorld` on `Rw`. `refertur x y := y = Rw.god` — the
    quatenus relation is INHABITED here (row `ont-refertur`); every other
    instance in the repository reads it `False`. Disclosed: total on the
    target `god`, empty on any other target. -/
instance ethicaWorldR : EthicaWorld Rw where
  inItself x                    := x = Rw.god
  perSeConceived x              := x = Rw.god
  involvesExistence x           := x = Rw.god
  natureRequiresExistence x     := x = Rw.god
  inAnother x                   := x ≠ Rw.god
  conceivedThroughAnother x     := x ≠ Rw.god
  limitedBy _ _                 := False
  intellectPerceivesAsEssence _ a := a = Rw.god
  absolutelyInfinite x          := x = Rw.god
  expressesEternalEssence _     := True
  -- row `ont-exprimit`: empty here — this file witnesses the quatenus
  -- relation, not expression (the PostulateWitness precedent, disclosed).
  exprimit _ _                  := False
  freelyExistent x              := x = Rw.god
  constrained x                 := x ≠ Rw.god
  eternal x                     := x = Rw.god
  objContinetur i _             := i = Rw.god
  -- ROW `ont-refertur`, INHABITED here (the point of the file):
  -- "x is referred to god". The target slot is `god`; `refertur x y` is
  -- `y = Rw.god`, so `refertur Rw.idea Rw.god` holds by `rfl`.
  refertur _ y                  := y = Rw.god

/-- All Pars I base axioms hold on `Rw`: the A1/A2 disjunctions are classical
    excluded instances of `x = god` (`Classical.choice` is on the audit
    whitelist); the iff-fields are `Iff.rfl`; the A5ₛ restriction fires only
    on `god`, which shares its own attribute. -/
instance pars1AxiomsR : Pars1Axioms Rw where
  ax1_inItselfOrInAnother := fun x => Classical.em (x = Rw.god)
  ax1_exclusive := fun _ h => h.2 h.1
  ax2_perSeOrThroughAnother := fun x => Classical.em (x = Rw.god)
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
    have hs : s = Rw.god := h.1
    subst hs
    exact ⟨Rw.god, ⟨⟨rfl, rfl⟩, rfl⟩⟩
  ax_IsGod_has_attribute_of         := fun g _ _ hg _ h₃ => ⟨hg.1, h₃.2⟩
  ax_eternal_iff_involvesExistence  := fun _ => Iff.rfl

/-- The causal layer on `Rw`: `Cause` total, `intelligibleThrough` universal,
    both follows-from primitives universal, the finite-side vocabulary
    empty (the PostulateWitness reading). -/
instance causalWorldR : CausalWorld Rw where
  toEthicaWorld                  := ethicaWorldR
  Cause _ _                      := True
  intelligibleThrough _ _        := True
  sequiturAbsolutaNatura _       := True
  caditIntellectumInfinitum _    := True
  sequiturModificato _           := True
  causeOfEssence _ _             := True
  finitaDeterminateExistens _    := False
  sequiturModificationeFinita _ _ := False

/-- All causal axioms hold on `Rw` (the PostulateWitness discharge: A5ₛ fires
    only where both elements are substances, i.e. both are `god`). -/
instance causalAxiomsR : CausalAxioms Rw where
  toPars1Axioms := pars1AxiomsR
  ax4_effectIntelligibleThroughCause _ _ _ := trivial
  ax_exNecessitateDivinae _ _              := trivial
  ax_inGod_under_infinite_intellect _ _ _  := trivial
  ax5_noCommonNoIntelligibility := by
    intro x y hx hy hno _
    have h₁ : x = Rw.god := hx.1
    have h₂ : y = Rw.god := hy.1
    subst h₁; subst h₂
    exact hno ⟨Rw.god, ⟨⟨rfl, rfl⟩, rfl⟩, ⟨⟨rfl, rfl⟩, rfl⟩⟩

/-! ## The D10 hub over `Rw` — the Pars II vocabulary read non-trivially -/

/-- The hub over `Rw` (one shared `EthicaWorld` — the hub pattern).
    `Idea x := x = god ∨ x = idea` (so `modus` is not an idea),
    `ideaOf i _ := i = god` with `objContinetur i _ := i = god` (A45 is
    `Iff.rfl`), `Vera x := x = god ∨ x = idea` (row `ont2-Vera`, inhabited at
    `idea`). All other Pars II vocabulary is empty/false, as on
    `PostulateWitness`. -/
instance pars2HubR : Pars2CausalWorld Rw where
  -- GAP-67: the Part II closing block's five vocabulary fields — read
  -- `False` in this world (not inhabited here; width unchanged).
  confusa _ := False
  Falsa _ := False
  formaFalsitatis _ := False
  cognitioDurationis _ _ := False
  distinguitVerumAFalso _ := False
  toCausalWorld := causalWorldR
  Cogitatio _             := True
  Extensio _              := True
  Corpus x                := x = Rw.modus
  pertinetEssentiae _ _   := True
  Idea x                  := x = Rw.god ∨ x = Rw.idea
  ideaOf i _              := i = Rw.god
  intrinsecasVeraeIdeae _ := True
  -- the 2p32 truth predicate (row ont2-Vera): INHABITED here — the two
  -- things that are ideas (`god`, `idea`) are the two that are true. No
  -- tie to agreement or to `intrinsecasVeraeIdeae` is committed.
  Vera x                  := x = Rw.god ∨ x = Rw.idea
  duratioIndefinita _     := False
  Perfectio _             := True
  ResSingularis x         := x ≠ Rw.god
  Homo _                  := False
  ModusCogitandi _        := True
  Affectus _              := False
  inEodemIndividuo _ _    := False
  afficitur c _           := c = Rw.modus
  percipitur _            := False
  Mens _                  := False
  CorpusHumanum _         := False
  parsCorporis _ _        := False
  Fluidum _               := False
  Molle _                 := False
  Durum _                 := False
  afficiturExterno _ _    := False
  indigetAdConservandum _ _ := False
  ExternumAd y c          := y ≠ c
  impingit _ _            := False
  movetPotest _ _         := False
  disponitPotest _ _      := False
  communeOmnibusPartiToti _ := False
  communeHumanoExterno _  := False
  sequiturExIdea _ _      := False
  cognitioPrimiGeneris _  := False
  cognitioSecundiGeneris _ := False
  cognitioTertiiGeneris _ := False
  necessarioContemplatur _ _ := False
  contingenterContemplatur _ _ := False
  subSpecieAeternitatis _ _ := False
  involvitEssentiamDei _  := False
  cognitioEssentiaeDei _  := False
  Affirmatio _            := False
  Negatio _               := False
  involvitAffirmationem _ _ := False
  -- Aversion relation (row ont-aversatur, Pars II–III layer): empty — this
  -- file witnesses the quatenus relation only; the inhabited `aversatur` is
  -- `Ethica/Pars3/Models/AversioWitness.lean` (disclosed).
  aversatur _ _ := False
  -- `secluditExistentiam`, `recordatur`, `imaginatur` HOISTED to `Pars2World`
  -- (D26's rule; GAP-66): empty here.
  secluditExistentiam _ _ := False
  recordatur _ _ := False
  imaginatur _ _ := False
  -- GAP-66 (P2p14–18, P2p24–27): the six new Pars II vocabulary fields, empty on this world (disclosed).
  aptaAdPluraPercipiendum _ := False
  compositaExPluribusIdeis _ := False
  involvitNaturam _ _ := False
  involvitCognitionemAdequatam _ _ := False
  utPraesensContemplatur _ _ := False
  simulAffectumSemel _ _ _ := False

/-- Pars II's five stated axioms hold on `Rw`: 2a1/2a2/2a3/2a5 fire vacuously
    through their empty antecedents (`Homo`/`Affectus`/`percipitur` empty);
    2a4 is witnessed non-vacuously by the body `modus` affected by the two
    distinct modifications `god` and `idea`. -/
instance pars2AxiomsR : Pars2Axioms Rw where
  ax21_hominisEssentiaNonInvolvitExistentiam _ hx := hx.elim
  ax22_homoCogitat _ hx                           := hx.elim
  ax23_affectusIndigentIdea _ _ ha                := ha.elim
  ax24_corpusMultisModisAfficitur :=
    ⟨Rw.modus, Rw.god, Rw.idea, rfl, rfl, rfl, god_ne_idea⟩
  ax25_nullaResSingularisPraeterCorporaEtCogitandiModos _ _ hp := hp.elim

/-- **A6 (A45) holds on this world**: `objContinetur i x` and `ideaOf i x` are
    the same proposition (`i = Rw.god`), so the agreement biconditional is
    `Iff.rfl`. -/
instance pars2ComprehensionR : Pars2Comprehension Rw where
  ax6_ideaAgreesWithIdeatum _ _ _ := Iff.rfl

/-! ## The kernel-checked facts -/

/-- **The quatenus relation is INHABITED**: `refertur Rw.idea Rw.god` holds, so
    `∃ x y, refertur x y` — not by `False.elim`, by `rfl` (the relation unfolds
    to `Rw.god = Rw.god`). Every other instance sets the field to `False`. -/
theorem referturInhabited : ∃ x y : Rw, refertur x y :=
  ⟨Rw.idea, Rw.god, rfl⟩

/-- **The truth predicate is INHABITED**: `Vera Rw.idea` (row `ont2-Vera`), a
    thing that is an idea and not God. -/
theorem veraInhabited : ∃ i : Rw, Vera i :=
  ⟨Rw.idea, Or.inr rfl⟩

/-- `god` is God on this world. -/
theorem isGodR : IsGod Rw.god :=
  ⟨⟨rfl, rfl⟩, rfl, ⟨Rw.god, ⟨rfl, rfl⟩, rfl⟩, fun _ _ => trivial⟩

/-- Every `IsGod` on `Rw` IS `Rw.god` (`IsGod g` opens with `Substance g`). -/
theorem isGodR_unique (g : Rw) (hg : IsGod g) : g = Rw.god := hg.1.1

/-- The named witness `god hexists` is `Rw.god` on this world (routed through
    `god_isGod` and `isGodR_unique`, not definitional — `god` is a `choose`). -/
theorem godAt (hexists : ∃ g : Rw, IsGod g) : Pars1.god hexists = Rw.god :=
  isGodR_unique _ (Pars1.god_isGod hexists)

/-- The former 2p32 bridge shape, retained as a lemma after its discharge:
    `hrefertur` (`∀ i g, IsGod g → refertur i g → InGod hexists i`). The
    hypotheses beyond `InGod` are DISCARDED — `InGod` is
    `inAnother x ∨ x = god`, so it holds classically for every `i`; what this
    adds is that the relation's target slot is occupied (`refertur i god`),
    not that the proof uses `refertur`'s content. -/
theorem hreferturHolds (hexists : ∃ g : Rw, IsGod g) :
    ∀ i g : Rw, IsGod g → refertur i g → InGod hexists i :=
  fun i _ _ _ => by
    by_cases h : i = Rw.god
    · exact Or.inr (h.trans (godAt hexists).symm)
    · exact Or.inl h

/-- **2p32's second priced hypothesis, satisfied**: the exact shape of
    `hveritas` (`∀ i, Idea i → InGod hexists i → (∀ x, objContinetur i x ↔
    ideaOf i x) → Vera i`). On this world `Vera` and `Idea` coincide, so the
    proof is the hypothesis `Idea i` itself; the `InGod` and agreement
    premises are DISCARDED. -/
theorem hveritasHolds (hexists : ∃ g : Rw, IsGod g) :
    ∀ i : Rw, Idea i → InGod hexists i →
      (∀ x : Rw, objContinetur i x ↔ ideaOf i x) → Vera i :=
  fun _ hi _ _ => hi

/-- **2p32 on the witness world**: `prop_232_omnesIdeaeVerae` instantiated at
    `(i, g) = (idea, god)` with its remaining priced hypothesis `hveritas`
    discharged by `hveritasHolds` (`hrefertur` is now internal, P15). The
    conclusion is inhabited: `Vera idea`, `InGod idea`, and the agreement
    from A45 — the theorem fires non-vacuously, and its `href` premise
    `refertur idea god` is a real inhabitant of the relation (`rfl`). -/
theorem witness_232 (hexists : ∃ g : Rw, IsGod g) :
    Vera Rw.idea ∧ InGod hexists Rw.idea ∧
      (∀ x : Rw, objContinetur Rw.idea x ↔ ideaOf Rw.idea x) :=
  prop_232_omnesIdeaeVerae hexists
    (hveritasHolds hexists) Rw.idea Rw.god isGodR (Or.inr rfl) rfl

/-- The witness carries the FULL committed register — every `Pars1Axioms`,
    `CausalAxioms`, `Pars2Axioms` and `Pars2Comprehension` field on the D10
    hub over one shared `EthicaWorld`. Airtight caveat (disclosed): satisfiable
    TODAY; a future constraint on the still-unconstrained vocabulary could
    still make this world jointly inconsistent — rerun this witness after any
    such change. Named short (`witness_fullStack`, the PostulateWitness
    precedent) so the axiom audit's line-shaped `#print axioms` output does
    not wrap. -/
theorem witness_fullStack :
    Pars1Axioms Rw ∧ CausalAxioms Rw ∧ Pars2Axioms Rw ∧
      Pars2Comprehension Rw :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- Sanity: `refertur` is empty at the non-God target `modus` — it is the
    TARGET slot that `god` fills (`Rw.modus = Rw.god` is false). -/
example : ¬ refertur Rw.idea Rw.modus := modus_ne_god

end Ethica.Pars2.Models.ReferturWitness

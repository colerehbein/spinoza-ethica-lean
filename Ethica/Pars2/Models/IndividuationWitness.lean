/-
  Spinoza, *Ethica* Pars II — non-vacuity witness for the one-idea-per-ideatum
  principle `Pars2Individuation.ax46_ideaIndividuatur` (A46, row `aux46`) and for
  `prop_24_divineIdeaUnique`.

  GAP-46's second standing process rule requires a newly added commitment to
  be INHABITED in a committed model and to satisfy a theorem's hypothesis
  non-vacuously. The principle is not a relation — the Latin has no verb
  *individuat* (the inventory regex matched the noun *individuum*) — so the
  witness checks the principle itself: a world where `Idea` has two distinct
  members (`ideaA`, `ideaB`), `ideaOf` has two distinct fibres
  (`ideaA ↦ god`, `ideaB ↦ thing`), and the principle holds without
  collapsing all ideas into one.

  The witness universe (`Iw`, four elements):
  - `god`   — the one substance;
  - `ideaA` — the idea of `god` (`ideaOf ideaA god`);
  - `ideaB` — the idea of `thing` (`ideaOf ideaB thing`);
  - `thing` — a non-idea with no idea of its own other than `ideaB`.

  `Idea x` is `x = ideaA ∨ x = ideaB`; `ideaOf` is the two-fibre function
  `ideaOfI`. The principle `ax46_ideaIndividuatur` holds because each fibre is a
  singleton: `ideaOf i x` and `ideaOf j x` force `i = j`. It is NOT trivial:
  `twoDistinctIdeata` exhibits two distinct ideas of two distinct ideata, so
  the principle does not collapse `Idea` to a singleton; `witness_24` fires
  `prop_24_divineIdeaUnique` at an ARBITRARY idea of God and derives it
  equals `ideaA` through A46.

  What this witness does NOT show (disclosed): it is a small finite model;
  it does not show that Spinoza's text states the general principle (only
  2p4's *unica* and 2p8s's *distinguantur* anchor it), nor that the
  principle follows from the prior register (it does not — it is the Section
  III commitment A46), nor that the idea-individuation principle extends to
  modes/bodies (that is GAP-34/GAP-41 territory).

  Kernel-checked facts (theorems, all registered as kind `model`, Pars II):
  - `individuaturInhabited` — the principle's antecedent pair is inhabited
    (`Idea ideaA ∧ ideaOf ideaA god`);
  - `twoDistinctIdeata` — `Idea` is not a singleton and `ideaOf` has two
    distinct fibres (so the principle is not the collapse of all ideas);
  - `witness_24` — `prop_24_divineIdeaUnique` fires on `Iw` with an
    arbitrary idea of God; the conclusion is inhabited and the uniqueness
    conjunct is derived from A46;
  - `witness_fullStack` — the full committed register holds on `Iw`
    (`Pars1Axioms`, `CausalAxioms`, `Pars2Axioms`, `Pars2Comprehension`,
    `Pars2Individuation` on the D10 hub).
-/
import Ethica.Pars2.Composition
import Ethica.Pars2.Propositions

namespace Ethica.Pars2.Models.IndividuationWitness

open Ethica.Pars1 Ethica.Pars2
open EthicaWorld Pars2World Ethica.Pars1.CausalWorld

/-! ## The four-element world -/

/-- The witness universe: `god` (the one substance), two ideas `ideaA` and
    `ideaB`, and a non-idea `thing`. -/
inductive Iw
  | god | ideaA | ideaB | thing

def ideaA_ne_god : Iw.ideaA ≠ Iw.god := fun h => Iw.noConfusion h
def god_ne_ideaA : Iw.god ≠ Iw.ideaA := fun h => Iw.noConfusion h
def ideaA_ne_ideaB : Iw.ideaA ≠ Iw.ideaB := fun h => Iw.noConfusion h
def god_ne_thing : Iw.god ≠ Iw.thing := fun h => Iw.noConfusion h

/-- `ideaOfI` — two fibres: `ideaA` is the idea of `god`, `ideaB` is the
    idea of `thing`, and no other pair holds. -/
def ideaOfI : Iw → Iw → Prop
  | .ideaA, .god => True
  | .ideaB, .thing => True
  | _, _ => False

/-! ## The base layer — only `god` is a substance -/

instance ethicaWorldI : EthicaWorld Iw where
  inItself x                    := x = Iw.god
  perSeConceived x              := x = Iw.god
  involvesExistence x           := x = Iw.god
  natureRequiresExistence x     := x = Iw.god
  inAnother x                   := x ≠ Iw.god
  conceivedThroughAnother x     := x ≠ Iw.god
  limitedBy _ _                 := False
  intellectPerceivesAsEssence _ a := a = Iw.god
  absolutelyInfinite x          := x = Iw.god
  expressesEternalEssence _     := True
  exprimit _ _                  := False
  freelyExistent x              := x = Iw.god
  constrained x                 := x ≠ Iw.god
  eternal x                     := x = Iw.god
  -- A6's vocabulary, set equal to `ideaOfI` so `Pars2Comprehension` is
  -- `Iff.rfl`; the two-fibre graph is the point of this world.
  objContinetur i x             := ideaOfI i x
  refertur _ _                  := False

instance pars1AxiomsI : Pars1Axioms Iw where
  ax1_inItselfOrInAnother := fun x => Classical.em (x = Iw.god)
  ax1_exclusive := fun _ h => h.2 h.1
  ax2_perSeOrThroughAnother := fun x => Classical.em (x = Iw.god)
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
    have hs : s = Iw.god := h.1
    subst hs
    exact ⟨Iw.god, ⟨⟨rfl, rfl⟩, rfl⟩⟩
  ax_IsGod_has_attribute_of         := fun g _ _ hg _ h₃ => ⟨hg.1, h₃.2⟩
  ax_eternal_iff_involvesExistence  := fun _ => Iff.rfl

instance causalWorldI : CausalWorld Iw where
  toEthicaWorld                  := ethicaWorldI
  Cause _ _                      := True
  intelligibleThrough _ _        := True
  sequiturAbsolutaNatura _       := True
  caditIntellectumInfinitum _    := True
  sequiturModificato _           := True
  causeOfEssence _ _             := True
  finitaDeterminateExistens _    := False
  sequiturModificationeFinita _ _ := False

instance causalAxiomsI : CausalAxioms Iw where
  toPars1Axioms := pars1AxiomsI
  ax4_effectIntelligibleThroughCause _ _ _ := trivial
  ax_exNecessitateDivinae _ _              := trivial
  ax_inGod_under_infinite_intellect _ _ _  := trivial
  ax5_noCommonNoIntelligibility := by
    intro x y hx hy hno _
    have h₁ : x = Iw.god := hx.1
    have h₂ : y = Iw.god := hy.1
    subst h₁; subst h₂
    exact hno ⟨Iw.god, ⟨⟨rfl, rfl⟩, rfl⟩, ⟨⟨rfl, rfl⟩, rfl⟩⟩

/-! ## The D10 hub over `Iw` -/

/-- The hub over `Iw`: two ideas `ideaA` and `ideaB`, with the two-fibre
    `ideaOfI`. -/
instance pars2HubI : Pars2CausalWorld Iw where
  -- GAP-67: the Part II closing block's five vocabulary fields — read
  -- `False` in this world (not inhabited here; width unchanged).
  confusa _ := False
  Falsa _ := False
  formaFalsitatis _ := False
  cognitioDurationis _ _ := False
  distinguitVerumAFalso _ := False
  toCausalWorld := causalWorldI
  Cogitatio _             := True
  Extensio _              := True
  Corpus x                := x = Iw.thing
  pertinetEssentiae _ _   := True
  Idea x                  := x = Iw.ideaA ∨ x = Iw.ideaB
  ideaOf                  := ideaOfI
  intrinsecasVeraeIdeae _ := True
  Vera _                  := False
  duratioIndefinita _     := False
  Perfectio _             := True
  ResSingularis x         := x ≠ Iw.god
  Homo _                  := False
  ModusCogitandi _        := True
  Affectus _              := False
  inEodemIndividuo _ _    := False
  afficitur c _           := c = Iw.thing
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
  -- Aversion relation (row ont-aversatur, Pars II–III layer): empty here —
  -- no Pars III vocabulary on this world (disclosed).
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

instance pars2AxiomsI : Pars2Axioms Iw where
  ax21_hominisEssentiaNonInvolvitExistentiam _ hx := hx.elim
  ax22_homoCogitat _ hx                           := hx.elim
  ax23_affectusIndigentIdea _ _ ha                := ha.elim
  ax24_corpusMultisModisAfficitur :=
    ⟨Iw.thing, Iw.god, Iw.ideaA, rfl, rfl, rfl, god_ne_ideaA⟩
  ax25_nullaResSingularisPraeterCorporaEtCogitandiModos _ _ hp := hp.elim

instance pars2ComprehensionI : Pars2Comprehension Iw where
  ax6_ideaAgreesWithIdeatum _ _ _ := Iff.rfl

/-- **A46 on `Iw`**: each `ideaOfI` fibre is a singleton, so co-ideata ideas
    coincide. Proved by exhaustive case analysis, no `False.elim`. -/
instance pars2IndividuationI : Pars2Individuation Iw where
  ax46_ideaIndividuatur := by
    intro i j x _hi _hj hoi hoj
    change ideaOfI i x at hoi
    change ideaOfI j x at hoj
    cases i <;> cases j <;> cases x <;> simp_all [ideaOfI]

/-! ## Kernel-checked facts -/

/-- The principle's antecedent pair is INHABITED: `ideaA` is an idea and is
    the idea of `god`. -/
theorem individuaturInhabited : ∃ i x : Iw, Idea i ∧ ideaOf i x :=
  ⟨Iw.ideaA, Iw.god, Or.inl rfl, trivial⟩

/-- **Not all ideas collapse**: there are two distinct ideas of two distinct
    ideata (`ideaA` of `god`, `ideaB` of `thing`), so the principle's
    uniqueness is not bought by making `Idea` a singleton or `ideaOf` empty. -/
theorem twoDistinctIdeata :
    ∃ i j x y : Iw, Idea i ∧ Idea j ∧ ideaOf i x ∧ ideaOf j y ∧
      i ≠ j ∧ x ≠ y :=
  ⟨Iw.ideaA, Iw.ideaB, Iw.god, Iw.thing, Or.inl rfl, Or.inr rfl,
    trivial, trivial, ideaA_ne_ideaB, god_ne_thing⟩

/-- `god` is God on `Iw`. -/
def isGodI : IsGod Iw.god :=
  ⟨⟨rfl, rfl⟩, rfl, ⟨Iw.god, ⟨rfl, rfl⟩, rfl⟩, fun _ _ => trivial⟩

/-- Every `IsGod` on `Iw` is `Iw.god`. -/
def isGodI_unique (g : Iw) (hg : IsGod g) : g = Iw.god := hg.1.1

/-- The named `god hexists` is `Iw.god` on this world. -/
def godAt (hexists : ∃ g : Iw, IsGod g) : Pars1.god hexists = Iw.god :=
  isGodI_unique _ (Pars1.god_isGod hexists)

/-- The principle in the exact shape used by `prop_24_divineIdeaUnique`. -/
def ax46_ideaIndividuaturHolds :
    ∀ i j x : Iw, Idea i → Idea j → ideaOf i x → ideaOf j x → i = j :=
  fun i j x => Pars2Individuation.ax46_ideaIndividuatur i j x

/-- **2p4 FIRES on `Iw`** with an ARBITRARY idea of God: the uniqueness
    conjunct is derived through A46 (the principle), and the conclusion
    `i = ideaA ∧ InGod hexists i ∧ InGod hexists ideaA` is inhabited. -/
theorem witness_24 (hexists : ∃ g : Iw, IsGod g)
    (i : Iw) (hi : Idea i) (hoi : ideaOf i (Pars1.god hexists)) :
    i = Iw.ideaA ∧ InGod hexists i ∧ InGod hexists Iw.ideaA := by
  have hg : Pars1.god hexists = Iw.god := godAt hexists
  have hA : ideaOf Iw.ideaA (Pars1.god hexists) := by
    rw [hg]
    exact trivial
  exact prop_24_divineIdeaUnique hexists i Iw.ideaA hi (Or.inl rfl) hoi hA

/-- The witness carries the FULL committed register — `Pars1Axioms`,
    `CausalAxioms`, `Pars2Axioms`, `Pars2Comprehension` and
    `Pars2Individuation` on the D10 hub over one shared `EthicaWorld`. -/
theorem witness_fullStack :
    Pars1Axioms Iw ∧ CausalAxioms Iw ∧ Pars2Axioms Iw ∧
      Pars2Comprehension Iw ∧ Pars2Individuation Iw :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance⟩

end Ethica.Pars2.Models.IndividuationWitness

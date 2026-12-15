/-
  Spinoza, *Ethica* Pars II — non-vacuity witness for the GAP-66 block
  (2p14–2p18 and 2p24–2p27): the six new `Pars2World` vocabulary fields
  (`aptaAdPluraPercipiendum`, `compositaExPluribusIdeis`,
  `involvitNaturam`, `involvitCognitionemAdequatam`,
  `utPraesensContemplatur`, `simulAffectumSemel`), the three HOISTED
  fields (`secluditExistentiam`, `recordatur`, `imaginatur`), and the
  nine theorems' priced hypotheses discharged non-vacuously.

  Every other `EthicaWorld` instance in the repository reads the six new
  fields `False`. GAP-46's second process rule (added after the
  `exprimit` review) demands that every newly added relation ship with an
  INHABITED witness and at least one theorem whose hypothesis it can
  satisfy non-vacuously (the `PostulateWitness` / `ReferturWitness`
  pattern applied here).

  The witness universe (`Gw`, thirteen elements):
  - `god` — the one substance;
  - `body` — the human body (`CorpusHumanum`), a singular thing;
  - `part1`, `part2` — its two distinct parts (`parsCorporis`);
  - `mind` — the human mind (`Mens`);
  - `ext` — an external body (`ExternumAd ext body`);
  - `aff1`, `aff2` — two distinct affections of `body` (`afficitur`);
  - `iBody`, `iPart1`, `iPart2`, `iAff1`, `iAff2` — the ideas of `body`,
    `part1`, `part2`, `aff1`, `aff2` (plus `god`, `mind`, `ext` as ideas).

  `ideaOf i x` is read as `i = idOf x` (functional), and `Idea x` as
  `x ≠ body`, so A46 (the one-idea-per-ideatum principle,
  `ax46_ideaIndividuatur`) holds by `h₁.trans h₂.symm` and A45 (the
  agreement biconditional) by `Iff.rfl` (`objContinetur` is the same
  equation). The six new vocabulary fields are INHABITED with narrow
  graphs listed at the instance; `percipitur` is inhabited at `ext`,
  `aff1`, `aff2` (the 2p14 perception); `involvitCognitionemAdequatam`
  is inhabited ONLY at `(mind, god)` — outside every negative claim's
  pair — so the three negative theorems (2p24, 2p25, 2p27) are not
  vacuous for want of an inhabited field (`witness_224`, `witness_225`,
  `witness_227` all fire with the field inhabited elsewhere).

  What is kernel-checked here (every proof closed):
  - `aptaInhabited`, `compositaInhabited`, `involvitNaturamInhabited`,
    `involvitCognitionemAdequatamInhabited`, `utPraesensInhabited`,
    `simulAffectumInhabited`, `secluditInhabited`, `imaginaturInhabited`,
    `recordaturInhabited` — the field graphs are non-empty;
  - `hideaformG`, `hmindpercipitHolds`, `haptaHolds`,
    `hconstituiturIdeaHolds`, `hpartesHolds`, `hcompositaHolds`,
    `hinvolvitModusHolds`, `hinvolvitIdeaHolds`, `hcontemplaturHolds`,
    `hrecordatioHolds`, `hinadequata224Holds`, `hinadequata225Holds`,
    `hnisiHolds`, `hinadequata227Holds` — the exact shapes of the nine
    theorems' priced hypotheses;
  - `witness_214`, `witness_215`, `witness_216`, `witness_217`,
    `witness_218`, `witness_224`, `witness_225`, `witness_226`,
    `witness_227` — the nine theorems fire and their conclusions are
    INHABITED;
  - `witness_fullStackG` — the full committed register holds on `Gw`
    (`Pars1Axioms` + `CausalAxioms` + `Pars2Axioms` +
    `Pars2Comprehension` + `Pars2Individuation` on the D10 hub).

  Disclosed limits: the witness is a narrow finite graph — it shows
  satisfiability, not the text's content; the fields are unconstrained
  vocabulary and every claim about their content is the bridges'.
  No diagonal/reflexive instance is needed: pairs are `(mind, god)`,
  `(mind, ext)`, `(mind, part1)`, `(aff1, body)`, `(aff1, ext)`,
  `(body, ext, part1)`.

  Theorems registered (kind `model`, Pars II): rows `cm2p14_witness214`
  … `cm2p27_witness227`, `cm2g66_fieldsInhabited`, `cm2g66_fullStack`.
-/
import Ethica.Pars2.Composition
import Ethica.Pars2.Propositions

namespace Ethica.Pars2.Models.GapFillWitness

open Ethica.Pars1 Ethica.Pars2
open EthicaWorld Pars2World Ethica.Pars1.CausalWorld

/-! ## The thirteen-element world -/

inductive Gw
  | god | body | part1 | part2 | mind | ext | aff1 | aff2
  | iBody | iPart1 | iPart2 | iAff1 | iAff2
  deriving DecidableEq

/-- The idea-map: functional `ideaOf`, every value an idea (`≠ body`). -/
def idOf : Gw → Gw
  | .god => .god
  | .body => .iBody
  | .part1 => .iPart1
  | .part2 => .iPart2
  | .mind => .mind
  | .ext => .iBody
  | .aff1 => .iAff1
  | .aff2 => .iAff2
  | .iBody => .iBody
  | .iPart1 => .iPart1
  | .iPart2 => .iPart2
  | .iAff1 => .iAff1
  | .iAff2 => .iAff2

/-! ## The base layer — only `god` is a substance -/

instance ethicaWorldG : EthicaWorld Gw where
  inItself x                    := x = Gw.god
  perSeConceived x              := x = Gw.god
  involvesExistence x           := x = Gw.god
  natureRequiresExistence x     := x = Gw.god
  inAnother x                   := x ≠ Gw.god
  conceivedThroughAnother x     := x ≠ Gw.god
  limitedBy _ _                 := False
  intellectPerceivesAsEssence _ a := a = Gw.god
  absolutelyInfinite x          := x = Gw.god
  expressesEternalEssence _     := True
  exprimit _ _                  := False
  freelyExistent x              := x = Gw.god
  constrained x                 := x ≠ Gw.god
  eternal x                     := x = Gw.god
  -- A45: the objective content is exactly the ideatum (`i = idOf x`), and
  -- `ideaOf` is the same equation, so the agreement biconditional is Iff.rfl.
  objContinetur i x             := i = idOf x
  refertur _ _                  := False

instance pars1AxiomsG : Pars1Axioms Gw where
  ax1_inItselfOrInAnother := fun x => Classical.em (x = Gw.god)
  ax1_exclusive := fun _ h => h.2 h.1
  ax2_perSeOrThroughAnother := fun x => Classical.em (x = Gw.god)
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
    have hs : s = Gw.god := h.1
    subst hs
    exact ⟨Gw.god, ⟨⟨rfl, rfl⟩, rfl⟩⟩
  ax_IsGod_has_attribute_of         := fun g _ _ hg _ h₃ => ⟨hg.1, h₃.2⟩
  ax_eternal_iff_involvesExistence  := fun _ => Iff.rfl

instance causalWorldG : CausalWorld Gw where
  toEthicaWorld                  := ethicaWorldG
  Cause _ _                      := True
  intelligibleThrough _ _        := True
  sequiturAbsolutaNatura _       := True
  caditIntellectumInfinitum _    := True
  sequiturModificato _           := True
  causeOfEssence _ _             := True
  finitaDeterminateExistens _    := False
  sequiturModificationeFinita _ _ := False

instance causalAxiomsG : CausalAxioms Gw where
  toPars1Axioms := pars1AxiomsG
  ax4_effectIntelligibleThroughCause _ _ _ := trivial
  ax_exNecessitateDivinae _ _              := trivial
  ax_inGod_under_infinite_intellect _ _ _  := trivial
  ax5_noCommonNoIntelligibility := by
    intro x y hx hy hno _
    have h₁ : x = Gw.god := hx.1
    have h₂ : y = Gw.god := hy.1
    subst h₁; subst h₂
    exact hno ⟨Gw.god, ⟨⟨rfl, rfl⟩, rfl⟩, ⟨⟨rfl, rfl⟩, rfl⟩⟩

/-! ## The D10 hub over `Gw` — the Pars II vocabulary read non-trivially -/

instance pars2HubG : Pars2CausalWorld Gw where
  -- GAP-67: the Part II closing block's five vocabulary fields — read
  -- `False` in this world (not inhabited here; width unchanged).
  confusa _ := False
  Falsa _ := False
  formaFalsitatis _ := False
  cognitioDurationis _ _ := False
  distinguitVerumAFalso _ := False
  toCausalWorld := causalWorldG
  Cogitatio _             := True
  Extensio _              := True
  Corpus x                := x = Gw.body ∨ x = Gw.ext
  pertinetEssentiae i m   := i = Gw.iBody ∧ m = Gw.mind
  Idea x                  := x ≠ Gw.body
  ideaOf i x              := i = idOf x
  intrinsecasVeraeIdeae _ := True
  Vera _                  := False
  duratioIndefinita _     := False
  Perfectio _             := True
  ResSingularis x         := x ≠ Gw.god
  Homo _                  := False
  ModusCogitandi _        := True
  Affectus _              := False
  inEodemIndividuo _ _    := False
  afficitur c f           := c = Gw.body ∧ (f = Gw.aff1 ∨ f = Gw.aff2)
  percipitur x            := x = Gw.ext ∨ x = Gw.aff1 ∨ x = Gw.aff2
  Mens x                  := x = Gw.mind
  CorpusHumanum x         := x = Gw.body
  parsCorporis p c        := c = Gw.body ∧ (p = Gw.part1 ∨ p = Gw.part2)
  Fluidum _               := False
  Molle _                 := False
  Durum _                 := False
  afficiturExterno _ _    := False
  indigetAdConservandum _ _ := False
  ExternumAd y c          := y = Gw.ext ∧ c = Gw.body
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
  aversatur _ _           := False
  -- GAP-66: the six new Pars II vocabulary fields, INHABITED with narrow
  -- graphs (disclosed: one class-wide check, not the text's content).
  aptaAdPluraPercipiendum x := x = Gw.mind
  compositaExPluribusIdeis x := x = Gw.iBody
  involvitNaturam x y :=
    (x = Gw.aff1 ∨ x = Gw.aff2 ∨ x = Gw.iAff1 ∨ x = Gw.iAff2) ∧
      (y = Gw.body ∨ y = Gw.ext)
  involvitCognitionemAdequatam a x := a = Gw.mind ∧ x = Gw.god
  utPraesensContemplatur m y := m = Gw.mind ∧ y = Gw.ext
  simulAffectumSemel c y₁ y₂ := c = Gw.body ∧
    ((y₁ = Gw.ext ∧ y₂ = Gw.part1) ∨ (y₁ = Gw.part1 ∧ y₂ = Gw.ext))
  -- HOISTED fields (D26; GAP-66) — inhabited here:
  secluditExistentiam x y := x = Gw.ext ∧ y = Gw.ext
  recordatur m y := m = Gw.mind ∧ (y = Gw.ext ∨ y = Gw.part1)
  imaginatur m y := m = Gw.mind ∧ (y = Gw.ext ∨ y = Gw.part1)

instance pars2AxiomsG : Pars2Axioms Gw where
  ax21_hominisEssentiaNonInvolvitExistentiam _ hx := hx.elim
  ax22_homoCogitat _ hx                           := hx.elim
  ax23_affectusIndigentIdea _ _ ha                := ha.elim
  ax24_corpusMultisModisAfficitur :=
    ⟨Gw.body, Gw.aff1, Gw.aff2, Or.inl rfl,
      ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr rfl⟩, by decide⟩
  ax25_nullaResSingularisPraeterCorporaEtCogitandiModos x _ hp := by
    rcases hp with rfl | rfl | rfl
    · exact Or.inl (Or.inr rfl)
    · exact Or.inr trivial
    · exact Or.inr trivial

instance pars2ComprehensionG : Pars2Comprehension Gw where
  ax6_ideaAgreesWithIdeatum _ _ _ := Iff.rfl

instance pars2IndividuationG : Pars2Individuation Gw where
  ax46_ideaIndividuatur i j x _ _ h₁ h₂ := h₁.trans h₂.symm

/-! ## The kernel-checked facts -/

theorem isGodG : IsGod Gw.god :=
  ⟨⟨rfl, rfl⟩, rfl, ⟨Gw.god, ⟨⟨rfl, rfl⟩, rfl⟩⟩, fun _ _ => trivial⟩

theorem hexistsG : ∃ g : Gw, IsGod g := ⟨Gw.god, isGodG⟩

theorem idea_idOf_neq (y : Gw) : idOf y ≠ Gw.body := by
  cases y <;> decide

theorem idea_idOf (x : Gw) : Idea (idOf x) :=
  idea_idOf_neq x

theorem idea_iBody : Idea Gw.iBody := by
  show Gw.iBody ≠ Gw.body
  decide

theorem idea_iAff1 : Idea Gw.iAff1 := by
  show Gw.iAff1 ≠ Gw.body
  decide

theorem resSingularis_ext : ResSingularis Gw.ext := by
  show Gw.ext ≠ Gw.god
  decide

theorem hideaformG :
    ∀ x : Gw, caditIntellectumInfinitum x → ∃ i : Gw, Idea i ∧ ideaOf i x :=
  fun x _ => ⟨idOf x, idea_idOf x, rfl⟩

theorem hconstG :
    ∃ i : Gw, Idea i ∧ ideaOf i Gw.body ∧ pertinetEssentiae i Gw.mind :=
  ⟨Gw.iBody, idea_iBody, rfl, ⟨rfl, rfl⟩⟩

/-! ### Non-vacuity of the fields (rows `cm2g66_fieldsInhabited`) -/

theorem aptaInhabited : ∃ m : Gw, aptaAdPluraPercipiendum m :=
  ⟨Gw.mind, rfl⟩

theorem compositaInhabited : ∃ i : Gw, compositaExPluribusIdeis i :=
  ⟨Gw.iBody, rfl⟩

theorem involvitNaturamInhabited :
    ∃ x y : Gw, involvitNaturam x y :=
  ⟨Gw.aff1, Gw.body, ⟨Or.inl rfl, Or.inl rfl⟩⟩

theorem involvitCognitionemAdequatamInhabited :
    ∃ a x : Gw, involvitCognitionemAdequatam a x :=
  ⟨Gw.mind, Gw.god, rfl, rfl⟩

theorem utPraesensInhabited :
    ∃ m y : Gw, utPraesensContemplatur m y :=
  ⟨Gw.mind, Gw.ext, rfl, rfl⟩

theorem simulAffectumInhabited :
    ∃ c y₁ y₂ : Gw, simulAffectumSemel c y₁ y₂ :=
  ⟨Gw.body, Gw.ext, Gw.part1, rfl, Or.inl ⟨rfl, rfl⟩⟩

theorem secluditInhabited : ∃ x y : Gw, secluditExistentiam x y :=
  ⟨Gw.ext, Gw.ext, rfl, rfl⟩

theorem imaginaturInhabited : ∃ m y : Gw, imaginatur m y :=
  ⟨Gw.mind, Gw.ext, rfl, Or.inl rfl⟩

theorem recordaturInhabited : ∃ m y : Gw, recordatur m y :=
  ⟨Gw.mind, Gw.ext, rfl, Or.inl rfl⟩

/-! ### The priced hypotheses, at their exact shapes -/

theorem hmindpercipitHolds :
    ∀ c f m : Gw, Mens m → afficitur c f →
      (∃ i : Gw, Idea i ∧ ideaOf i c ∧ pertinetEssentiae i m) →
      percipitur f := by
  intro c f m _ hc _
  rcases hc with ⟨rfl, hf | hf⟩
  · rw [hf]; exact Or.inr (Or.inl rfl)
  · rw [hf]; exact Or.inr (Or.inr rfl)

theorem haptaHolds :
    ∀ m c : Gw, Mens m → CorpusHumanum c →
      (∃ f₁ f₂ : Gw, afficitur c f₁ ∧ afficitur c f₂ ∧ f₁ ≠ f₂) →
      aptaAdPluraPercipiendum m := by
  intro m c hm _ _
  exact hm

theorem hconstituiturIdeaHolds :
    ∀ m : Gw, Mens m →
      ∃ i x : Gw, Idea i ∧ ideaOf i x ∧ CorpusHumanum x ∧
        pertinetEssentiae i m := by
  intro m hm
  rcases hm with rfl
  exact ⟨Gw.iBody, Gw.body, idea_iBody, rfl, rfl, ⟨rfl, rfl⟩⟩

theorem hpartesHolds :
    ∀ x : Gw, CorpusHumanum x →
      ∃ p₁ p₂ : Gw, parsCorporis p₁ x ∧ parsCorporis p₂ x ∧ p₁ ≠ p₂ := by
  intro x hx
  rcases hx with rfl
  exact ⟨Gw.part1, Gw.part2, ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr rfl⟩, by decide⟩

theorem hcompositaHolds :
    ∀ i x p₁ p₂ j₁ j₂ : Gw, Idea i → ideaOf i x →
      parsCorporis p₁ x → parsCorporis p₂ x → p₁ ≠ p₂ →
      Idea j₁ → ideaOf j₁ p₁ → Idea j₂ → ideaOf j₂ p₂ →
      compositaExPluribusIdeis i := by
  intro i x p₁ p₂ j₁ j₂ hi hof hp₁ _ _ _ _ _ _
  rcases hp₁ with ⟨rfl, _⟩
  exact hof

theorem hinvolvitModusHolds :
    ∀ c f y : Gw, CorpusHumanum c → afficitur c f →
      ExternumAd y c → involvitNaturam f c ∧ involvitNaturam f y := by
  intro c f y hc hf hy
  rcases hc with rfl
  rcases hf with ⟨_, hf | hf⟩
  · rcases hy with ⟨rfl, _⟩
    rw [hf]
    exact ⟨⟨Or.inl rfl, Or.inl rfl⟩, ⟨Or.inl rfl, Or.inr rfl⟩⟩
  · rcases hy with ⟨rfl, _⟩
    rw [hf]
    exact ⟨⟨Or.inr (Or.inl rfl), Or.inl rfl⟩,
      ⟨Or.inr (Or.inl rfl), Or.inr rfl⟩⟩

theorem hinvolvitIdeaHolds :
    ∀ i f : Gw, Idea i → ideaOf i f →
      ∀ x : Gw, involvitNaturam f x → involvitNaturam i x := by
  intro i f _ hof x hx
  rcases hx with ⟨hfin, hxy⟩
  rw [hof]
  refine ⟨?_, hxy⟩
  rcases hfin with rfl | rfl | rfl | rfl
  · exact Or.inr (Or.inr (Or.inl rfl))
  · exact Or.inr (Or.inr (Or.inr rfl))
  · exact Or.inr (Or.inr (Or.inl rfl))
  · exact Or.inr (Or.inr (Or.inr rfl))

theorem hcontemplaturHolds :
    ∀ c f y m i : Gw, Mens m → ExternumAd y c →
      Idea i → ideaOf i f → involvitNaturam i y →
      (∃ j : Gw, Idea j ∧ ideaOf j c ∧ pertinetEssentiae j m) →
      ¬ (∃ g : Gw, afficitur c g ∧ secluditExistentiam g y) →
      utPraesensContemplatur m y := by
  intro c f y m i hm hy _ _ _ _ _
  rcases hm with rfl
  rcases hy with ⟨rfl, _⟩
  exact ⟨rfl, rfl⟩

theorem hrecordatioHolds :
    ∀ c m y₁ y₂ : Gw, Mens m → CorpusHumanum c →
      simulAffectumSemel c y₁ y₂ → y₁ ≠ y₂ →
      (imaginatur m y₁ → recordatur m y₂) ∧
      (imaginatur m y₂ → recordatur m y₁) := by
  intro c m y₁ y₂ hm hc hsim _hne
  rcases hm with rfl
  rcases hc with rfl
  rcases hsim with ⟨_, hpair⟩
  rcases hpair with ⟨hy₁, hy₂⟩ | ⟨hy₁, hy₂⟩
  · rw [hy₁, hy₂]
    exact ⟨fun _ => ⟨rfl, Or.inr rfl⟩, fun _ => ⟨rfl, Or.inl rfl⟩⟩
  · rw [hy₁, hy₂]
    exact ⟨fun _ => ⟨rfl, Or.inl rfl⟩, fun _ => ⟨rfl, Or.inr rfl⟩⟩

theorem hinadequata224Holds :
    ∀ m c p : Gw, Mens m → CorpusHumanum c →
      parsCorporis p c → ¬ involvitCognitionemAdequatam m p := by
  intro m c p hm hc hp
  rcases hm with rfl
  rcases hc with rfl
  rcases hp with ⟨_, hp | hp⟩
  · rw [hp]; intro h; rcases h with ⟨_, h₂⟩; cases h₂
  · rw [hp]; intro h; rcases h with ⟨_, h₂⟩; cases h₂

theorem hinadequata225Holds :
    ∀ i f c y : Gw, Idea i → ideaOf i f →
      afficitur c f → ExternumAd y c →
      ¬ involvitCognitionemAdequatam i y := by
  intro i f c y _ _ _ hy
  rcases hy with ⟨rfl, _⟩
  intro h
  rcases h with ⟨_, h₂⟩
  cases h₂

theorem hnisiHolds :
    ∀ c m y : Gw, Mens m → CorpusHumanum c → ExternumAd y c →
      ResSingularis y →
      (percipitur y ↔ ∃ f : Gw, afficitur c f ∧ percipitur f) := by
  intro c m y hm hc hy _
  rcases hm with rfl
  rcases hc with rfl
  rcases hy with ⟨rfl, _⟩
  exact ⟨fun _ => ⟨Gw.aff1, ⟨rfl, Or.inl rfl⟩, Or.inr (Or.inl rfl)⟩,
    fun _ => Or.inl rfl⟩

theorem hinadequata227Holds :
    ∀ i c : Gw, Idea i → CorpusHumanum c →
      ¬ involvitCognitionemAdequatam i c := by
  intro i c _ hc
  rcases hc with rfl
  intro h
  rcases h with ⟨_, h₂⟩
  cases h₂

/-! ### The nine theorems fire on `Gw` (non-vacuously) -/

theorem witness_214 :
    aptaAdPluraPercipiendum Gw.mind ∧
      (percipitur Gw.aff1 ∧ InGod hexistsG Gw.aff1 ∧
        (∃ k : Gw, Idea k ∧ ideaOf k Gw.aff1 ∧ InGod hexistsG k)) ∧
      (percipitur Gw.aff2 ∧ InGod hexistsG Gw.aff2 ∧
        (∃ k : Gw, Idea k ∧ ideaOf k Gw.aff2 ∧ InGod hexistsG k)) :=
  prop_214_mensAptaAdPluraPercipiendum hexistsG hideaformG hmindpercipitHolds
    haptaHolds Gw.body Gw.aff1 Gw.aff2 Gw.mind (Or.inl rfl) rfl rfl hconstG
    ⟨rfl, Or.inl rfl⟩ ⟨rfl, Or.inr rfl⟩ (by decide)

theorem witness_215 :
    ∃ i x p₁ p₂ j₁ j₂ : Gw,
      Idea i ∧ ideaOf i x ∧ CorpusHumanum x ∧ pertinetEssentiae i Gw.mind ∧
      parsCorporis p₁ x ∧ parsCorporis p₂ x ∧ p₁ ≠ p₂ ∧
      Idea j₁ ∧ Idea j₂ ∧ ideaOf j₁ p₁ ∧ ideaOf j₂ p₂ ∧
      compositaExPluribusIdeis i ∧ InGod hexistsG i :=
  prop_215_ideaMentisComposita hexistsG hideaformG hconstituiturIdeaHolds
    hpartesHolds hcompositaHolds Gw.mind rfl

theorem witness_216 :
    ∃ i : Gw, Idea i ∧ ideaOf i Gw.aff1 ∧ involvitNaturam i Gw.body ∧
      involvitNaturam i Gw.ext ∧ InGod hexistsG Gw.aff1 ∧
      InGod hexistsG i :=
  prop_216_ideaInvolvitNaturamUtriusque hexistsG hideaformG
    hinvolvitModusHolds hinvolvitIdeaHolds Gw.body Gw.aff1 Gw.ext rfl
    ⟨rfl, Or.inl rfl⟩ ⟨rfl, rfl⟩

theorem witness_217 :
    utPraesensContemplatur Gw.mind Gw.ext ∧
      InGod hexistsG Gw.ext ∧ InGod hexistsG Gw.aff1 := by
  refine prop_217_contemplaturUtPraesens hexistsG hideaformG
    hinvolvitModusHolds hinvolvitIdeaHolds hcontemplaturHolds Gw.body Gw.aff1
    Gw.ext Gw.mind rfl rfl ⟨rfl, rfl⟩ ⟨rfl, Or.inl rfl⟩ hconstG ?_
  rintro ⟨g, hg, hsg⟩
  rcases hsg with ⟨rfl, _⟩
  rcases hg with ⟨_, hga | hga⟩ <;> cases hga

theorem witness_218 :
    (imaginatur Gw.mind Gw.ext → recordatur Gw.mind Gw.part1) ∧
      (imaginatur Gw.mind Gw.part1 → recordatur Gw.mind Gw.ext) ∧
      InGod hexistsG Gw.ext ∧ InGod hexistsG Gw.part1 :=
  prop_218_imaginaturDuoRecordatur hexistsG hrecordatioHolds Gw.body
    Gw.mind Gw.ext Gw.part1 rfl rfl ⟨rfl, Or.inl ⟨rfl, rfl⟩⟩ (by decide)

theorem witness_224 :
    ¬ involvitCognitionemAdequatam Gw.mind Gw.part1 :=
  prop_224_mensNonInvolvitCognitionemAdequatamPartium Gw.mind Gw.body
    Gw.part1 rfl rfl ⟨rfl, Or.inl rfl⟩ hinadequata224Holds

theorem witness_225 :
    involvitNaturam Gw.iAff1 Gw.ext ∧
      ¬ involvitCognitionemAdequatam Gw.iAff1 Gw.ext :=
  prop_225_ideaNonInvolvitAdequatamExterni
    hexistsG hideaformG hinvolvitModusHolds hinvolvitIdeaHolds
    hinadequata225Holds Gw.iAff1 Gw.aff1 Gw.body Gw.ext idea_iAff1 rfl rfl
    ⟨rfl, Or.inl rfl⟩ ⟨rfl, rfl⟩

theorem witness_226 :
    (percipitur Gw.ext ↔
        ∃ f : Gw, afficitur Gw.body f ∧ percipitur f) ∧
      InGod hexistsG Gw.ext :=
  prop_226_nullumCorpusNisiPerAffectiones hexistsG hnisiHolds
    Gw.body Gw.mind Gw.ext rfl rfl ⟨rfl, rfl⟩ resSingularis_ext

theorem witness_227 :
    involvitNaturam Gw.iAff1 Gw.body ∧
      ¬ involvitCognitionemAdequatam Gw.iAff1 Gw.body :=
  prop_227_ideaNonInvolvitAdequatamCorporis
    hexistsG hideaformG hinvolvitModusHolds hinvolvitIdeaHolds
    hinadequata227Holds Gw.iAff1 Gw.aff1 Gw.body Gw.ext idea_iAff1 rfl rfl
    ⟨rfl, Or.inl rfl⟩ ⟨rfl, rfl⟩

theorem witness_fullStackG :
    Pars1Axioms Gw ∧ CausalAxioms Gw ∧ Pars2Axioms Gw ∧
      Pars2Comprehension Gw ∧ Pars2Individuation Gw :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance⟩

end Ethica.Pars2.Models.GapFillWitness

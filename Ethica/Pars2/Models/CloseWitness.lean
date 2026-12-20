/-
  Spinoza, *Ethica* Pars II — non-vacuity witness for the GAP-67 block
  (2p28–2p31, 2p33–2p37, 2p42 — the Part II closing batch): the five new
  `Pars2World` vocabulary fields (`confusa`, `Falsa`, `formaFalsitatis`,
  `cognitioDurationis`, `distinguitVerumAFalso`) and the ten theorems'
  priced hypotheses discharged non-vacuously.

  Every other `Pars2World`-instantiating world in the repository (thirteen
  incl. this one) reads the five fields `False`. GAP-46's second process
  rule (added after the `exprimit` review) demands that every newly added
  field ship with an INHABITED witness and at least one theorem whose
  hypothesis it can satisfy non-vacuously (the `GapFillWitness` pattern
  applied here).

  The witness universe (`Cw`, thirteen elements) is the `GapFillWitness`
  `Gw` shape with the fields adjusted for this batch:
  - `god` — the one substance;
  - `body` — the human body (`CorpusHumanum`), a singular thing, NOT an
    idea (`Idea x := x ≠ body`);
  - `part1`, `part2` — its two distinct parts (`parsCorporis`);
  - `mind` — the human mind (`Mens`), itself an idea (`mind ≠ body`);
  - `ext` — an external body (`ExternumAd ext body`), the common property
    (`communeOmnibusPartiToti` at `ext` ONLY);
  - `aff1`, `aff2` — two distinct affections of `body`;
  - `iBody`, `iPart1`, `iPart2`, `iAff1`, `iAff2` — the ideas of `body`,
    `part1`, `part2`, `aff1`, `aff2` (plus `god`, `mind`, `ext` as ideas).

  `ideaOf i x` is read as `i = idOfC x` (functional) and `Idea x` as
  `x ≠ body`, so A46 holds by `h₁.trans h₂.symm` and A45 by `Iff.rfl`.
  `intrinsecasVeraeIdeae x := x = iBody`, so **`iBody` is the ONE adequate
  idea** (`IdeaAdequata x ↔ x = iBody` for an idea `x`) and every other
  idea is inadequate — the two-sort world 2p35's `Falsa` equivalence and
  2p42's kind bridges need. `Vera x := x ≠ body` (every idea true, the
  `hveritas` bridge of 2p32/2p33/2p34/2p36 has to hold on every idea),
  `Falsa x := x ≠ body ∧ x ≠ iBody` (every idea except `iBody`),
  `confusa x := x ≠ body ∧ x ≠ iBody`.

  **Exact field delta.** Five new field graphs on `Cw`, one per new field,
  all INHABITED: `confusa` at `iAff1` (and every idea but `iBody`);
  `Falsa` at `iAff1`; `formaFalsitatis` at `body` ONLY — and `body` is NOT
  an `Idea`, so the refutation is NOT an empty-graph triviality (2p33's
  conclusion `¬ ∃ e, Idea e ∧ ModusCogitandi e ∧ formaFalsitatis e` is
  true because the one `formaFalsitatis` sits outside the idea sort, the
  L2 non-vacuity-outside-the-premise's-sort disclosure); `cognitioDurationis`
  at `(iAff1, body)` and `(iAff1, ext)` — the two pairs 2p30 and 2p31
  quantify over; `distinguitVerumAFalso` at `iBody` ONLY. `refertur` is
  INHABITED at `(iAff1, mind)` (2p28's *ad humanam mentem*) and
  `(iBody, god)` (2p34's God-referred adequate idea) and nowhere else.
  `communeOmnibusPartiToti` at `ext` only; `pertinetEssentiae` at
  `(iBody, mind)` only — OUTSIDE the `ext`-pair, so 2p37's negation is not
  an empty-graph triviality. In the thirteen other existing
  `Pars2World`-instantiating worlds the five new fields read `False`
  (added explicitly to each instance, 0 widened, 0 narrowed); no existing
  graph is touched anywhere.

  Disclosed limit (L9 / the register's open gap): `Vera` and `Falsa` are
  independent unconstrained fields, and on `Cw` an inadequate idea is
  BOTH `Vera` and `Falsa` — the register states no complementarity
  between them (the tie is what 2p34/2p35's bridges price). The witness
  shows each bridge satisfiable, not that the text's content obtains.

  What is kernel-checked here (every proof closed):
  - `confusaInhabited`, `falsaInhabited`, `formaFalsitatisInhabited`,
    `cognitioDurationisInhabited`, `distinguitInhabited`,
    `referturInhabited`, `formaFalsitatis_nonIdea` — the field graphs are
    non-empty, and `formaFalsitatis` sits outside the idea sort;
  - `hconfusaC`, `hadaequatIdeaC`, `hinadequata227C`, `hinadequate225C`,
    `hduratioC`, `hcommunisC`, `hveritasC`, `hcontraC`, `hreferturC`,
    `hadeqReferturC`, `hprivatioC`, `hbridgeC`, `hD2C`, `hkindsPrimiC`,
    `hkindsSecTertC`, `hdocentC`, `hprimiC` — the exact shapes of the ten
    theorems' priced hypotheses (`hreferturC` is retained as the
    GAP-67 bridge-shape fact; both `prop_232` and `prop_234` no longer
    take it as a hypothesis — discharged in the §5 sweep via
    `prop_15_omneInDeo` under `[Pars1Axioms Thing]`, disclosed at the
    theorems);
  - `witness_228`, `witness_229`, `witness_230`, `witness_231`,
    `witness_233`, `witness_234`, `witness_235`, `witness_236`,
    `witness_237`, `witness_242` — the ten theorems fire and their
    conclusions are INHABITED;
  - `witness_fullStackC` — the full committed register holds on `Cw`
    (`Pars1Axioms` + `CausalAxioms` + `Pars2Axioms` + `Pars2Comprehension`
    + `Pars2Individuation` on the D10 hub).

  Theorems registered (kind `model`, Pars II): rows `cm2p28_witness228` …
  `cm2p42_witness242`, `cm2g67_fieldsInhabited`, `cm2g67_fullStack`, and
  one row per bridge shape (`cm2g67_*`).
-/
import Ethica.Pars2.Composition
import Ethica.Pars2.Propositions

namespace Ethica.Pars2.Models.CloseWitness

open Ethica.Pars1 Ethica.Pars2
open EthicaWorld Pars2World Ethica.Pars1.CausalWorld

/-! ## The thirteen-element world -/

inductive Cw
  | god | body | part1 | part2 | mind | ext | aff1 | aff2
  | iBody | iPart1 | iPart2 | iAff1 | iAff2
  deriving DecidableEq

/-- The idea-map: functional `ideaOf`, every value an idea (`≠ body`). -/
def idOfC : Cw → Cw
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

instance ethicaWorldC : EthicaWorld Cw where
  inItself x                    := x = Cw.god
  perSeConceived x              := x = Cw.god
  involvesExistence x           := x = Cw.god
  natureRequiresExistence x     := x = Cw.god
  inAnother x                   := x ≠ Cw.god
  conceivedThroughAnother x     := x ≠ Cw.god
  limitedBy _ _                 := False
  intellectPerceivesAsEssence _ a := a = Cw.god
  absolutelyInfinite x          := x = Cw.god
  expressesEternalEssence _     := True
  exprimit _ _                  := False
  freelyExistent x              := x = Cw.god
  constrained x                 := x ≠ Cw.god
  eternal x                     := x = Cw.god
  -- A45: the objective content is exactly the ideatum (`i = idOfC x`), and
  -- `ideaOf` is the same equation, so the agreement biconditional is Iff.rfl.
  objContinetur i x             := i = idOfC x
  -- GAP-67: `refertur` INHABITED at two pairs — (iAff1, mind) for 2p28's
  -- *quatenus ad humanam mentem tantum referuntur* and (iBody, god) for
  -- 2p34's God-referred adequate idea; every other pair reads `False`.
  refertur x y                  := (x = Cw.iAff1 ∧ y = Cw.mind) ∨
    (x = Cw.iBody ∧ y = Cw.god)

instance pars1AxiomsC : Pars1Axioms Cw where
  ax1_inItselfOrInAnother := fun x => Classical.em (x = Cw.god)
  ax1_exclusive := fun _ h => h.2 h.1
  ax2_perSeOrThroughAnother := fun x => Classical.em (x = Cw.god)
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
    have hs : s = Cw.god := h.1
    subst hs
    exact ⟨Cw.god, ⟨⟨rfl, rfl⟩, rfl⟩⟩
  ax_IsGod_has_attribute_of         := fun g _ _ hg _ h₃ => ⟨hg.1, h₃.2⟩
  ax_eternal_iff_involvesExistence  := fun _ => Iff.rfl

instance causalWorldC : CausalWorld Cw where
  toEthicaWorld                  := ethicaWorldC
  Cause _ _                      := True
  intelligibleThrough _ _        := True
  sequiturAbsolutaNatura _       := True
  caditIntellectumInfinitum _    := True
  sequiturModificato _           := True
  causeOfEssence _ _             := True
  finitaDeterminateExistens _    := False
  sequiturModificationeFinita _ _ := False

instance causalAxiomsC : CausalAxioms Cw where
  toPars1Axioms := pars1AxiomsC
  ax4_effectIntelligibleThroughCause _ _ _ := trivial
  ax_exNecessitateDivinae _ _              := trivial
  ax_inGod_under_infinite_intellect _ _ _  := trivial
  ax5_noCommonNoIntelligibility := by
    intro x y hx hy hno _
    have h₁ : x = Cw.god := hx.1
    have h₂ : y = Cw.god := hy.1
    subst h₁; subst h₂
    exact hno ⟨Cw.god, ⟨⟨rfl, rfl⟩, rfl⟩, ⟨⟨rfl, rfl⟩, rfl⟩⟩

/-! ## The D10 hub over `Cw` — the Pars II vocabulary read non-trivially -/

instance pars2HubC : Pars2CausalWorld Cw where
  -- GAP-67: the five new Pars II vocabulary fields, INHABITED with narrow
  -- graphs (disclosed: one class-wide check, not the text's content).
  -- `confusa`/`Falsa` = every idea except the one adequate idea `iBody`;
  -- `formaFalsitatis` ONLY at `body` (NOT an idea — `Idea x := x ≠ body`),
  -- so 2p33's refutation is not an empty-graph triviality; `cognitioDurationis`
  -- at `(iAff1, body)` and `(iAff1, ext)`; `distinguitVerumAFalso` at `iBody`.
  confusa x := x ≠ Cw.body ∧ x ≠ Cw.iBody
  Falsa x := x ≠ Cw.body ∧ x ≠ Cw.iBody
  formaFalsitatis x := x = Cw.body
  cognitioDurationis i x := i = Cw.iAff1 ∧ (x = Cw.body ∨ x = Cw.ext)
  distinguitVerumAFalso x := x = Cw.iBody
  toCausalWorld := causalWorldC
  Cogitatio _             := True
  Extensio _              := True
  Corpus x                := x = Cw.body ∨ x = Cw.ext
  pertinetEssentiae i m   := i = Cw.iBody ∧ m = Cw.mind
  Idea x                  := x ≠ Cw.body
  ideaOf i x              := i = idOfC x
  intrinsecasVeraeIdeae x := x = Cw.iBody
  Vera x                  := x ≠ Cw.body
  duratioIndefinita _     := False
  Perfectio _             := True
  ResSingularis x         := x ≠ Cw.god
  Homo _                  := False
  ModusCogitandi _        := True
  Affectus _              := False
  inEodemIndividuo _ _    := False
  afficitur c f           := c = Cw.body ∧ (f = Cw.aff1 ∨ f = Cw.aff2)
  percipitur x            := x = Cw.ext ∨ x = Cw.aff1 ∨ x = Cw.aff2
  Mens x                  := x = Cw.mind
  CorpusHumanum x         := x = Cw.body
  parsCorporis p c        := c = Cw.body ∧ (p = Cw.part1 ∨ p = Cw.part2)
  Fluidum _               := False
  Molle _                 := False
  Durum _                 := False
  afficiturExterno _ _    := False
  indigetAdConservandum _ _ := False
  ExternumAd y c          := y = Cw.ext ∧ c = Cw.body
  impingit _ _            := False
  movetPotest _ _         := False
  disponitPotest _ _      := False
  communeOmnibusPartiToti x := x = Cw.ext
  communeHumanoExterno _  := False
  sequiturExIdea _ _      := False
  cognitioPrimiGeneris _  := False
  cognitioSecundiGeneris x := x = Cw.iBody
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
  aptaAdPluraPercipiendum x := x = Cw.mind
  compositaExPluribusIdeis x := x = Cw.iBody
  involvitNaturam x y :=
    (x = Cw.aff1 ∨ x = Cw.aff2 ∨ x = Cw.iAff1 ∨ x = Cw.iAff2) ∧
      (y = Cw.body ∨ y = Cw.ext)
  involvitCognitionemAdequatam a x := a = Cw.mind ∧ x = Cw.god
  utPraesensContemplatur m y := m = Cw.mind ∧ y = Cw.ext
  simulAffectumSemel c y₁ y₂ := c = Cw.body ∧
    ((y₁ = Cw.ext ∧ y₂ = Cw.part1) ∨ (y₁ = Cw.part1 ∧ y₂ = Cw.ext))
  -- HOISTED fields (D26; GAP-66) — inhabited here:
  secluditExistentiam x y := x = Cw.ext ∧ y = Cw.ext
  recordatur m y := m = Cw.mind ∧ (y = Cw.ext ∨ y = Cw.part1)
  imaginatur m y := m = Cw.mind ∧ (y = Cw.ext ∨ y = Cw.part1)

instance pars2AxiomsC : Pars2Axioms Cw where
  ax21_hominisEssentiaNonInvolvitExistentiam _ hx := hx.elim
  ax22_homoCogitat _ hx                           := hx.elim
  ax23_affectusIndigentIdea _ _ ha                := ha.elim
  ax24_corpusMultisModisAfficitur :=
    ⟨Cw.body, Cw.aff1, Cw.aff2, Or.inl rfl,
      ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr rfl⟩, by decide⟩
  ax25_nullaResSingularisPraeterCorporaEtCogitandiModos x _ hp := by
    rcases hp with rfl | rfl | rfl
    · exact Or.inl (Or.inr rfl)
    · exact Or.inr trivial
    · exact Or.inr trivial

instance pars2ComprehensionC : Pars2Comprehension Cw where
  ax6_ideaAgreesWithIdeatum _ _ _ := Iff.rfl

instance pars2IndividuationC : Pars2Individuation Cw where
  ax46_ideaIndividuatur i j x _ _ h₁ h₂ := h₁.trans h₂.symm

/-! ## The kernel-checked facts -/

theorem isGodC : IsGod Cw.god :=
  ⟨⟨rfl, rfl⟩, rfl, ⟨Cw.god, ⟨⟨rfl, rfl⟩, rfl⟩⟩, fun _ _ => trivial⟩

theorem hexistsC : ∃ g : Cw, IsGod g := ⟨Cw.god, isGodC⟩

theorem idea_idOfC_neq (y : Cw) : idOfC y ≠ Cw.body := by
  cases y <;> decide

theorem idea_idOfC (x : Cw) : Idea (idOfC x) :=
  idea_idOfC_neq x

theorem idea_iBody : Idea Cw.iBody := by
  show Cw.iBody ≠ Cw.body
  decide

theorem idea_iAff1 : Idea Cw.iAff1 := by
  show Cw.iAff1 ≠ Cw.body
  decide

theorem resSingularis_ext : ResSingularis Cw.ext := by
  show Cw.ext ≠ Cw.god
  decide

theorem hideaformC :
    ∀ x : Cw, caditIntellectumInfinitum x → ∃ i : Cw, Idea i ∧ ideaOf i x :=
  fun x _ => ⟨idOfC x, idea_idOfC x, rfl⟩

theorem hconstC :
    ∃ i : Cw, Idea i ∧ ideaOf i Cw.body ∧ pertinetEssentiae i Cw.mind :=
  ⟨Cw.iBody, idea_iBody, rfl, ⟨rfl, rfl⟩⟩

/-! ### Non-vacuity of the five new fields (rows `cm2g67_fieldsInhabited`) -/

theorem confusaInhabited : ∃ x : Cw, confusa x :=
  ⟨Cw.iAff1, by decide, by decide⟩

theorem falsaInhabited : ∃ x : Cw, Falsa x :=
  ⟨Cw.iAff1, by decide, by decide⟩

theorem formaFalsitatisInhabited : ∃ x : Cw, formaFalsitatis x :=
  ⟨Cw.body, rfl⟩

theorem cognitioDurationisInhabited :
    ∃ i x : Cw, cognitioDurationis i x :=
  ⟨Cw.iAff1, Cw.body, rfl, Or.inl rfl⟩

theorem distinguitInhabited : ∃ x : Cw, distinguitVerumAFalso x :=
  ⟨Cw.iBody, rfl⟩

theorem referturInhabited : ∃ x y : Cw, refertur x y :=
  ⟨Cw.iAff1, Cw.mind, Or.inl ⟨rfl, rfl⟩⟩

/-- L2 non-vacuity outside the premise's sort: `formaFalsitatis` is
    inhabited at `body`, which is NOT an `Idea` — so 2p33's refutation is
    not an empty-graph triviality. -/
theorem formaFalsitatis_nonIdea :
    formaFalsitatis Cw.body ∧ ¬ Idea Cw.body :=
  ⟨rfl, fun h => h rfl⟩

theorem adequata_iBody : IdeaAdequata Cw.iBody :=
  ⟨idea_iBody, rfl⟩

theorem not_adequata_iAff1 : ¬ IdeaAdequata Cw.iAff1 := by
  intro h
  exact absurd h.2 (by decide : Cw.iAff1 ≠ Cw.iBody)

/-! ### The priced hypotheses, at their exact shapes -/

theorem hinvolvitModusC :
    ∀ c f y : Cw, CorpusHumanum c → afficitur c f → ExternumAd y c →
      involvitNaturam f c ∧ involvitNaturam f y := by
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

theorem hinvolvitIdeaC :
    ∀ i f : Cw, Idea i → ideaOf i f →
      ∀ x : Cw, involvitNaturam f x → involvitNaturam i x := by
  intro i f _ hof x hx
  rcases hx with ⟨hfin, hxy⟩
  rw [hof]
  refine ⟨?_, hxy⟩
  rcases hfin with rfl | rfl | rfl | rfl
  · exact Or.inr (Or.inr (Or.inl rfl))
  · exact Or.inr (Or.inr (Or.inr rfl))
  · exact Or.inr (Or.inr (Or.inl rfl))
  · exact Or.inr (Or.inr (Or.inr rfl))

theorem hinadequate225C :
    ∀ i f c y : Cw, Idea i → ideaOf i f → afficitur c f → ExternumAd y c →
      ¬ involvitCognitionemAdequatam i y := by
  intro i f c y _ _ _ hy
  rcases hy with ⟨rfl, _⟩
  intro h
  rcases h with ⟨_, h₂⟩
  cases h₂

theorem hinadequata227C :
    ∀ i c : Cw, Idea i → CorpusHumanum c →
      ¬ involvitCognitionemAdequatam i c := by
  intro i c _ hc
  rcases hc with rfl
  intro h
  rcases h with ⟨_, h₂⟩
  cases h₂

theorem hconfusaC :
    ∀ i y m : Cw, Idea i → Mens m → refertur i m →
      ¬ involvitCognitionemAdequatam i y → ¬ IdeaAdequata i ∧ confusa i := by
  intro i y m _ hm href _
  rcases hm with rfl
  rcases href with ⟨rfl, _⟩ | ⟨_, hm'⟩
  · exact ⟨not_adequata_iAff1, by decide, by decide⟩
  · exact absurd hm' (by decide : Cw.mind ≠ Cw.god)

theorem hadaequatIdeaC :
    ∀ i j c m : Cw, Idea i → Idea j → ideaOf j i → CorpusHumanum c →
      Mens m → ¬ involvitCognitionemAdequatam i c →
      ¬ involvitCognitionemAdequatam j m := by
  intro i j c m _ _ _ _ hm _
  rcases hm with rfl
  intro h
  exact absurd h.2 (by decide : Cw.mind ≠ Cw.god)

theorem hduratioC :
    ∀ i c : Cw, Idea i → CorpusHumanum c → cognitioDurationis i c →
      ¬ IdeaAdequata i := by
  intro i c _ hc hcog
  rcases hc with rfl
  rcases hcog with ⟨rfl, _⟩
  exact not_adequata_iAff1

theorem hcommunisC :
    ∀ x c : Cw, ResSingularis x → CorpusHumanum c → ExternumAd x c →
      (∀ i : Cw, Idea i → cognitioDurationis i c → ¬ IdeaAdequata i) →
      ∀ i : Cw, Idea i → cognitioDurationis i x → ¬ IdeaAdequata i := by
  intro x c _ _ _ _ i _ hcog
  rcases hcog with ⟨rfl, _⟩
  exact not_adequata_iAff1

theorem hveritasC :
    ∀ i : Cw, Idea i → InGod hexistsC i →
      (∀ x : Cw, objContinetur i x ↔ ideaOf i x) → Vera i := by
  intro i hI _ _
  exact hI

theorem hcontraC :
    ∀ e : Cw, Idea e → formaFalsitatis e → ¬ Vera e := by
  intro e hI hform hV
  rcases hform with rfl
  exact hV rfl

theorem hreferturC :
    ∀ i g : Cw, IsGod g → refertur i g → InGod hexistsC i := by
  intro i g hg href
  have hg' : g = Cw.god := hg.1.1
  rcases href with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact absurd hg' (by decide : Cw.mind ≠ Cw.god)
  · exact prop_15_omneInDeo hexistsC Cw.iBody

theorem hadeqReferturC :
    ∀ i : Cw, Idea i → IdeaAdequata i → refertur i (god hexistsC) := by
  intro i _ hAd
  have hi : i = Cw.iBody := hAd.2
  have hg : god hexistsC = Cw.god :=
    (god_unique hexistsC Cw.god isGodC).symm
  rw [hi, hg]
  exact Or.inr ⟨rfl, rfl⟩

theorem hprivatioC :
    ∀ i : Cw, Idea i → (Falsa i ↔ ¬ IdeaAdequata i) := by
  intro i hI
  constructor
  · intro h hAd
    exact h.2 hAd.2
  · intro h
    exact ⟨hI, fun heq => h ⟨hI, heq⟩⟩

theorem hbridgeC :
    ∀ x : Cw, sequiturAbsolutaNatura x → Cause (god hexistsC) x :=
  fun _ _ => trivial

theorem hD2C :
    ∀ A B : Cw, communeOmnibusPartiToti A → ResSingularis B →
      pertinetEssentiae A B → False := by
  intro A B hcomm _ hpert
  rcases hcomm with rfl
  rcases hpert with ⟨h, _⟩
  exact absurd h (by decide : Cw.ext ≠ Cw.iBody)

theorem hkindsPrimiC :
    ∀ x : Cw, cognitioPrimiGeneris x → Idea x ∧ ¬ IdeaAdequata x := by
  intro x hx
  exact hx.elim

theorem hkindsSecTertC :
    ∀ x : Cw, (cognitioSecundiGeneris x ∨ cognitioTertiiGeneris x) →
      Idea x ∧ IdeaAdequata x := by
  intro x hx
  rcases hx with h | h
  · rcases h with rfl
    exact ⟨idea_iBody, idea_iBody, rfl⟩
  · exact h.elim

theorem hdocentC :
    ∀ x : Cw, Idea x → IdeaAdequata x → distinguitVerumAFalso x := by
  intro x _ hAd
  exact hAd.2

theorem hprimiC :
    ∀ x : Cw, Idea x → ¬ IdeaAdequata x → ¬ distinguitVerumAFalso x := by
  intro x hI hAd hd
  exact hAd ⟨hI, hd⟩

/-! ### The ten theorems fire on `Cw` (non-vacuously) -/

theorem witness_228 :
    ¬ IdeaAdequata Cw.iAff1 ∧ confusa Cw.iAff1 :=
  prop_228_ideaeConfusae hexistsC hideaformC hinvolvitModusC hinvolvitIdeaC
    hinadequate225C hconfusaC Cw.iAff1 Cw.aff1 Cw.body Cw.ext Cw.mind
    idea_iAff1 rfl rfl ⟨rfl, Or.inl rfl⟩ ⟨rfl, rfl⟩ rfl
    (Or.inl ⟨rfl, rfl⟩)

theorem witness_229 :
    ¬ involvitCognitionemAdequatam Cw.iAff1 Cw.mind :=
  prop_229_ideaIdeaeNonInvolvitMentem hexistsC hideaformC hinvolvitModusC
    hinvolvitIdeaC hinadequata227C hadaequatIdeaC Cw.iAff1 Cw.iAff1 Cw.aff1
    Cw.body Cw.ext Cw.mind idea_iAff1 rfl idea_iAff1 rfl rfl
    ⟨rfl, Or.inl rfl⟩ ⟨rfl, rfl⟩ rfl

theorem witness_230 :
    (∀ i : Cw, Idea i → cognitioDurationis i Cw.body → ¬ IdeaAdequata i) ∧
      InGod hexistsC Cw.body :=
  prop_230_durationisCorporisInadaequata hexistsC hduratioC Cw.body rfl

theorem witness_231 :
    (∀ i : Cw, Idea i → cognitioDurationis i Cw.ext → ¬ IdeaAdequata i) ∧
      InGod hexistsC Cw.ext :=
  prop_231_durationisRerumSingulariumInadaequata hexistsC hduratioC
    hcommunisC Cw.ext Cw.body resSingularis_ext rfl ⟨rfl, rfl⟩

theorem witness_233 :
    ¬ ∃ e : Cw, Idea e ∧ ModusCogitandi e ∧ formaFalsitatis e :=
  prop_233_nihilPositivumFalsitatis hexistsC hveritasC hcontraC

theorem witness_234 :
    Vera Cw.iBody :=
  prop_234_omnisIdeaAdequataVera hexistsC hveritasC
    hadeqReferturC Cw.iBody idea_iBody ⟨idea_iBody, rfl⟩

theorem witness_235 :
    Falsa Cw.iAff1 ↔ ¬ IdeaAdequata Cw.iAff1 :=
  prop_235_falsitasInPrivatione hprivatioC Cw.iAff1 idea_iAff1

theorem witness_236 :
    Cause (god hexistsC) Cw.iAff1 ∧ sequiturAbsolutaNatura Cw.iAff1 ∧
      Vera Cw.iAff1 ∧ InGod hexistsC Cw.iAff1 :=
  prop_236_ideaeInadaequataeEademNecessitate hexistsC hveritasC hbridgeC
    Cw.iAff1 idea_iAff1

theorem witness_237 :
    InGod hexistsC Cw.ext ∧
      ∀ B : Cw, ResSingularis B → ¬ pertinetEssentiae Cw.ext B :=
  prop_237_communeNonConstituitEssentiam hexistsC hD2C Cw.ext rfl

theorem witness_242 :
    distinguitVerumAFalso Cw.iBody ∧ ¬ cognitioPrimiGeneris Cw.iBody :=
  prop_242_kindsVerumAFalso hkindsPrimiC hkindsSecTertC hdocentC hprimiC
    Cw.iBody (Or.inl rfl)

theorem witness_fullStackC :
    Pars1Axioms Cw ∧ CausalAxioms Cw ∧ Pars2Axioms Cw ∧
      Pars2Comprehension Cw ∧ Pars2Individuation Cw :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance⟩

end Ethica.Pars2.Models.CloseWitness

/-
  Spinoza, *Ethica* Pars II — counter-model bench for the parallelism
  theorem: pointwise idea-body identity is NOT derivable from
  order-parallelism (kernel-witnessed).

  The finding (kernel-checked): 2p7 as encoded (`prop_27_parallelism`,
  under the GAP-39 bridge hypotheses) does NOT deliver the scholium's
  identity claim — *"modus extensionis et idea illius modi una
  eademque est res"* (a mode of extension and the idea of that mode
  are one and the same thing, 2p7n). This file builds a TWO-ELEMENT
  world (`Bool`: `true` = the substance/God, `false` = a mode of
  extension) that:

  1. satisfies the FULL register — every `Pars1Axioms`, `CausalAxioms`
     and `Pars2Axioms` field AND the M3 comprehension commitment A6
     (`Pars2Comprehension`, `pars2ComprehensionB` below), on a single
     shared `EthicaWorld` (the D10 hub pattern, as `HubUnit.lean`);
  2. carries 2p7's priced `hideaord` bridge (the former converse
     `hideaordConv` was discharged in the §5 sweep and is retained only
     as the lemma `hideaordConvB`);
  3. on which the parallelism theorem applies non-vacuously
     (`parallelismInstance`);
  4. in which the pointwise identity claim FAILS
     (`pointwiseIdentityFails`): the mode of extension is `false`, its
     idea is `true` (God's one idea — the `ideaOf` field is read as
     God's idea of every thing, the 2p3 shape), and `true ≠ false`.

  Why this matters: the register has no machinery forcing a mode and
  its idea to be the same thing — `ideaOf` is unconstrained
  vocabulary (GAP-34's family; row 1a6 is the blocked A6 placeholder),
  and no axiom ties a thing to its idea. So "same order" (2p7, priced
  and proved) and "same thing" (2p7n's identity half) are genuinely
  different commitments, and the model exhibits the gap the scholium's
  identity claim would have to be earned across.

  Caveat (disclosed): in this bench `Cause` is TOTAL (true of every
  pair) — the cheapest reading consistent with A4 once
  `intelligibleThrough` is universal. The thing-order is therefore
  degenerate here; the finding is about the identity claim, not about
  order structure (a richer order-model is future work). The attribute
  vocabulary is likewise UNCONSTRAINED on this bench (`Extensio _ :=
  True`, `Cogitatio _ := True` — both elements are extension AND
  thought; no axiom is violated). The world
  also carries God's ONE idea for everything (`ideaOf i x := i =
  true`), which is exactly the individuation freedom GAP-34 prices —
  the 2p4-style uniqueness bridge is even SATISFIED on this world
  (all ideas coincide: there is only one).

  Theorems registered (kind `model`, pars 2): `parallelismInstance`,
  `pointwiseIdentityFails`. The plumbing (`isGodTrue`, the bridge
  witnesses, `modeOfExtensionIsMode`) is `def`-level, consumed by the
  two registered theorems.
-/
import Ethica.Pars2.Propositions

namespace Ethica.Pars2.Models.ParallelismBench

open Ethica.Pars1 Ethica.Pars2
open EthicaWorld Pars2World Ethica.Pars1.CausalWorld

/-! ## The two-element world -/

/-- The one substance: `true` is God (Substance, absolutely infinite,
    attribute-bearing). `false` is the mode of extension. -/
instance ethicaWorldB : EthicaWorld Bool where
  inItself x                    := x = true
  perSeConceived x              := x = true
  involvesExistence x           := x = true
  natureRequiresExistence x     := x = true
  inAnother x                   := x = false
  conceivedThroughAnother x     := x = false
  limitedBy _ _                 := False
  intellectPerceivesAsEssence _ a := a = true
  absolutelyInfinite x          := x = true
  expressesEternalEssence _     := True
  -- Expression relation (row ont-exprimit): empty, disclosed. `false`
  -- is the mode, but this bench exercises parallelism (idea/body), not
  -- expression: nothing here is asserted about what the mode expresses,
  -- and a non-empty setting would add content no theorem tests.
  exprimit _ _                  := False
  freelyExistent x              := x = true
  constrained x                 := x = false
  eternal x                     := x = true
  -- A6 vocabulary (row ont-objContinetur), read honestly on this
  -- world: `true` is the only idea (`Idea _ := True`, `ideaOf i _ :=
  -- i = true` in `pars2HubB`), so `i` objectively contains everything
  -- iff `i` is that one idea. This is the unique extension satisfying
  -- A6 here (see `benchPars2Comprehension` below) — not a free choice.
  objContinetur i _             := i = true
  -- Quatenus relation (row ont-refertur): empty — this bench witnesses
  -- order-parallelism and the identity failure, not the quatenus
  -- relation; the inhabited `refertur` is `Models/ReferturWitness.lean`.
  refertur _ _                  := False

/-- All Pars I base axioms hold on `Bool`. Only `true` is a substance;
    `false` is in alio (a mode). -/
instance pars1AxiomsB : Pars1Axioms Bool where
  ax1_inItselfOrInAnother := by
    intro x; cases x
    · exact Or.inr (rfl : false = false)
    · exact Or.inl (rfl : true = true)
  ax1_exclusive := by
    intro x h; cases x
    · exact Bool.noConfusion (h.1 : false = true)
    · exact Bool.noConfusion (h.2 : true = false)
  ax2_perSeOrThroughAnother := by
    intro x; cases x
    · exact Or.inr (rfl : false = false)
    · exact Or.inl (rfl : true = true)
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
    have hs : s = true := h.1
    subst hs
    exact ⟨true, ⟨⟨rfl, rfl⟩, rfl⟩⟩
  ax_IsGod_has_attribute_of         := fun g _ _ hg _ h₃ => ⟨hg.1, h₃.2⟩
  ax_eternal_iff_involvesExistence  := fun _ => Iff.rfl

/-- The causal layer on `Bool`: `Cause` is total (see the header
    caveat), `intelligibleThrough` universal (forced by A4 against a
    total `Cause`), both follows-from primitives universal, the
    finite-side vocabulary empty. -/
instance causalWorldB : CausalWorld Bool where
  toEthicaWorld                  := ethicaWorldB
  Cause _ _                      := True
  intelligibleThrough _ _        := True
  sequiturAbsolutaNatura _       := True
  caditIntellectumInfinitum _    := True
  sequiturModificato _           := True
  causeOfEssence _ _             := True
  finitaDeterminateExistens _    := False
  sequiturModificationeFinita _ _ := False

/-- All causal axioms hold on `Bool`. A5ₛ fires vacuously (the only
    substance is `true`, and `sameNature true true` holds); A27 and the
    A31 coverage field are trivial against the universal primitives. -/
instance causalAxiomsB : CausalAxioms Bool where
  toPars1Axioms := pars1AxiomsB
  ax4_effectIntelligibleThroughCause _ _ _ := trivial
  ax_exNecessitateDivinae _ _              := trivial
  ax_inGod_under_infinite_intellect _ _ _  := trivial
  ax5_noCommonNoIntelligibility := by
    intro x y hx hy hno _
    have h₁ : x = true := hx.1
    have h₂ : y = true := hy.1
    subst h₁; subst h₂
    exact hno ⟨true, ⟨⟨rfl, rfl⟩, rfl⟩, ⟨⟨rfl, rfl⟩, rfl⟩⟩

/-- The D10 composition hub over `Bool`: one shared `EthicaWorld`
    (the `ethicaWorldB` referenced by both parents), the Pars II
    fields from the hub. Pars II vocabulary: `false` is the body /
    mode of extension and the particular thing; `true` is the one
    idea (God's), the object of which is everything (the 2p3 shape);
    thinking-mode vocabulary universal (ideas ARE modes of thinking
    here); the affect/perception vocabulary is empty where the stated
    axioms need it empty. -/
instance pars2HubB : Pars2CausalWorld Bool where
  -- GAP-67: the Part II closing block's five vocabulary fields — read
  -- `False` in this world (not inhabited here; width unchanged).
  confusa _ := False
  Falsa _ := False
  formaFalsitatis _ := False
  cognitioDurationis _ _ := False
  distinguitVerumAFalso _ := False
  toCausalWorld := causalWorldB
  Cogitatio _             := True
  Extensio _              := True
  Corpus x                := x = false
  pertinetEssentiae _ _   := False
  Idea _                  := True
  ideaOf i _              := i = true
  intrinsecasVeraeIdeae _ := True
  duratioIndefinita _     := False
  Perfectio _             := True
  ResSingularis x         := x = false
  Homo _                  := False
  ModusCogitandi _        := True
  Affectus _              := False
  inEodemIndividuo _ _    := False
  afficitur _ _           := True
  percipitur _            := False
  Mens _                  := False
  CorpusHumanum _         := False
  parsCorporis _ _        := False
  Fluidum _               := False
  Molle _                 := False
  Durum _                 := False
  afficiturExterno _ _    := False
  indigetAdConservandum _ _ := False
  ExternumAd _ _          := False
  impingit _ _            := False
  movetPotest _ _         := False
  disponitPotest _ _      := False
  communeOmnibusPartiToti _ := False
  communeHumanoExterno _    := False
  sequiturExIdea _ _        := False
  cognitioPrimiGeneris _    := False
  cognitioSecundiGeneris _  := False
  cognitioTertiiGeneris _   := False
  -- the 2p43–2p49 vocabulary (GAP-44): empty in this model — the
  -- parallelism bench consumes none of it (the `commune*` precedent).
  necessarioContemplatur _ _ := False
  contingenterContemplatur _ _ := False
  subSpecieAeternitatis _ _ := False
  involvitEssentiamDei _    := False
  cognitioEssentiaeDei _    := False
  Affirmatio _              := False
  Negatio _                 := False
  involvitAffirmationem _ _ := False
  -- the 2p32 truth predicate (row ont2-Vera): empty here — this bench
  -- witnesses order-parallelism, not truth; the inhabited `Vera` is
  -- `Models/ReferturWitness.lean` (disclosed).
  Vera _ := False
  -- Aversion relation (row ont-aversatur, Pars II–III layer): empty — this
  -- bench witnesses order-parallelism; the inhabited `aversatur` is
  -- `Ethica/Pars3/Models/AversioWitness.lean`.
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

/-- Pars II's five stated axioms hold on `Bool` (2a1/2a2/2a3/2a5 fire
    vacuously through their empty antecedents; 2a4 is witnessed by the
    body `false` affected by the two distinct modifications `true` and
    `false`). -/
instance pars2AxiomsB : Pars2Axioms Bool where
  ax21_hominisEssentiaNonInvolvitExistentiam _ hx := hx.elim
  ax22_homoCogitat _ hx                           := hx.elim
  ax23_affectusIndigentIdea _ _ ha                := ha.elim
  ax24_corpusMultisModisAfficitur :=
    ⟨false, true, false, rfl, trivial, trivial, by decide⟩
  ax25_nullaResSingularisPraeterCorporaEtCogitandiModos _ _ hp :=
    hp.elim

/-- **A6 (A45) holds on this world** — the bench keeps its
    full-register claim after the M3 comprehension build: `ideaOf i x`
    and `objContinetur i x` are the same proposition here (`i = true`),
    so the agreement biconditional is `Iff.rfl`. Note this is not
    vacuous in the interesting direction: the world's one idea
    objectively contains EVERY thing, which is exactly the 2p3/2p7c
    shape (`idea Dei` as the idea of everything) — A6 is satisfied by
    a world whose objective-content relation is maximally wide, which
    is why `pointwiseIdentityFails` survives A6. -/
instance pars2ComprehensionB : Pars2Comprehension Bool where
  ax6_ideaAgreesWithIdeatum _ _ _ := Iff.rfl

/-! ## The witnesses the §5 hypotheses need -/

/-- `true` is God: a substance, absolutely infinite, with an attribute
    (itself), all of whose attributes express eternal essence. -/
def isGodTrue : IsGod true :=
  ⟨⟨rfl, rfl⟩, rfl, ⟨true, ⟨⟨rfl, rfl⟩, rfl⟩⟩, fun _ _ => trivial⟩

/-- God's existence witness for the model. -/
def hexistsB : ∃ g : Bool, IsGod g := ⟨true, isGodTrue⟩

/-- The §5 idea-forming bridge (GAP-38's `hideaform`): God's one idea
    is the idea of every thing. -/
def hideaformB : ∀ x : Bool, caditIntellectumInfinitum x →
    ∃ i : Bool, Idea i ∧ ideaOf i x :=
  fun _ _ => ⟨true, trivial, (rfl : true = true)⟩

/-- The §5 forward bridge (GAP-39's `hideaord`): trivially satisfiable
    here — the idea-side relation is universal. -/
def hideaordB : ∀ c e i j : Bool, Cause c e → ideaOf i e →
    ideaOf j c → intelligibleThrough i j :=
  fun _ _ _ _ _ _ _ => trivial

/-- The former §5 converse bridge shape (GAP-39's `hideaordConv`),
    retained as a lemma after its §5-sweep discharge from
    `prop_27_parallelism`: trivially satisfiable here — `Cause` is
    total. -/
def hideaordConvB : ∀ c e i j : Bool, Idea i → Idea j →
    ideaOf i e → ideaOf j c → intelligibleThrough i j → Cause c e :=
  fun _ _ _ _ _ _ _ _ _ => trivial

/-- The mode of extension (`false`) is a Mode in Def. V's sense. -/
def modeOfExtensionIsMode : Mode false := ⟨rfl, rfl⟩

/-! ## The finding -/

/-- The parallelism theorem applies NON-VACUOUSLY on this world: the
    full register + the priced `hideaord` bridge deliver, for the caused pair
    (true, false), ideas of both things in God whose connection is
    equivalent to the thing-connection. -/
theorem parallelismInstance :
    ∃ i j : Bool, Idea i ∧ Idea j ∧ ideaOf i false ∧ ideaOf j true ∧
      InGod hexistsB i ∧ InGod hexistsB j ∧
      (intelligibleThrough i j ↔ Cause true false) :=
  prop_27_parallelism hexistsB hideaformB hideaordB
    true false trivial

/-- The scholium's pointwise identity claim FAILS on this world even
    though the full register holds: the mode of
    extension is `false`, its idea is `true` (God's one idea), and
    `true ≠ false`. Kernel-checked: order-parallelism does NOT deliver
    the identity "modus extensionis et idea illius modi una eademque
    est res" — the identity is not derivable from the register
    (and within the register the converse direction would not be
    delivered either: the identity collapses `ideaOf i x` to `i = x`,
    while A4ₛ's converse is uncommitted), so neither commitment
    strictly implies the other; the identity reading is the stronger
    ontological reading of the scholium — interpretive, not
    kernel-checked (GAP-34 territory).

    Note (quantifier scope): the theorem quantifies over `Corpus x`
    rather than all extension-modes — harmless in this model, where
    `false` is the only extension mode and `Corpus false` witnesses
    the scholium's mode-of-extension case. -/
theorem pointwiseIdentityFails :
    ¬ ∀ (x i : Bool), Corpus x → ideaOf i x → i = x := by
  intro h
  exact Bool.noConfusion
    (h false true (rfl : false = false) (rfl : true = true))

end Ethica.Pars2.Models.ParallelismBench

/-
  Spinoza, *Ethica* Pars II — construction witness for the composition
  hub.

  The task's composition decision (DECISIONS D10) routes Pars II / Pars
  I composition through the single hub class `Pars2CausalWorld`
  (`Ethica/Pars2/Composition.lean`), with one shared `EthicaWorld`
  behind both parents. This model proves three things about that
  decision on a concrete world:

  1. the hub is **constructible**: `pars2HubUnit` builds a
     `Pars2CausalWorld Unit` over the existing `SingleSubstance`
     instances (the model reuses `ethicaWorld` / `causalWorld` — the
     shared `EthicaWorld` is not duplicated but *referenced*);
  2. the two parent projections are **defeq** — the `rfl` example
     below compares `pars2HubUnit.toPars2World.toEthicaWorld` with
     `pars2HubUnit.toCausalWorld.toEthicaWorld` at the kernel level;
  3. cross-layer consumption works: the P29 determinism core
     (`prop_29_allDeterminedByDivineNature`, written at bare
     `[CausalWorld Thing]` strength in `Propositions6.lean`) applies
     under the hub against `Pars2World`'s `Idea` predicate — the same
     composition the 2p5 mechanisation (`prop_25_formalBeingCausedByGod`,
     `Propositions.lean`) performs. This is where a diamond — two
     non-defeq `EthicaWorld` paths — would surface as a call-site
     type error.

  Caveat (inherited from `SingleSubstance.lean`): `Unit` is the
  trivial-case witness — every Pars II vocabulary predicate is a
  constant here, so the model checks *constructibility and defeq*,
  not Spinozistic content. `Homo ()` is `False`, which is exactly
  what keeps `hub_substanceHomoContrast` consistent on this world
  (no element is both a substance and a man).
-/
import Ethica.Pars2.Composition
import Ethica.Pars1.Models.SingleSubstance

namespace Ethica.Pars2.Models.HubUnit

open Ethica.Pars1 Ethica.Pars1.Models.SingleSubstance
open Pars2World Ethica.Pars1.CausalWorld

/-- The composition hub over `Unit`: the `CausalWorld` parent is the
    existing `SingleSubstance` `causalWorld` instance (so the shared
    `EthicaWorld` is that model's `ethicaWorld`, referenced not
    copied), and the `Pars2World` fields are trivial constants. -/
instance pars2HubUnit : Pars2CausalWorld Unit where
  -- GAP-67: the Part II closing block's five vocabulary fields — read
  -- `False` in this world (not inhabited here; width unchanged).
  confusa _ := False
  Falsa _ := False
  formaFalsitatis _ := False
  cognitioDurationis _ _ := False
  distinguitVerumAFalso _ := False
  toCausalWorld := causalWorld
  Cogitatio _ := False
  Extensio _ := False
  Corpus _ := False
  pertinetEssentiae _ _ := False
  Idea _ := False
  ideaOf _ _ := False
  intrinsecasVeraeIdeae _ := False
  duratioIndefinita _ := False
  Perfectio _ := True
  ResSingularis _ := False
  Homo _ := False
  ModusCogitandi _ := False
  Affectus _ := False
  inEodemIndividuo _ _ := False
  afficitur _ _ := False
  percipitur _ := False
  Mens _ := False
  CorpusHumanum _ := False
  parsCorporis _ _ := False
  Fluidum _ := False
  Molle _ := False
  Durum _ := False
  afficiturExterno _ _ := False
  indigetAdConservandum _ _ := False
  ExternumAd _ _ := False
  impingit _ _ := False
  movetPotest _ _ := False
  disponitPotest _ _ := False
  communeOmnibusPartiToti _ := False
  communeHumanoExterno _ := False
  sequiturExIdea _ _ := False
  cognitioPrimiGeneris _ := False
  cognitioSecundiGeneris _ := False
  cognitioTertiiGeneris _ := False
  -- the 2p43–2p49 vocabulary (GAP-44): empty in this model — no
  -- theorem of `HubUnit` consumes it (the `commune*` precedent).
  necessarioContemplatur _ _ := False
  contingenterContemplatur _ _ := False
  subSpecieAeternitatis _ _ := False
  involvitEssentiamDei _ := False
  cognitioEssentiaeDei _ := False
  Affirmatio _ := False
  Negatio _ := False
  involvitAffirmationem _ _ := False
  -- the 2p32 truth predicate (row ont2-Vera): empty here — no truth
  -- vocabulary on this constructibility world (disclosed).
  Vera _ := False
  -- Aversion relation (row ont-aversatur, Pars II–III layer): empty here —
  -- no Pars III vocabulary on this hub (the `refertur` precedent, disclosed).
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

/-- **A6 (A45) holds vacuously here** — disclosed: `Idea _ := False` on
    this world, so the agreement biconditional has no instance. This is
    a *constructibility* check (the class is inhabitable at the hub),
    not a content check; `ParallelismBench` and `PostulateWitness` are
    the non-vacuous A6 witnesses. -/
instance pars2ComprehensionUnit : Pars2Comprehension Unit where
  ax6_ideaAgreesWithIdeatum _ _ h := h.elim

/-- The hub's two parent projections share the one `EthicaWorld`:
    definitional, kernel-checked. -/
example : (pars2HubUnit.toPars2World).toEthicaWorld
    = (pars2HubUnit.toCausalWorld).toEthicaWorld := rfl

/-- Instance resolution through the hub synthesises the base layer. -/
example : EthicaWorld Unit := inferInstance
example : Pars2World Unit := inferInstance
example : CausalWorld Unit := inferInstance

/-- Cross-layer consumption under the hub: the P29 machinery (Pars I,
    `[CausalWorld Thing]` strength) applies against the hub's
    `Pars2World` `Idea` predicate — the 2p5 composition. -/
example (hexists : ∃ g : Unit, IsGod g)
    (hbridge : ∀ x : Unit, sequiturAbsolutaNatura x → Cause (god hexists) x)
    (x : Unit) (_hx : Idea x) : Cause (god hexists) x :=
  (prop_29_allDeterminedByDivineNature hexists hbridge x).2

end Ethica.Pars2.Models.HubUnit

/-
  Spinoza, *Ethica* Pars III — non-vacuity witness for the aversion relation
  `aversatur` (row `ont-aversatur`) and for its first consumer,
  `prop_313c_mensAversatur` (P3p13's corollary).

  GAP-46's second standing process rule requires a newly added relation to be
  INHABITED in a committed model and to satisfy a theorem's hypothesis
  non-vacuously. `aversatur` is the last relation the inventory added (D26):
  *"Hinc sequitur quod mens ea imaginari aversatur quæ ipsius et corporis
  potentiam minuunt vel coercent"* (3p13c). Every other `EthicaWorld` instance
  reads `aversatur _ _ := False`, so 3p13c's bridge `haversio` would be
  satisfiable only vacuously. This file supplies a world where it is not.

  The witness universe (`Aw`, six elements; the constructors carry a `W` so
  they do not shadow bound variables `m`, `c`, `x`, `y`, `k`):
  - `godW`  — the substance (base-layer fields mirror the other witnesses:
              only it is in itself / free / eternal);
  - `mindW` — the mind (`Mens`);
  - `bodyW` — its body (`Corpus`);
  - `harmW` — a thing that diminishes the body's power
              (`minuitPotentiam harmW bodyW`), and the object of the mind's
              aversion (`aversatur mindW harmW`);
  - `exclW` — a thing whose existence excludes `harmW`'s
              (`secluditExistentiam exclW harmW`);
  - `conW`  — the mind's conatus (`conatus conW mindW`), directed at recalling
              `exclW` (`conatusAdRecordandum conW exclW`).

  `aversatur` is read `aversatur m x := m = Aw.mindW ∧ x = Aw.harmW`: a one-pair graph,
  NOT a universal relation. The kernel-checked facts below show the pair is
  inhabited, that the graph is not total (`¬ aversatur Aw.mindW Aw.bodyW`), and that
  3p13c FIRES with the conclusion inhabited (`aversatur Aw.mindW Aw.harmW`).

  What this witness does NOT show (disclosed):
  - it instantiates `Pars3World` (with the `Pars2World` / `EthicaWorld` it
    extends) only — NO axiom class (`Pars1Axioms`, `CausalAxioms`,
    `Pars2Axioms`, `Pars2Comprehension`, `Pars2Individuation`) is instantiated,
    so it shows the corollary's signature jointly satisfiable with an
    inhabited `aversatur`, not that this world satisfies the committed axiom
    register (compare `Ethica/Pars3/Models/Witness.lean`, which carries `Pw`'s
    full stack);
  - it does not show that Spinoza's text yields the bridge `haversio` — that
    step is a priced §5 hypothesis on `prop_313c_mensAversatur` (GAP-46), and
    on this world it holds by the graph chosen, not by content;
  - one aversion pair only, one object (`x`); the 2p48s use (*"res appetit vel
    aversatur"*, paired with the appetitus side) and 3p35s's *"eandem
    aversatur"* (the beloved) are not modelled;
  - the field's disclosed flattening — the *imaginari* complement of 3p13c
    (the mind shrinks from imagining `x`) — is not represented here either.

  Theorems registered (kind `model`, Pars III): `aversaturInhabited`,
  `aversaturAbsentAt`, `aversaturNotTotal`, `witness_313c`,
  `witness_313c_at`.
-/
import Ethica.Pars3.Propositions

namespace Ethica.Pars3.Models.AversioWitness

open Ethica.Pars1 Ethica.Pars2 Ethica.Pars3
open EthicaWorld Pars2World Pars3World

/-! ## The six-element world -/

/-- The witness universe: `godW` (the substance), the mind `mindW`, its body
    `bodyW`, the power-diminishing thing `harmW`, the excluder `exclW`, and the
    conatus `conW`. -/
inductive Aw
  | godW | mindW | bodyW | harmW | exclW | conW

/-! ## The base layer (`EthicaWorld`) -/

/-- The base `EthicaWorld` on `Aw`. The Pars I fields mirror the other
    witnesses (only `godW` is in itself / free / eternal). `aversatur` is a
    `Pars2World` field (row `ont-aversatur`) and is INHABITED in
    `pars2WorldA` below: `aversatur a b` holds of the single pair
    `(mindW, harmW)`. -/
instance ethicaWorldA : EthicaWorld Aw where
  inItself a                    := a = Aw.godW
  perSeConceived a              := a = Aw.godW
  involvesExistence a           := a = Aw.godW
  natureRequiresExistence a     := a = Aw.godW
  inAnother a                   := a ≠ Aw.godW
  conceivedThroughAnother a     := a ≠ Aw.godW
  limitedBy _ _                 := False
  intellectPerceivesAsEssence _ a := a = Aw.godW
  absolutelyInfinite a          := a = Aw.godW
  expressesEternalEssence _     := True
  exprimit _ _                  := False
  freelyExistent a              := a = Aw.godW
  constrained a                 := a ≠ Aw.godW
  eternal a                     := a = Aw.godW
  objContinetur _ _             := False
  refertur _ _                  := False

/-! ## The Pars II layer -/

/-- `Pars2World` on `Aw`: only the mind/body vocabulary the corollary's
    signature needs is non-empty (`Mens`, `Corpus`); everything else is
    `False`. -/
instance pars2WorldA : Pars2World Aw where
  -- GAP-67: the Part II closing block's five vocabulary fields — read
  -- `False` in this world (not inhabited here; width unchanged).
  confusa _ := False
  Falsa _ := False
  formaFalsitatis _ := False
  cognitioDurationis _ _ := False
  distinguitVerumAFalso _ := False
  toEthicaWorld            := ethicaWorldA
  Cogitatio _              := True
  Extensio _               := True
  Corpus a                 := a = Aw.bodyW
  pertinetEssentiae _ _    := False
  Idea _                   := False
  ideaOf _ _               := False
  intrinsecasVeraeIdeae _  := False
  Vera _                   := False
  duratioIndefinita _      := False
  Perfectio _              := False
  ResSingularis a          := a ≠ Aw.godW
  Homo _                   := False
  ModusCogitandi _         := False
  Affectus _               := True
  inEodemIndividuo _ _     := False
  afficitur _ _            := False
  percipitur _             := False
  Mens a                   := a = Aw.mindW
  CorpusHumanum _          := False
  parsCorporis _ _         := False
  Fluidum _                := False
  Molle _                  := False
  Durum _                  := False
  afficiturExterno _ _     := False
  indigetAdConservandum _ _ := False
  ExternumAd _ _           := False
  impingit _ _             := False
  movetPotest _ _          := False
  disponitPotest _ _       := False
  communeOmnibusPartiToti _ := False
  communeHumanoExterno _   := False
  sequiturExIdea _ _       := False
  cognitioPrimiGeneris _   := False
  cognitioSecundiGeneris _ := False
  cognitioTertiiGeneris _  := False
  necessarioContemplatur _ _ := False
  contingenterContemplatur _ _ := False
  subSpecieAeternitatis _ _ := False
  involvitEssentiamDei _   := False
  cognitioEssentiaeDei _   := False
  Affirmatio _             := False
  Negatio _                := False
  involvitAffirmationem _ _ := False
  -- ROW `ont-aversatur` (Pars II–III layer), INHABITED here (the point of
  -- the file): "the mind shrinks from x". One pair only — not a universal
  -- relation.
  aversatur a b            := a = Aw.mindW ∧ b = Aw.harmW
  secluditExistentiam a b          := a = Aw.exclW ∧ b = Aw.harmW
  recordatur _ _                   := False
  imaginatur _ _                   := False
  -- GAP-66 (P2p14–18, P2p24–27): the six new Pars II vocabulary fields, empty on this world (disclosed).
  aptaAdPluraPercipiendum _ := False
  compositaExPluribusIdeis _ := False
  involvitNaturam _ _ := False
  involvitCognitionemAdequatam _ _ := False
  utPraesensContemplatur _ _ := False
  simulAffectumSemel _ _ _ := False

/-! ## The Pars III layer -/

/-- `Pars3World` on `Aw`: exactly the five relations 3p13c's signature runs on
    are inhabited — `minuitPotentiam x c`, `conatus k m`, `secluditExistentiam
    y x`, `conatusAdRecordandum k y` — and `aversatur` is the `Pars2World`
    field above (D26: Pars II–III only, so Pars2World, not the base layer).
    Everything else is `False`. -/
instance pars3WorldA : Pars3World Aw where
  toPars2World := pars2WorldA
  CausaAdequata _ _                := False
  CausaInadaequata _ _             := False
  affectioCorporis _ _             := False
  augetPotentiam _ _               := False
  minuitPotentiam a b              := a = Aw.harmW ∧ b = Aw.bodyW
  transitioAdMajoremPerfectionem _ := False
  transitioAdMinoremPerfectionem _ := False
  imaginatioDefixa _               := False
  determinat _ _                   := False
  oriturEx _ _                     := False
  essentiaDeterminataAdAgendum _ _ := False
  destruit _ _                     := False
  causaExterna _ _                 := False
  inEodemSubjecto _ _              := False
  conatus a b                      := a = Aw.conW ∧ b = Aw.mindW
  estActualisEssentia _ _          := False
  tempusFinitumInvolvit _          := False
  conscius _ _                     := False
  conatusAdImaginandum _ _         := False
  conatusAdRecordandum a b         := a = Aw.conW ∧ b = Aw.exclW
  simulAffecta _ _ _               := False
  afficiturMente _ _               := False
  causaPerAccidens _ _             := False
  causaPerSe _ _                   := False
  similis _ _                      := False
  Amor _ _                         := False
  Odium _ _                        := False
  imagoRei _ _                     := False
  junctaImaginiTemporis _          := False
  affectusExImagine _ _ _          := False
  idemImagoEtConstitutio _ _       := False
  ponitExistentiam _ _             := False
  imaginaturAlterumAffectum _ _ _  := False
  causaExternaAffectus _ _         := False
  opponitur _ _                    := False
  exprimitPotentiam _              := False
  conatusAdAffirmandum _ _         := False
  conatusAdNegandum _ _            := False
  conducitAdLaetitiam _            := False
  conducitAdTristitiam _           := False
  conatusAdPromovendum _ _         := False
  conatusAdAmovendum _ _           := False
  aspicitCumLaetitia _ _           := False
  conatusAdAgendum _ _             := False
  causaInternaAffectus _ _         := False
  potitur _ _                      := False
  invidet _ _                      := False
  conatusAdPotiendum _ _ _         := False
  eiusdemClassis _ _               := False
  ponitPotentiam _ _               := False
  imaginatioParumTangens _ := False
  imaginaturInesse _ _ _ := False
  inconstans _ := False
  dubitatDeEventu _ _ := False
  causaDubitandiSublata _ _ := False
  imagoReiPraeteritae _ := False
  praeterSpemEvenit _ := False
  Malum _ := False
  evenit _ _ := False
  benefecit _ _ := False
  malefecit _ _ := False
  plusJustoSentit _ _ := False
  minusJustoSentit _ _ := False
  contristaturExAlteriusFelicitate _ _ := False
  gaudetExAlteriusMalo _ _ := False
  gaudetExAlteriusBono _ _ := False
  contristaturExAlteriusMalo _ _ := False
  contemplaturSeSuamquePotentiam _ := False
  contemplaturSuamImpotentiam _ := False
  creditFecisseLiberoDecreto _ _ := False
  imaginaturLaudari _ _ := False
  imaginaturVituperari _ _ := False
  cupit _ _ := False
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

/-! ## The kernel-checked facts -/

/-- **The relation is INHABITED**: `aversatur Aw.mindW Aw.harmW` holds by `rfl`, so
    `∃ m x, aversatur m x` — not by `False.elim`. Every other `Pars2World`
    instance sets this field to `False`. -/
theorem aversaturInhabited : ∃ m x : Aw, aversatur m x :=
  ⟨Aw.mindW, Aw.harmW, rfl, rfl⟩

/-- **The graph is not total**: the mind does not shrink from its own body,
    so `aversatur` is a one-pair relation here, not a universal one (a
    universal relation would fake aversion content this world does not have). -/
theorem aversaturAbsentAt : ¬ aversatur Aw.mindW Aw.bodyW :=
  fun h => Aw.noConfusion h.2

/-- **A second proper check**: there is a (mind, thing) pair without aversion —
    the graph is not `univ` even on the mind's row. -/
theorem aversaturNotTotal : ∃ m x : Aw, ¬ aversatur m x :=
  ⟨Aw.mindW, Aw.bodyW, aversaturAbsentAt⟩

/-- **P3p13's corollary FIRES non-vacuously**: with the mind `Aw.mindW`, its body
    `Aw.bodyW`, the conatus `Aw.conW`, the excluder `Aw.exclW` and the diminishing thing
    `Aw.harmW`, every hypothesis of `prop_313c_mensAversatur` is discharged by a
    real inhabitant — including the bridge `haversio`, which on this world is
    the pair `(m, x)` — and the conclusion `∀ z, minuitPotentiam z Aw.bodyW →
    aversatur Aw.mindW z` is derived. -/
theorem witness_313c : ∀ z : Aw, minuitPotentiam z Aw.bodyW → aversatur Aw.mindW z :=
  prop_313c_mensAversatur Aw.mindW Aw.bodyW rfl rfl
    ⟨Aw.conW, rfl, rfl⟩
    (fun k hk z hz => by
      change k = Aw.conW ∧ Aw.mindW = Aw.mindW at hk
      change z = Aw.harmW ∧ Aw.bodyW = Aw.bodyW at hz
      exact ⟨Aw.exclW, ⟨rfl, hz.1⟩, ⟨hk.1, rfl⟩⟩)
    (fun k z y _hk hy _hr => by
      change y = Aw.exclW ∧ z = Aw.harmW at hy
      exact ⟨rfl, hy.2⟩)

/-- **The conclusion is inhabited at the diminishing thing**: 3p13c's
    conclusion applied at `z = Aw.harmW` is `aversatur Aw.mindW Aw.harmW`, a real
    inhabitant of the relation (not an existential over an empty graph). -/
theorem witness_313c_at : aversatur Aw.mindW Aw.harmW :=
  witness_313c Aw.harmW ⟨rfl, rfl⟩

end Ethica.Pars3.Models.AversioWitness

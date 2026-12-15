/-
  Spinoza, *Ethica* Pars V — satisfiability witness for `Pars5World`,
  `Pars5Axioms` and the Part V propositions (P5p1–P5p42).

  The finding (kernel-checked): the Pars V vocabulary fields, the two
  stated axioms and the forty-two propositions are simultaneously
  satisfiable on one finite sixteen-element world `P5w` (the same
  constructor shape as `P4w`), with all forty-two propositions fired
  non-vacuously.

  What this witness does NOT show (disclosed): it instantiates
  `Pars5World` (with `Pars4World` / `Pars3World` / `Pars2World` /
  `EthicaWorld`) and `Pars5Axioms` only — no `Pars4Axioms` instance is declared (the unused
  one ported from the Pars4 witness was dropped) and NO Pars I/II axiom
  stack is instantiated; the graphs are deliberately narrow and coarse, not
  claims about the text.

  `P5w` re-states the sixteen constructors of `P4w`; the Pars
  I/II/III/IV instances are the Pars IV witness graphs re-instanted on
  the fresh type `P5w` (disclosed), with FOUR differences for the
  opening block (all disclosed): (i) `affectioCorporis` was `False` on `P4w` and is here
  the narrow graph `x = changeW ∧ c = bodyW` (new graph, was False) —
  P5p4; (ii) `inEodemSubjecto` was `False` on `P4w` and is here the
  two-pair graph `(affW1, affW2)` / `(affW2, affW1)` (new graph, was
  False) — the Axioma I witness (P5p7); (iii) `contrarius` gains the
  pair `(affW1, affW2)` (WIDENED FROM AN INHABITED GRAPH — the P4 graph
  is kept and the one pair added) — the Axioma I / P5p7 witness;
  (iv) `Amor` gains the pair `(mindW, godW)` (WIDENED FROM AN INHABITED
  GRAPH — the P4 graph is kept and the one pair added) — the P5p15/P5p16
  witness. No graph is narrowed; the six further widenings of the
  P5p19–P5p28 block are listed just below, and the two of the P5p29–P5p38
  block after them.

  The 80 Pars V fields (24 from P5p1–P5p8, 24 from P5p9–P5p18, 14 from
  P5p19–P5p28 and 18 from P5p29–P5p38) are narrow graphs (all new graphs,
  listed in the Pars V layer below).

  The P5p19–P5p28 block adds SIX disclosed changes to the Pars I–III
  graphs (all widening, none narrowing): (v) `eternal` gains the disjunct
  `a = trueW` (WIDENED FROM AN INHABITED GRAPH — the Pars I graph
  `a = godW` is kept) — the P5p23 witness; (vi) `pertinetEssentiae` was
  `False` and is now `i = trueW ∧ m = mindW` — P5p23; (vii) `ideaOf` was
  `False` and is now `i = trueW ∧ x = bodyW` — P5p22; (viii)
  `CorpusHumanum` was `False` and is now `b = bodyW` — P5p22; (ix)
  `subSpecieAeternitatis` was `False` and is now `i = trueW ∧ x = bodyW`
  — P5p22; (x) `recordatur` was `False` and is now
  `m = mindW ∧ y = thingW` — P5p21.

  The P5p29–P5p38 block adds TWO disclosed changes to the Pars I–IV
  graphs (both widening, none narrowing): (xi) `eternal` gains the disjunct
  `a = mindW` (WIDENED FROM AN INHABITED GRAPH — the `godW`/`trueW`
  disjuncts are kept) — the P5p31 witness (the mind is eternal in 5p31's
  *quatenus*); (xii) `passionibusObnoxius` was `m = mind2W` and is now
  `m = mind2W ∨ m = mindW` (WIDENED FROM AN INHABITED GRAPH) — the P5p34
  witness (the antecedent must be inhabited at a `Mens` for the
  conditional to be non-vacuous; note that in the Pars IV witness graphs
  `passionibusObnoxius` held only at `mind2W`, which is NOT a `Mens` on
  `P5w`).

  Exact witness counts (relative to the Pars IV witness graphs):
    * new Pars V field graphs: 92 (all `Pars5World` fields);
    * existing graphs widened from `False`: 7 (`affectioCorporis`,
      `inEodemSubjecto`, `pertinetEssentiae`, `ideaOf`, `CorpusHumanum`,
      `subSpecieAeternitatis`, `recordatur`);
    * existing graphs widened from an inhabited graph: 4 fields, 5 widening
      events (`contrarius`, `Amor`, `eternal` — widened twice: `trueW` at
      P5p23, `mindW` at P5p31 — and `passionibusObnoxius` at P5p34);
    * narrowed: 0.

  Delta of the P5p29–P5p38 commit alone: 18 new Pars V field graphs; 0
  widened from `False`; 2 widened from an inhabited graph (`eternal` gains
  `a = mindW`; `passionibusObnoxius` gains `m = mindW`); 0 narrowed.

  Delta of the P5p39–P5p42 commit alone: 12 new Pars V field graphs
  (`corpusAdPlurimaAptumHabet`, `maximaParsMentisEstAeterna`,
  `plusPerfectionisHabet`, `magisAgit`, `minusPatitur`, `perfectior`,
  `scitMentemAeternamEsse`,
  `pietatemEtReligionemEtQuaeAdAnimositatemEtGenerositatemReferunturPrimaHabet`,
  `beatitudoEstVirtutisPraemium`, `beatitudoEstIpsaVirtus`,
  `gaudetBeatitudineQuiaLibidinesCoercet`,
  `potestasLibidinesCoercendiExBeatitudineOritur`); 0 widened from
  `False`; 0 widened from an inhabited graph; 0 narrowed.
  Running totals after this commit: 92 new Pars V field graphs, 7 widened
  from `False`, 4 fields (5 events) widened from an inhabited graph
  (`contrarius`, `Amor`, `eternal` twice, `passionibusObnoxius`), 0
  narrowed.

  Non-vacuity outside the premise's sort (itemised, P5p19–P5p28):
  `conaturUtDeusIpsumContraAmet` is inhabited only at `(mind2W, godW)`
  (not a mind); `mensCumCorporeAbsoluteDestruiPotest` and
  `cupiditasCognoscendiTertioGenereExPrimoOritur` only at `mind2W` (not a
  mind); `inquinaturInvidia` and `inquinaturZelotypia` only at
  `(mindW, badW)` (`badW` is not God — no `IsGod`). So `witness_519`,
  `witness_523`, `witness_528` (first limb) and `witness_520` (first two
  limbs) are non-vacuous universe-wide but not over the premise's sort.
  Both limbs of `witness_521` are non-vacuous over the premise's sort
  (`imaginatur mindW thingW`, `recordatur mindW thingW`); `witness_522`
  and `witness_523`'s existential fire at `i = trueW`.

  Non-vacuity outside the premise's sort (itemised, P5p29–P5p38):
  `concipitCorporisPraesentemActualemExistentiam` is inhabited only at
  `mind2W` (not a `Mens`) — so `witness_529`'s first limb is non-vacuous
  universe-wide but not over the premise's sort (its `∀ x` is inhabited at
  `x = thingW`); `contrariusAmoriIntellectuali` and
  `potestTollereAmoremIntellectualem` are inhabited only at
  `(mind2W, godW, affW1)` and `(mind2W, godW, affW2)` (`mind2W` is not a
  `Mens`) — so `witness_537`'s two universal negations hold because the
  graphs are uninhabited at the premise's sort (they are inhabited
  elsewhere, hence not empty graphs). Over the premise's sort:
  `witness_529`'s second limb (`m = mindW`), `witness_530` (antecedent
  and both limbs inhabited at `mindW`/`godW`), `witness_531` (`eternal
  mindW` inhabited after the widening), `witness_532` (both limbs),
  `witness_533`/`witness_536` (`amorDeiIntellectualis mindW godW`
  inhabited), `witness_534` (`passionibusObnoxius mindW` inhabited after
  the widening, `duranteCorpore mindW` unchanged), `witness_535`
  (`godW`), `witness_538` (antecedent and both limbs).

  Diagonal / coarse instances (itemised): `witness_512` fires with all
  three image slots at `thingW` (`faciliusImaginiJungitur thingW thingW
  thingW`); `witness_515` uses the reflexive
  `clareEtDistincteIntelligit mindW mindW`. Both disclosed in the
  witness docstrings and cm5 rows as well. **No diagonal or reflexive
  instance in P5p19–P5p28** (itemised for completeness): the idea/essence
  slots are distinct elements — `ideaOf trueW bodyW`,
  `pertinetEssentiae trueW mindW`, `subSpecieAeternitatis trueW bodyW` —
  and the other new witness theorems fire at `mindW` with no self-pair.
  **No diagonal or reflexive instance in P5p29–P5p38** (itemised): the
  pairs are `(mindW, godW)` (distinct constructors),
  `(mind2W, godW, affW1/affW2)` (distinct) and `(mindW, thingW)`
  (distinct); the God argument is always `godW`, never `mindW`.

  Non-vacuity outside the premise's sort (itemised, P5p39–P5p42):
  `scitMentemAeternamEsse`, `beatitudoEstVirtutisPraemium` and
  `gaudetBeatitudineQuiaLibidinesCoercet` are inhabited only at `mind2W`
  (not a `Mens`) — so the two negated limbs of `witness_542` and the
  antecedent of `witness_541` are non-vacuous over the premise's sort
  only in the sense that the negated fields are inhabited elsewhere, not
  at a `Mens`; `corpusAdPlurimaAptumHabet` is `(mindW, bodyW)`,
  `maximaParsMentisEstAeterna` / `pietatemEtReligionem…PrimaHabet` /
  `beatitudoEstIpsaVirtus` / `potestasLibidinesCoercendiExBeatitudineOritur`
  at `mindW`, and the four P5p40 fields at `thingW` (over the premise's
  sort: `thingW` is the arbitrary `x`, no `Mens` premise).

  Diagonal / coarse instances (itemised, P5p39–P5p42): none — the pairs
  are `(mindW, bodyW)` (distinct constructors), `mindW` alone,
  `(mindW, godW)` (distinct) and `thingW` alone; no self-pair.

  Theorems registered (kind `model`, Pars V): `witness_501`–`witness_542`
  and `pars5AxiomsInhabited`.
-/
import Ethica.Pars5.Propositions

namespace Ethica.Pars5.Models.Witness

open Ethica.Pars1 Ethica.Pars2 Ethica.Pars3 Ethica.Pars4 Ethica.Pars5
open EthicaWorld Pars2World Pars3World Pars4World Pars5World

/-! ## The sixteen-element world -/

/-- The witness universe: `godW` (the substance), `mindW` (the human
    mind/person), `bodyW` (its body / the other singular thing in the
    axiom cycle), `thingW`, `changeW` (a change), `goodW`, `badW`,
    `falseW` / `trueW` (ideas), `posW` / `badPosW` (positive contents),
    `affW1` / `affW2` (two affects/emotions), `cupW` (a desire, for
    `Finis`/`Cupiditas`), `essW` (man's actual essence / conatus /
    power) and `mind2W` (a second person, the P4p32 passion witness). -/
inductive P5w
  | godW | mindW | bodyW | thingW | changeW | goodW | badW
  | falseW | trueW | posW | badPosW | affW1 | affW2 | cupW | essW | mind2W
  deriving DecidableEq

/-! ## Distinctness plumbing (kernel-checked constructor injection) -/

def mindW_ne_god : P5w.mindW ≠ P5w.godW := fun h => P5w.noConfusion h
def bodyW_ne_god : P5w.bodyW ≠ P5w.godW := fun h => P5w.noConfusion h
def bodyW_ne_mindW : P5w.bodyW ≠ P5w.mindW := fun h => P5w.noConfusion h
def affW1_ne_affW2 : P5w.affW1 ≠ P5w.affW2 := fun h => P5w.noConfusion h
def changeW_ne_affW2 : P5w.changeW ≠ P5w.affW2 := fun h => P5w.noConfusion h
def posW_ne_badPosW : P5w.posW ≠ P5w.badPosW := fun h => P5w.noConfusion h
def thingW_ne_god : P5w.thingW ≠ P5w.godW := fun h => P5w.noConfusion h
def thingW_ne_cupW : P5w.thingW ≠ P5w.cupW := fun h => P5w.noConfusion h
def affW2_ne_falseW : P5w.affW2 ≠ P5w.falseW := fun h => P5w.noConfusion h
def goodW_ne_mindW : P5w.goodW ≠ P5w.mindW := fun h => P5w.noConfusion h
def goodW_ne_thingW : P5w.goodW ≠ P5w.thingW := fun h => P5w.noConfusion h
def thingW_ne_mindW : P5w.thingW ≠ P5w.mindW := fun h => P5w.noConfusion h
def mind2W_ne_mindW : P5w.mind2W ≠ P5w.mindW := fun h => P5w.noConfusion h
def mind2W_ne_god : P5w.mind2W ≠ P5w.godW := fun h => P5w.noConfusion h
def goodW_ne_badW : P5w.goodW ≠ P5w.badW := fun h => P5w.noConfusion h
def mindW_ne_badW : P5w.mindW ≠ P5w.badW := fun h => P5w.noConfusion h
def goodW_ne_mind2W : P5w.goodW ≠ P5w.mind2W := fun h => P5w.noConfusion h
def mindW_ne_mind2W : P5w.mindW ≠ P5w.mind2W := fun h => P5w.noConfusion h

/-! ## The base layer (`EthicaWorld`) -/

/-- The base `EthicaWorld` on `P5w`; mirrors the other witnesses (only
    `godW` is in itself / free / eternal). -/
instance ethicaWorldP5 : EthicaWorld P5w where
  inItself a                    := a = P5w.godW
  perSeConceived a              := a = P5w.godW
  involvesExistence a           := a = P5w.godW
  natureRequiresExistence a     := a = P5w.godW
  inAnother a                   := a ≠ P5w.godW
  conceivedThroughAnother a     := a ≠ P5w.godW
  limitedBy _ _                 := False
  intellectPerceivesAsEssence _ a := a = P5w.godW
  absolutelyInfinite a          := a = P5w.godW
  expressesEternalEssence _     := True
  exprimit _ _                  := False
  freelyExistent a              := a = P5w.godW
  constrained a                 := a ≠ P5w.godW
  eternal a                     := a = P5w.godW ∨ a = P5w.trueW ∨ a = P5w.mindW
  objContinetur _ _             := False
  refertur _ _                  := False

/-! ## The Pars II layer -/

/-- `Pars2World` on `P5w`: `Mens`/`Homo` at `mindW`, `Corpus` at
    `bodyW`; `Affectus` at `affW1`/`affW2`; `Vera` at `trueW`; `Idea`
    at the two ideas; `Amor` at `(mindW, thingW)` and `Odium` at
    `(mindW, badW)` (widened for the P4p44/P4p45 witnesses — see the
    P4p36–P4p45 paragraph); the other Pars III fields `False`. -/
instance pars2WorldP5 : Pars2World P5w where
  -- GAP-67: the Part II closing block's five vocabulary fields — read
  -- `False` in this world (not inhabited here; width unchanged).
  confusa _ := False
  Falsa _ := False
  formaFalsitatis _ := False
  cognitioDurationis _ _ := False
  distinguitVerumAFalso _ := False
  toEthicaWorld            := ethicaWorldP5
  Cogitatio _              := True
  Extensio _               := True
  Corpus a                 := a = P5w.bodyW
  pertinetEssentiae i m    := i = P5w.trueW ∧ m = P5w.mindW
  Idea a                   := a = P5w.falseW ∨ a = P5w.trueW
  ideaOf i x               := i = P5w.trueW ∧ x = P5w.bodyW
  intrinsecasVeraeIdeae _  := False
  Vera a                   := a = P5w.trueW ∨ a = P5w.affW1
  duratioIndefinita _      := False
  Perfectio _              := False
  ResSingularis a          := a ≠ P5w.godW
  Homo a                   := a = P5w.mindW
  ModusCogitandi _         := False
  Affectus a               := a = P5w.affW1 ∨ a = P5w.affW2 ∨ a = P5w.falseW ∨
    a = P5w.cupW ∨ a = P5w.thingW
  inEodemIndividuo _ _     := False
  afficitur _ _            := False
  percipitur _             := False
  Mens a                   := a = P5w.mindW
  CorpusHumanum b          := b = P5w.bodyW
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
  subSpecieAeternitatis i x := i = P5w.trueW ∧ x = P5w.bodyW
  involvitEssentiamDei _   := False
  cognitioEssentiaeDei _   := False
  Affirmatio _             := False
  Negatio _                := False
  involvitAffirmationem _ _ := False
  aversatur m x            := m = P5w.mindW ∧ x = P5w.badW
  secluditExistentiam _ _          := False
  recordatur m y                   := m = P5w.mindW ∧ y = P5w.thingW
  imaginatur m y                   := m = P5w.mindW ∧
    (y = P5w.thingW ∨ y = P5w.badW)
  -- GAP-66 (P2p14–18, P2p24–27): the six new Pars II vocabulary fields, empty on this world (disclosed).
  aptaAdPluraPercipiendum _ := False
  compositaExPluribusIdeis _ := False
  involvitNaturam _ _ := False
  involvitCognitionemAdequatam _ _ := False
  utPraesensContemplatur _ _ := False
  simulAffectumSemel _ _ _ := False

/-! ## The Pars III layer -/

/-- `Pars3World` on `P5w`: the fields P4p2–P4p6 consume are inhabited
    with the narrow graphs listed below; everything else is `False`. -/
instance pars3WorldP5 : Pars3World P5w where
  toPars2World := pars2WorldP5
  CausaAdequata _ _                := False
  CausaInadaequata m e             := m = P5w.mindW ∧
    (e = P5w.changeW ∨ e = P5w.affW1)
  affectioCorporis x c             := x = P5w.changeW ∧ c = P5w.bodyW
  augetPotentiam _ _               := False
  minuitPotentiam _ _              := False
  transitioAdMajoremPerfectionem a := a = P5w.affW1
  transitioAdMinoremPerfectionem a := a = P5w.affW2
  imaginatioDefixa _               := False
  determinat _ _                   := False
  oriturEx k i                     := (k = P5w.cupW ∨ k = P5w.thingW) ∧
    (i = P5w.affW1 ∨ i = P5w.affW2)
  essentiaDeterminataAdAgendum x h := (x = P5w.cupW ∨ x = P5w.thingW) ∧ h = P5w.mindW
  destruit e x                     := x ≠ P5w.godW ∧
    e = (if x = P5w.mindW then P5w.bodyW else P5w.mindW)
  causaExterna _ _                 := False
  inEodemSubjecto a b              := (a = P5w.affW1 ∧ b = P5w.affW2) ∨
    (a = P5w.affW2 ∧ b = P5w.affW1)
  conatus c x                      := c = P5w.essW ∧ x = P5w.mindW
  estActualisEssentia e h          := e = P5w.essW ∧ h = P5w.mindW
  tempusFinitumInvolvit _          := False
  conscius _ c                     := c = P5w.affW1
  conatusAdImaginandum _ _         := False
  conatusAdRecordandum _ _         := False
  simulAffecta _ _ _               := False
  afficiturMente m a               := m = P5w.mindW ∧
    (a = P5w.affW1 ∨ a = P5w.affW2)
  causaPerAccidens _ _             := False
  causaPerSe _ _                   := False
  similis y m                      := y = P5w.thingW ∧ m = P5w.mindW
  Amor m x                         := (m = P5w.mindW ∧
    (x = P5w.thingW ∨ x = P5w.mindW ∨ x = P5w.badW ∨ x = P5w.godW))
  Odium m x                        := (m = P5w.mindW ∧ x = P5w.badW) ∨
    (m = P5w.mind2W ∧ x = P5w.mindW)
  imagoRei i x                     := i = P5w.thingW ∧ x = P5w.thingW
  junctaImaginiTemporis i          := i = P5w.thingW
  affectusExImagine m a i          := m = P5w.mindW ∧
    (a = P5w.affW1 ∨ a = P5w.affW2) ∧ i = P5w.thingW
  idemImagoEtConstitutio _ _       := False
  ponitExistentiam _ _             := False
  imaginaturAlterumAffectum _ _ _  := False
  causaExternaAffectus x p         := (p = P5w.affW1 ∨ p = P5w.affW2) ∧ x = P5w.bodyW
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
  imaginatioParumTangens _         := False
  imaginaturInesse _ _ _           := False
  inconstans a                     := a = P5w.affW1 ∨ a = P5w.affW2
  dubitatDeEventu m x              := m = P5w.mindW ∧ x = P5w.thingW
  causaDubitandiSublata _ _        := False
  imagoReiPraeteritae _            := False
  praeterSpemEvenit _              := False
  Malum e                          := e = P5w.badW
  evenit e y                       := e = P5w.badW ∧ y = P5w.thingW
  benefecit x y                    := x = P5w.thingW ∧ y = P5w.bodyW
  malefecit _ _                    := False
  plusJustoSentit m x              := m = P5w.mindW ∧
    (x = P5w.mindW ∨ x = P5w.badW)
  minusJustoSentit m x             := m = P5w.mindW ∧ x = P5w.badW
  contristaturExAlteriusFelicitate _ _ := False
  gaudetExAlteriusMalo _ _         := False
  gaudetExAlteriusBono _ _         := False
  contristaturExAlteriusMalo _ _   := False
  contemplaturSeSuamquePotentiam m := m = P5w.mindW
  contemplaturSuamImpotentiam m    := m = P5w.mindW
  creditFecisseLiberoDecreto m f   := m = P5w.mindW ∧ f = P5w.thingW
  imaginaturLaudari m x            := m = P5w.mindW ∧ x = P5w.thingW
  imaginaturVituperari _ _         := False
  cupit m x                        := m = P5w.mindW ∧
    (x = P5w.goodW ∨ x = P5w.thingW)
  cupitPotiri _ _                  := False
  memoriaFovet _ _ _               := False
  memoriaCoercet _ _               := False
  conatusAdBenefaciendum _ _       := False
  miseret _ _                      := False
  conatusAdMalumInferendum _ _     := False
  metuit _ _                       := False
  conatusAdVitandumMalum _ _       := False
  cumPericuloQuodAequalesMetuunt _ _ := False
  coerceturTimorePericuliQuodAequalesAudent _ _ := False
  coerceturAdmiratione _ _         := False
  conatusAdFaciendum _ _           := False
  conatusAdOmittendum _ _          := False
  placetHominibus _                := False
  displicetHominibus _             := False
  immoderata _                     := False
  convivium _                      := False
  potatio _                        := False
  divitiae _                       := False
  commixtioCorporum _              := False
  ideaConfusa _                    := False
  affirmatVimExistendi _ _         := False
  determinatAdHocPotiusQuamAdIllud _ _ := False

/-! ## The Pars IV layer -/

/-- `Pars4World` on `P5w`: every new field is a narrow graph; the
    definitional fields are inhabited at the elements used by
    `pars4DefinitionsInhabited`, and the proposition fields at the
    elements used by `witness_41`–`witness_46`. -/
instance pars4WorldP5 : Pars4World P5w where
  toPars3World := pars3WorldP5
  certoScimusUtile a              := a = P5w.goodW ∨ a = P5w.mindW
  certoScimusImpedireQuominusBonumCompotes a := a = P5w.badW
  necessarioPonitExistentiam _ _  := False
  necessarioSecluditExistentiam _ _ := False
  causaDeterminataAdProduci _ _   := False
  nescimusAnCausaDeterminata _ _  := True
  diversumTrahunt a b             := a = P5w.affW1 ∧ b = P5w.affW2
  ejusdemGeneris a b              := a = P5w.affW1 ∧ b = P5w.affW2
  affectusErgaRemTemporalem m a x := m = P5w.mindW ∧ a = P5w.affW1 ∧
    x = P5w.thingW
  potestasEfficiendiPerLegesSuaeNaturae a := a = P5w.essW
  ideaFalsa a                     := a = P5w.falseW ∨ a = P5w.affW1 ∨ a = P5w.affW2 ∨
    a = P5w.cupW ∨ a = P5w.thingW
  positivumIdeae i p              := (i = P5w.falseW ∨ i = P5w.affW2) ∧ p = P5w.posW
  tolliturPraesentiaVeri p t      := p = P5w.badPosW ∧ t = P5w.trueW
  parsNaturae a                   := a = P5w.mindW
  absqueAliisConcipiNonPotest a   := a = P5w.mindW
  potentior x y                   := (y ≠ P5w.godW ∧
    x = (if y = P5w.mindW then P5w.bodyW else P5w.mindW)) ∨
    (x = P5w.affW1 ∧ y = P5w.affW2) ∨ (x = P5w.cupW ∨ x = P5w.thingW)
  limitataPotentia a              := a = P5w.essW
  infiniteSuperaturPotentiaExternorum a := a = P5w.essW
  mutationemPatitur h c           := h = P5w.mindW ∧ c = P5w.changeW
  intelligiturPerSolamNaturam _ _ := False
  definiturPotentiaNostra p f     := p = P5w.affW2 ∧ f = P5w.essW
  definiturPotentiaCausaeExternae p x := (p = P5w.affW1 ∨ p = P5w.affW2) ∧ x = P5w.bodyW
  superatReliquasActiones p m     := p = P5w.affW1 ∧ m = P5w.mindW
  adhaeretPertinaciter p m        := p = P5w.affW1 ∧ m = P5w.mindW
  coerceturPer a b                := a = P5w.affW2 ∧ b = P5w.affW1
  tolliturPer a b                 := a = P5w.affW2 ∧ b = P5w.affW1
  cognitioBoniEtMali c            := c = P5w.affW1
  intensior a b                   := (a = P5w.affW1 ∨ a = P5w.affW2 ∨ a = P5w.falseW ∨
    a = P5w.cupW ∨ a = P5w.thingW) ∧ (b = P5w.affW1 ∨ b = P5w.affW2 ∨
    b = P5w.falseW ∨ b = P5w.cupW ∨ b = P5w.thingW)
  causamInPraesentiAdesseImaginatur m x := m = P5w.mindW ∧ x = P5w.bodyW
  causamNonAdesseImaginatur m x   := m = P5w.mindW ∧ x = P5w.bodyW
  remCitoAffuturamImaginatur m x  := m = P5w.mindW ∧ x = P5w.thingW
  remLongeFuturamImaginatur m x   := m = P5w.mindW ∧ x = P5w.thingW
  remNonDiuPraeteritamImaginatur m x := m = P5w.mindW ∧ x = P5w.thingW
  remDiuPraeteritamImaginatur m x := m = P5w.mindW ∧ x = P5w.thingW
  remUtNecessariamImaginatur m x  := m = P5w.mindW ∧ x = P5w.thingW
  scimusInPraesentiNonExistere x  := x = P5w.thingW
  remPraeteritamImaginatur m x    := m = P5w.mindW ∧ x = P5w.thingW
  affectusErgaRem m a x           := m = P5w.mindW ∧
    (a = P5w.affW1 ∨ a = P5w.affW2) ∧ x = P5w.thingW
  restinguiturPer a b             := (a = P5w.cupW ∨ a = P5w.thingW) ∧
    (b = P5w.cupW ∨ b = P5w.thingW)
  respicitFuturum i               := i = P5w.affW1
  cupiditasPraesentiumSuavium d   := d = P5w.thingW
  faciliusCoercetur c d           := (c = P5w.cupW ∨ c = P5w.thingW) ∧
    d = P5w.thingW
  faciliusRestinguitur c d        := (c = P5w.cupW ∨ c = P5w.thingW) ∧
    d = P5w.thingW
  versaturCirca i x               := i = P5w.affW1 ∧ x = P5w.thingW
  cupiditasPraesentium d          := d = P5w.thingW
  judicatBonum m x                := m = P5w.mindW ∧ x = P5w.goodW
  judicatMalum m x                := m = P5w.mindW ∧ x = P5w.badW
  suumUtileQuaerit m              := m = P5w.mindW
  neglegitSuumUtile m             := m = P5w.mindW
  impotens m                      := m = P5w.mindW
  cupitBeateVivere m              := m = P5w.mindW
  cupitExistere m                 := m = P5w.mindW
  priusConcipiPotest x y          := x = P5w.goodW ∧ y = P5w.badW
  determinaturExIdeisInadaequatis m := m = P5w.mindW
  determinaturExEoQuodIntelligit m  := m = P5w.thingW
  exVirtuteAgit m                   := m = P5w.thingW
  exVirtuteAbsoluteAgit m           := m = P5w.mindW
  exDuctuRationisAgit m             := m = P5w.mindW
  exFundamentoSuumUtileQuaerendi m  := m = P5w.mindW
  alteriusReiCausaConservareConatur m x := m = P5w.goodW ∧ x = P5w.badW
  exRationeConatur x m := x = P5w.thingW ∧ m = P5w.mindW
  intelligit m x := m = P5w.mindW ∧ x = P5w.thingW
  adIntelligendumConducit x := x = P5w.thingW
  judicatUtileSibi m x := m = P5w.mindW ∧ x = P5w.thingW
  rationeUtitur m := m = P5w.mindW
  certoScimusBonumAutMalum x := x = P5w.goodW ∨ x = P5w.badW
  reveraConducitAdIntelligendum x := x = P5w.goodW
  impeditIntelligere x := x = P5w.badW
  summumMentisBonum b := b = P5w.trueW
  deiCognitio c := c = P5w.trueW
  summaMentisVirtus m := m = P5w.mindW
  deumCognoscit m := m = P5w.mindW
  naturaDiversa x m := x = P5w.thingW ∧ m = P5w.mindW
  juvatAgendiPotentiam x m := x = P5w.goodW ∧ m = P5w.mindW
  coercetAgendiPotentiam x m := x = P5w.badW ∧ m = P5w.mindW
  communeHabetCumNatura x m :=
    (x = P5w.goodW ∨ x = P5w.mindW ∨ x = P5w.badW) ∧ m = P5w.mindW
  malumPerCommune x m := x = P5w.badW ∧ m = P5w.bodyW
  contrarius x m :=
    (x = P5w.badW ∧ m = P5w.mindW) ∨
    ((x = P5w.mindW ∨ x = P5w.mind2W) ∧ (m = P5w.mindW ∨ m = P5w.mind2W)) ∨
    (x = P5w.affW1 ∧ m = P5w.affW2)
  naturaConvenit x m :=
    (x = P5w.goodW ∧ m = P5w.mindW) ∨ (x = P5w.mindW ∧ m = P5w.mindW)
  passionibusObnoxius m := m = P5w.mind2W ∨ m = P5w.mindW
  naturaDiscrepat x m :=
    (x = P5w.mindW ∨ x = P5w.mind2W) ∧ (m = P5w.mindW ∨ m = P5w.mind2W)
  affectibusPassionumConflictatur m := m = P5w.mindW ∨ m = P5w.mind2W
  homoVarius m := m = P5w.mindW ∨ m = P5w.mind2W
  homoInconstans m := m = P5w.mindW ∨ m = P5w.mind2W
  summumBonumVirtutemSectantium b := b = P5w.goodW
  aequeGaudetDeSummoBono m b := m = P5w.mindW ∧ b = P5w.goodW
  sectaturVirtutem m := m = P5w.mindW
  cupitBonumAlteri m b n := m = P5w.mindW ∧ (b = P5w.goodW ∨ b = P5w.thingW) ∧ n = P5w.mindW
  disponitCorpusHumanumPluribusModisAffici x := x = P5w.thingW
  aptumRedditCorpusAdCorporaExternaPluribusModisAfficienda x := x = P5w.thingW
  corpusMinusAptumReddit y := y = P5w.badW
  utileHomini x := x = P5w.goodW ∨ x = P5w.thingW
  noxiumHomini y := y = P5w.badW
  conservatMotusQuietisRationem x := x = P5w.goodW
  aliamMotusQuietisRationemInducit y := y = P5w.badW
  conducitAdCommunemSocietatem x := x = P5w.goodW ∨ x = P5w.thingW
  efficitUtHominesConcorditerVivant x := x = P5w.goodW
  inducitDiscordiamInCivitatem y := y = P5w.badW
  directeBona a := a = P5w.affW1
  directeMala a := a = P5w.affW2
  Hilaritas h := h = P5w.goodW
  Melancholia m := m = P5w.badW
  excessumHabet a := a = P5w.badW ∨ a = P5w.cupW ∨ a = P5w.thingW
  Titillatio ti := ti = P5w.badW
  Dolor d := d = P5w.goodW
  excessumHabetAmor m x := m = P5w.mindW ∧
    (x = P5w.thingW ∨ x = P5w.mindW ∨ x = P5w.badW)
  bonumEstOdium m x := m = P5w.mindW ∧ x = P5w.goodW
  conaturDestruere m x := (m = P5w.mindW ∧ x = P5w.badW) ∨
    (m = P5w.mind2W ∧ x = P5w.mindW)
  compensatOdiumAmore m x := m = P5w.mindW ∧ x = P5w.mind2W
  perSeBonus a := a = P5w.goodW
  perSeMala a := a = P5w.affW2
  malumEstExistimatio m x := m = P5w.mindW ∧
    (x = P5w.mindW ∨ x = P5w.badW)
  malumEstDespectus m x := m = P5w.mindW ∧ x = P5w.badW
  favorRationiRepugnat m x := m = P5w.mind2W ∧ x = P5w.thingW
  favorCumRationeConvenit m x := m = P5w.mindW ∧ x = P5w.thingW
  favorExRationeOritur m x := m = P5w.mindW ∧ x = P5w.thingW
  exRationeOritur a := a = P5w.affW1
  summaAcquiescentia a := a = P5w.affW1
  virtusEst a := a = P5w.cupW
  inutilis a := a = P5w.affW2
  maximaSuiIgnorantia m := m = P5w.mindW
  maximamAnimiImpotentiamIndicat m := m = P5w.mindW
  parasitorumSeuAdulatorumPraesentiamAmat m := m = P5w.mindW
  generosorumPraesentiamOdit m := m = P5w.mindW
  gloriaRationiRepugnat a := a = P5w.goodW
  cupiditasExRatione c := c = P5w.affW1
  exAffectuPassionisDeterminatur m a := m = P5w.mindW ∧ a = P5w.thingW
  rationeDeterminariPotest m a := m = P5w.mindW ∧ a = P5w.thingW
  adUnamVelAliquotNecOmnesPartesRefertur a := a = P5w.affW1
  rationemUtilitatisTotiusHominisHabet a := a = P5w.goodW
  exRationisDictamineConcipit m x := m = P5w.mindW ∧ x = P5w.thingW
  aequeAfficiturDeReFuturaPraeteritaPraesenti m x := m = P5w.mindW ∧ x = P5w.thingW
  metuDucitur m := m = P5w.mind2W
  bonumTimoreMaliAgit m := m = P5w.mind2W
  cognitioMali c := c = P5w.affW2
  inadaequataCognitio c := c = P5w.affW2
  majusBonum x y := x = P5w.goodW ∧ y = P5w.mindW
  minusMalum x y := x = P5w.badW ∧ y = P5w.badW
  exRationisDuctuSequitur m x := m = P5w.mindW ∧ (x = P5w.goodW ∨ x = P5w.badW)
  bonumFuturumMajusQuamPraesens x y := x = P5w.goodW ∧ y = P5w.mindW
  malumPraesensMinusQuamFuturum x y := x = P5w.badW ∧ y = P5w.badW
  deNullaReMinusQuamDeMorteCogitat m := m = P5w.mindW
  sapientiaNonMortisSedVitaeMeditatioEst m := m = P5w.mindW
  liberNascitur m := m = P5w.mindW
  nullumBoniEtMaliConceptumFormat m := m = P5w.mindW
  aequeMagnaVirtusInDeclinandisSuperandisPericulis m := m = P5w.mindW
  vivitInterIgnaros m := m = P5w.mindW
  beneficiaIgnarorumDeclinareStudet m := m = P5w.mindW
  gratissimusErgaInvicem m n := m = P5w.mindW ∧ n = P5w.mindW
  doloMaloAgit m := m = P5w.mind2W
  cumFideAgit m := m = P5w.mindW
  magisLiberInCivitateQuamInSolitudine m := m = P5w.mindW

/-! ## The stated axiom on `P5w` (a finite 2-cycle witness) -/

/-! ## The Pars V layer -/

instance pars5WorldP5 : Pars5World P5w where
  toPars4World := pars4WorldP5
  ordoEtConnexioIdearumInMente m := m = P5w.mindW
  ordoEtConnexioAffectionumCorporis b := b = P5w.bodyW
  causaeExternaeCogitatio m c := m = P5w.mindW ∧ c = P5w.thingW
  affectusAliisCogitationibusJunctus a i :=
    (a = P5w.affW1 ∨ a = P5w.affW2) ∧ i = P5w.thingW
  animiFluctuatio m := m = P5w.mind2W
  claramDistinctamIdeamFormat m a :=
    m = P5w.mindW ∧ (a = P5w.affW1 ∨ a = P5w.affW2)
  desinitEssePassio m a := m = P5w.mindW ∧ a = P5w.affW1
  clarumDistinctumConceptumFormat m x := m = P5w.mindW ∧ x = P5w.changeW
  simpliciterImaginatur m x := m = P5w.mindW ∧ x = P5w.thingW
  maximusAffectus a := a = P5w.affW1 ∨ a = P5w.affW2
  omnesResUtNecessariasIntelligit m := m = P5w.mindW
  majoremInAffectusPotentiamHabet m := m = P5w.mindW
  minusAbAffectibusPatitur m := m = P5w.mindW
  utAbsentemContemplatur m x := m = P5w.mindW ∧ x = P5w.thingW
  idemSemperManet a := a = P5w.affW1
  aCausisExternisNonFovetur b := b = P5w.affW1 ∨ b = P5w.affW2
  pluribusCausisSimulConcurrentibusExcitatur a := a = P5w.affW1
  paucioribusCausisExcitatur b := b = P5w.affW2
  actio a := a = P5w.affW1 ∨ a = P5w.affW2
  mutatioFieri a := a = P5w.affW1
  desinuntContrariaeEsse a b := a = P5w.affW1 ∧ b = P5w.affW2
  effectus e c := e = P5w.bodyW ∧ c = P5w.thingW
  essentiaPerCausaeEssentiamExplicatur e c := e = P5w.bodyW ∧ c = P5w.thingW
  effectusPotentiaDefiniturPotentiaCausae e c := e = P5w.bodyW ∧ c = P5w.thingW
  adPluresDiversasCausasRefertur a := a = P5w.affW1
  adUnamSolamVelPaucioresCausasRefertur b := b = P5w.affW2
  causasCumAffectuSimulContemplatur m a := m = P5w.mindW ∧ a = P5w.affW1
  minusNoxius a b := a = P5w.affW1 ∧ b = P5w.affW2
  minusPatiturPerAffectum m a b :=
    m = P5w.mindW ∧ a = P5w.affW1 ∧ b = P5w.affW2
  minusAfficiturErgaUnamquamqueCausam m a b :=
    m = P5w.mindW ∧ a = P5w.affW1 ∧ b = P5w.affW2
  affectibusNaturaeContrariisNonConflictatur m := m = P5w.mindW
  potestatemHabetOrdinandiAffectionesCorporisSecundumIntellectum m :=
    m = P5w.mindW
  adPluresResRefertur i := i = P5w.affW1
  adPaucioresResRefertur j := j = P5w.affW2
  frequentiorSeuSaepiusViget i j := i = P5w.affW1 ∧ j = P5w.affW2
  mentemMagisOccupat m i j :=
    m = P5w.mindW ∧ i = P5w.affW1 ∧ j = P5w.affW2
  clareEtDistincteIntelligit m x :=
    m = P5w.mindW ∧ (x = P5w.thingW ∨ x = P5w.mindW)
  faciliusImaginiJungitur i j k :=
    i = P5w.thingW ∧ j = P5w.thingW ∧ k = P5w.thingW
  pluribusAliisImaginibusJuncta i := i = P5w.affW1
  paucioribusAliisImaginibusJuncta j := j = P5w.affW2
  potestOmnesAffectionesAdDeiIdeamReferre m := m = P5w.mindW
  eoMagisDeumAmatQuoMagisSeSuosqueAffectusIntelligit m g :=
    m = P5w.mindW ∧ g = P5w.godW
  amorErgaDeumJunctusOmnibusCorporisAffectionibus m g :=
    m = P5w.mindW ∧ g = P5w.godW
  amorErgaDeumAbOmnibusCorporisAffectionibusFovetur m g :=
    m = P5w.mindW ∧ g = P5w.godW
  amorErgaDeumMentemMaximeOccupat m g := m = P5w.mindW ∧ g = P5w.godW
  expersPassionum g := g = P5w.godW
  nulloLaetitiaeAutTristitiaeAffectuAfficitur g := g = P5w.godW
  ideaDeiInNobisAdequata m := m = P5w.mindW
  conaturUtDeusIpsumContraAmet m g := m = P5w.mind2W ∧ g = P5w.godW
  inquinaturInvidia m g := m = P5w.mindW ∧ g = P5w.badW
  inquinaturZelotypia m g := m = P5w.mindW ∧ g = P5w.badW
  eoMagisFoveturQuoPluresHominesEodemAmorisVinculoCumDeoJunctosImaginatur m g :=
    m = P5w.mindW ∧ g = P5w.godW
  duranteCorpore m := m = P5w.mindW
  mensCumCorporeAbsoluteDestruiPotest m := m = P5w.mind2W
  quoMagisResSingularesIntelligitEoMagisDeumIntelligit m := m = P5w.mindW
  summusMentisConatusSummaVirtusEstResTertioCognitionisGenereIntelligere m :=
    m = P5w.mindW
  aptiorAdResTertioCognitionisGenereIntelligendum m := m = P5w.mindW
  quoAptiorEoMagisCupitResTertioCognitionisGenereIntelligere m := m = P5w.mindW
  exTertioCognitionisGenereOriturSummaMentisAcquiescentia m := m = P5w.mindW
  conatusSeuCupiditasCognoscendiResTertioCognitionisGenere m := m = P5w.mindW
  cupiditasCognoscendiTertioGenereExPrimoOritur m := m = P5w.mind2W
  cupiditasCognoscendiTertioGenereExSecundoOritur m := m = P5w.mindW
  intelligitSubSpecieAeternitatis m x := m = P5w.mindW ∧ x = P5w.thingW
  concipitCorporisPraesentemActualemExistentiam m := m = P5w.mind2W
  concipitCorporisEssentiamSubSpecieAeternitatis m := m = P5w.mindW
  cognoscitSeEtCorpusSubSpecieAeternitatis m := m = P5w.mindW
  scitSeInDeoEsseEtPerDeumConcipi m g := m = P5w.mindW ∧ g = P5w.godW
  tertiumCognitionisGenusPendetAMenteUtAFormaliCausa m := m = P5w.mindW
  delectaturTertioCognitionisGenere m := m = P5w.mindW
  concomitanteIdeaDeiTanquamCausa m := m = P5w.mindW
  amorDeiIntellectualis m g := m = P5w.mindW ∧ g = P5w.godW
  amorDeiIntellectualisEstAeternus m g := m = P5w.mindW ∧ g = P5w.godW
  deusSeIpsumAmatAmoreIntellectualiInfinito g := g = P5w.godW
  amorMentisErgaDeumEstIpseDeiAmorQuoDeusSeIpsumAmat m g :=
    m = P5w.mindW ∧ g = P5w.godW
  amorMentisErgaDeumParsEstInfinitiAmorisQuoDeusSeIpsumAmat m g :=
    m = P5w.mindW ∧ g = P5w.godW
  contrariusAmoriIntellectuali m g x :=
    m = P5w.mind2W ∧ g = P5w.godW ∧ x = P5w.affW1
  potestTollereAmoremIntellectualem m g x :=
    m = P5w.mind2W ∧ g = P5w.godW ∧ x = P5w.affW2
  quoPluresResSecundoEtTertioGenereIntelligit m := m = P5w.mindW
  minusPatiturAbAffectibusMalis m := m = P5w.mindW
  mortemMinusTimet m := m = P5w.mindW
  corpusAdPlurimaAptumHabet m b := m = P5w.mindW ∧ b = P5w.bodyW
  maximaParsMentisEstAeterna m := m = P5w.mindW
  plusPerfectionisHabet x := x = P5w.thingW
  magisAgit x := x = P5w.thingW
  minusPatitur x := x = P5w.thingW
  perfectior x := x = P5w.thingW
  scitMentemAeternamEsse m := m = P5w.mind2W
  pietatemEtReligionemEtQuaeAdAnimositatemEtGenerositatemReferunturPrimaHabet m :=
    m = P5w.mindW
  beatitudoEstVirtutisPraemium m := m = P5w.mind2W
  beatitudoEstIpsaVirtus m := m = P5w.mindW
  gaudetBeatitudineQuiaLibidinesCoercet m := m = P5w.mind2W
  potestasLibidinesCoercendiExBeatitudineOritur m := m = P5w.mindW

/-- The two stated Pars V axioms hold on `P5w`. `ax51` is carried by the
    single pair `(affW1, affW2)` (the `inEodemSubjecto` graph); `ax52`
    by `(bodyW, thingW)`. Disclosed: finite/narrow graphs, a
    satisfiability witness only (no order/measure added). -/
instance pars5AxiomsP5 : Pars5Axioms P5w where
  ax51_duaeContrariaeActionesInEodemSubjecto a b ha hb hind hcon := by
    rcases hind with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact ⟨Or.inl rfl, rfl, rfl⟩
    · exfalso
      rcases hcon with ⟨h1, _⟩ | ⟨h1, _⟩ | ⟨h1, _⟩
      · exact P5w.noConfusion h1
      · rcases h1 with h1 | h1 <;> exact P5w.noConfusion h1
      · exact P5w.noConfusion h1
  ax52_effectusPotentiaDefiniturPotentiaCausae e c he hx := by
    rcases he with ⟨rfl, rfl⟩
    exact ⟨rfl, rfl⟩

/-! ## Witness theorems (all forty-two propositions fire non-vacuously) -/

/-- `godW` satisfies `IsGod` on `P5w` (the base-layer `inItself`/
    `perSeConceived`/`absolutelyInfinite` graphs put only `godW` in). -/
theorem godW_isGod : IsGod P5w.godW :=
  ⟨⟨rfl, rfl⟩, rfl, ⟨P5w.godW, ⟨rfl, rfl⟩, rfl⟩, fun _ _ => trivial⟩

/-- **P5p1 fires on `P5w`**: mind `mindW`, body `bodyW`, both order
    predicates inhabited; the biconditional holds with both directions
    discharged by the bridges. -/
theorem witness_501 :
    ordoEtConnexioIdearumInMente P5w.mindW ↔
      ordoEtConnexioAffectionumCorporis P5w.bodyW :=
  prop_501_ordoEtConnexioAdAmussim P5w.mindW P5w.bodyW rfl rfl
    (fun m' b' hm _ _ => by show m' = P5w.mindW; exact hm)
    (fun m' b' _ hb _ => by show b' = P5w.bodyW; exact hb)

/-- **P5p2 fires on `P5w`**: joy `affW1`, sadness `affW2`, the external
    cause `goodW` (where `causaeExternaeCogitatio` is false, so the
    thought is "removed"), both affects joined to `thingW`. The
    conclusion `¬ Amor mindW goodW ∧ ¬ Odium mindW goodW ∧ ¬ animiFluctuatio
    mindW` holds; `animiFluctuatio` is inhabited at `mind2W` (non-vacuous
    universe-wide) — NOTE `mind2W` is NOT a `Mens` (`Mens a := a = mindW`),
    so the non-vacuity is not over the mind domain: no mind is fluctuating
    in `P5w`. -/
theorem witness_502 :
    ¬ Amor P5w.mindW P5w.goodW ∧ ¬ Odium P5w.mindW P5w.goodW ∧
      ¬ animiFluctuatio P5w.mindW :=
  prop_502_amorOdiumErgaCausamExternamDestruitur P5w.mindW P5w.goodW
    P5w.affW1 P5w.affW2 P5w.thingW rfl rfl rfl
    (fun h => goodW_ne_thingW h.2)
    ⟨Or.inl rfl, rfl⟩ ⟨Or.inr rfl, rfl⟩
    (fun m' l' i' hmens _ _ _hjun => by
      show ¬ Amor m' P5w.goodW
      intro hamor
      have hm' : m' = P5w.mindW := hmens
      subst hm'
      rcases hamor with ⟨_, hx | hx | hx | hx⟩
      · exact goodW_ne_thingW hx
      · exact goodW_ne_mindW hx
      · exact goodW_ne_badW hx
      · exact P5w.noConfusion hx)
    (fun m' t' i' hmens _ _ _hjun => by
      show ¬ Odium m' P5w.goodW
      intro hod
      have hm' : m' = P5w.mindW := hmens
      subst hm'
      rcases hod with ⟨_, hx⟩ | ⟨hx, _⟩
      · exact goodW_ne_badW hx
      · exact mindW_ne_mind2W hx)
    (fun m' hmens _ => by
      have hm' : m' = P5w.mindW := hmens
      subst hm'
      intro hf
      exact mindW_ne_mind2W hf)

/-- **P5p3 fires on `P5w`**: the affect `affW1` is a passion of `mindW`
    (`Passio mindW affW1` inhabited through the D3-EXPLICATIO fields),
    the clear and distinct idea is formed, and the conclusion
    `desinitEssePassio mindW affW1` holds. -/
theorem witness_503 :
    desinitEssePassio P5w.mindW P5w.affW1 :=
  prop_503_affectusPassioDesinitEssePassio P5w.mindW P5w.affW1 rfl
    ⟨Or.inl rfl, rfl, Or.inr rfl⟩ ⟨rfl, Or.inl rfl⟩
    (fun m' a' hmens hpass hfmt => by
      rcases hfmt with ⟨hm', ha'⟩
      subst m'
      rcases ha' with rfl | rfl
      · exact ⟨rfl, rfl⟩
      · exfalso
        have hc := hpass.2.2
        rcases hc with hc | hc
        · exact changeW_ne_affW2 hc.symm
        · exact affW1_ne_affW2 hc.symm)

/-- **P5p4 fires on `P5w`**: the body-affection `changeW` of `bodyW`
    (`affectioCorporis changeW bodyW` is the new graph) and the concept
    `clarumDistinctumConceptumFormat mindW changeW`. -/
theorem witness_504 :
    clarumDistinctumConceptumFormat P5w.mindW P5w.changeW :=
  prop_504_affectioniCorporisConceptumFormat P5w.mindW P5w.changeW
    P5w.bodyW rfl ⟨rfl, rfl⟩
    (fun m' x' c' hmens haff => by
      rcases haff with ⟨hx, _⟩
      exact ⟨hmens, hx⟩)

/-- **P5p5 fires on `P5w`**: mind `mindW`, `thingW` imagined simply,
    affect `affW1` towards it; `maximusAffectus affW1` holds. -/
theorem witness_505 :
    maximusAffectus P5w.affW1 :=
  prop_505_affectusErgaRemSimpliciterImaginatamMaximus P5w.mindW
    P5w.thingW P5w.affW1 (Or.inl rfl) ⟨rfl, rfl⟩ ⟨rfl, Or.inl rfl, rfl⟩
    (fun _ _ _ _ _ herga => herga.2.1)

/-- **P5p6 fires on `P5w`**: the mind `mindW` understands all things as
    necessary and the two conclusions both hold. -/
theorem witness_506 :
    majoremInAffectusPotentiamHabet P5w.mindW ∧
      minusAbAffectibusPatitur P5w.mindW :=
  prop_506_mensResNecessariasIntelligitPotentiam P5w.mindW rfl rfl
    (fun m' hmens _ => by show m' = P5w.mindW; exact hmens)
    (fun m' hmens _ => by show m' = P5w.mindW; exact hmens)

/-- **P5p7 fires on `P5w`** (CONSUMING Axioma I): reason-affect
    `affW1`, contrary absent-thing affect `affW2`, `contrarius affW1
    affW2` (the added pair) and `inEodemSubjecto affW1 affW2` give the
    axiom's cessation `desinuntContrariaeEsse affW1 affW2`, and the
    bridge yields `intensior affW1 affW2`. -/
theorem witness_507 :
    intensior P5w.affW1 P5w.affW2 :=
  prop_507_affectusExRationePotentior P5w.mindW P5w.thingW P5w.affW1
    P5w.affW2 (Or.inl rfl) (Or.inr (Or.inl rfl)) rfl ⟨rfl, rfl⟩
    ⟨rfl, Or.inr rfl, rfl⟩
    (Or.inr (Or.inr ⟨rfl, rfl⟩))
    (Or.inl ⟨rfl, rfl⟩)
    (Or.inl rfl) (Or.inr rfl)
    (fun a' _ h => h)
    (fun _ _ _ _ _ herga => herga.2.1)
    (fun a' b' _ _ _ _ hdes => by
      rcases hdes with ⟨h1, h2⟩
      subst h1
      subst h2
      exact ⟨Or.inl rfl, Or.inr (Or.inl rfl)⟩)

/-- **P5p8 fires on `P5w`**: `affW1` excited by several simultaneous
    causes, `affW2` by fewer; `intensior affW1 affW2` holds. -/
theorem witness_508 :
    intensior P5w.affW1 P5w.affW2 :=
  prop_508_affectusAPluribusCausisIntensior P5w.affW1 P5w.affW2
    (Or.inl rfl) (Or.inr (Or.inl rfl)) rfl rfl
    (fun a' b' _ _ hp hq => by
      subst hp
      subst hq
      exact ⟨Or.inl rfl, Or.inr (Or.inl rfl)⟩)

/-- **P5p9 fires on `P5w`**: `affW1` referred to several causes and
    contemplated with the mind, `affW2` to one/fewer; all three
    comparisons hold. -/
theorem witness_509 :
    minusNoxius P5w.affW1 P5w.affW2 ∧
      minusPatiturPerAffectum P5w.mindW P5w.affW1 P5w.affW2 ∧
      minusAfficiturErgaUnamquamqueCausam P5w.mindW P5w.affW1 P5w.affW2 :=
  prop_509_affectusAdPluresDiversasCausasMinusNoxius P5w.mindW P5w.affW1
    P5w.affW2 rfl (Or.inl rfl) (Or.inr (Or.inl rfl)) rfl ⟨rfl, rfl⟩ rfl
    (fun _ _ _ _ _ hmult' _ hpauci' => ⟨hmult', hpauci'⟩)
    (fun _ _ _ hm' _ _ hmult' _ hpauci' => ⟨hm', hmult', hpauci'⟩)
    (fun _ _ _ hm' _ _ hmult' _ hpauci' => ⟨hm', hmult', hpauci'⟩)

/-- **P5p10 fires on `P5w`** (CONSUMING `prop_501`): mind `mindW`, not
    conflicted, ordered ideas give the ordered affections and the
    power field. -/
theorem witness_510 :
    potestatemHabetOrdinandiAffectionesCorporisSecundumIntellectum P5w.mindW :=
  prop_510_potestasOrdinandiAffectionesCorporis P5w.mindW P5w.bodyW rfl rfl
    rfl
    (fun m' hmens _ => by show m' = P5w.mindW; exact hmens)
    (fun m' b' hmens _ _ => by show m' = P5w.mindW; exact hmens)
    (fun m' b' _ hb _ => by show b' = P5w.bodyW; exact hb)
    (fun m' b' hmens _ _ => by show m' = P5w.mindW; exact hmens)

/-- **P5p11 fires on `P5w`**: `affW1` referred to more things than
    `affW2`, contemplated with the mind; both conclusions hold. -/
theorem witness_511 :
    frequentiorSeuSaepiusViget P5w.affW1 P5w.affW2 ∧
      mentemMagisOccupat P5w.mindW P5w.affW1 P5w.affW2 :=
  prop_511_imagoAdPluresResFrequentior P5w.mindW P5w.affW1 P5w.affW2 rfl
    rfl rfl ⟨rfl, rfl⟩
    (fun _ _ _ h1 _ h2 => ⟨h1, h2⟩)
    (fun _ _ _ hm h1 _ h2 => ⟨hm, h1, h2⟩)

/-- **P5p12 fires on `P5w`**: the image `thingW` (of `thingW`) joined
    more easily to the clearly-understood image than to the other image
    (all three image slots are `thingW` — a narrow coarse graph). -/
theorem witness_512 :
    faciliusImaginiJungitur P5w.thingW P5w.thingW P5w.thingW :=
  prop_512_imaginesClareCognitisFaciliusJunguntur P5w.mindW P5w.thingW
    P5w.thingW P5w.thingW P5w.thingW P5w.thingW P5w.thingW rfl
    ⟨rfl, rfl⟩ ⟨rfl, rfl⟩ ⟨rfl, rfl⟩ ⟨rfl, Or.inl rfl⟩
    (fun _ _ _ _ _ _ _ _ hi' hj' hk' _ => ⟨hi'.1, hj'.1, hk'.1⟩)

/-- **P5p13 fires on `P5w`**: `affW1` joined to more other images than
    `affW2`, so it is more often vivid. -/
theorem witness_513 :
    frequentiorSeuSaepiusViget P5w.affW1 P5w.affW2 :=
  prop_513_imagoPluribusJunctaSaepiusViget P5w.affW1 P5w.affW2 rfl rfl
    (fun _ _ h1 h2 => ⟨h1, h2⟩)

/-- **P5p14 fires on `P5w`** (CONSUMING `prop_504`): the body-affection
    `changeW` of `bodyW` yields the concept, hence the referral to the
    idea of God. -/
theorem witness_514 :
    potestOmnesAffectionesAdDeiIdeamReferre P5w.mindW :=
  prop_514_mensOmnesAffectionesAdDeiIdeamRefert P5w.mindW P5w.changeW
    P5w.bodyW rfl ⟨rfl, rfl⟩
    (fun m' x' c' hmens haff => by
      rcases haff with ⟨hx, _⟩
      exact ⟨hmens, hx⟩)
    (fun m' _ _ hmens _ _ => by show m' = P5w.mindW; exact hmens)

/-- **P5p15 fires on `P5w`**: `mindW` clearly and distinctly understands
    itself and the affect `thingW`, hence loves `godW` and loves more
    the more it understands. -/
theorem witness_515 :
    Amor P5w.mindW P5w.godW ∧
      eoMagisDeumAmatQuoMagisSeSuosqueAffectusIntelligit P5w.mindW P5w.godW :=
  prop_515_quiSeEtAffectusIntelligitDeumAmat P5w.mindW P5w.godW P5w.thingW
    rfl godW_isGod (Or.inr (Or.inr (Or.inr (Or.inr rfl))))
    ⟨rfl, Or.inr rfl⟩ ⟨rfl, Or.inl rfl⟩
    (fun m' g' _ hmens hg _ _ _ => by
      have hm' : m' = P5w.mindW := hmens
      have hg' : g' = P5w.godW := hg.1.1
      subst hm'
      subst hg'
      exact ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩)
    (fun m' g' _ hmens hg _ _ _ => by
      have hm' : m' = P5w.mindW := hmens
      have hg' : g' = P5w.godW := hg.1.1
      subst hm'
      subst hg'
      exact ⟨rfl, rfl⟩)

/-- **P5p16 fires on `P5w`**: `mindW` loves `godW`, the love is joined
    to and fed by all body affections, so it occupies the mind most. -/
theorem witness_516 :
    amorErgaDeumMentemMaximeOccupat P5w.mindW P5w.godW :=
  prop_516_amorDeiMentemMaximeOccupat P5w.mindW P5w.godW rfl godW_isGod
    ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩ ⟨rfl, rfl⟩ ⟨rfl, rfl⟩
    (fun m' g' hmens hg _ _ _ => by
      have hm' : m' = P5w.mindW := hmens
      have hg' : g' = P5w.godW := hg.1.1
      exact ⟨hm', hg'⟩)

/-- **P5p17 fires on `P5w`**: `godW` is without passions and affected
    by no joy/sadness affect. -/
theorem witness_517 :
    expersPassionum P5w.godW ∧
      nulloLaetitiaeAutTristitiaeAffectuAfficitur P5w.godW :=
  prop_517_deusExpersPassionum P5w.godW godW_isGod
    (fun g' hg => by show g' = P5w.godW; exact hg.1.1)
    (fun g' hg => by show g' = P5w.godW; exact hg.1.1)

/-- **P5p18 fires on `P5w`**: `mindW`'s idea of God is adequate, and
    `Odium mindW godW` is nowhere in the `Odium` graph, so no hatred. -/
theorem witness_518 :
    ¬ Odium P5w.mindW P5w.godW :=
  prop_518_nemoDeumOdioHabere P5w.mindW P5w.godW rfl godW_isGod rfl
    (fun m' g' hmens hg _ => by
      have hm' : m' = P5w.mindW := hmens
      have hg' : g' = P5w.godW := hg.1.1
      subst hm'
      subst hg'
      intro hod
      rcases hod with ⟨_, hx⟩ | ⟨hx, _⟩
      · exact P5w.noConfusion hx
      · exact P5w.noConfusion hx)

/-- **P5p19 fires on `P5w`**: `mindW` loves `godW` (`Amor` pair) and
    `conaturUtDeusIpsumContraAmet` is inhabited only at `(mind2W, godW)` —
    `mind2W` is NOT a `Mens` (`Mens a := a = mindW`), so the negative
    conclusion at `mindW` is non-vacuous universe-wide but the graph
    contains no mind. -/
theorem witness_519 :
    ¬ conaturUtDeusIpsumContraAmet P5w.mindW P5w.godW :=
  prop_519_quiDeumAmatNonConaturUtDeusIpsumContraAmet P5w.mindW P5w.godW rfl godW_isGod
    ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩
    (fun m' g' hm hg _ => by
      intro hc
      have hm' : m' = P5w.mindW := hm
      have hg' : g' = P5w.godW := hg.1.1
      rw [hm', hg'] at hc
      exact mindW_ne_mind2W hc.1)

/-- **P5p20 fires on `P5w`**: `mindW` loves `godW`; the two staining
    fields are inhabited only at `(mindW, badW)` — `badW` is not God (no
    `IsGod`), so the negations at `godW` are non-vacuous only outside the
    premise's sort; the proportional fostering field holds at
    `(mindW, godW)`. -/
theorem witness_520 :
    ¬ inquinaturInvidia P5w.mindW P5w.godW ∧
      ¬ inquinaturZelotypia P5w.mindW P5w.godW ∧
      eoMagisFoveturQuoPluresHominesEodemAmorisVinculoCumDeoJunctosImaginatur P5w.mindW P5w.godW :=
  prop_520_amorDeiNequeInvidiaNequeZelotypiaInquinatur P5w.mindW P5w.godW rfl godW_isGod
    ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩
    (fun m' g' hm hg _ => by
      intro hq
      have hm' : m' = P5w.mindW := hm
      have hg' : g' = P5w.godW := hg.1.1
      rw [hm', hg'] at hq
      exact P5w.noConfusion hq.2)
    (fun m' g' hm hg _ => by
      intro hq
      have hm' : m' = P5w.mindW := hm
      have hg' : g' = P5w.godW := hg.1.1
      rw [hm', hg'] at hq
      exact P5w.noConfusion hq.2)
    (fun m' g' hm hg _ => by
      have hm' : m' = P5w.mindW := hm
      have hg' : g' = P5w.godW := hg.1.1
      exact ⟨hm', hg'⟩)

/-- **P5p21 fires on `P5w`**: both limbs non-vacuous — `imaginatur
    mindW thingW` (existing graph) and `recordatur mindW thingW` (the
    widened Pars III graph) are inhabited, and `duranteCorpore mindW`
    holds. -/
theorem witness_521 :
    (∀ x : P5w, imaginatur P5w.mindW x → duranteCorpore P5w.mindW) ∧
      (∀ y : P5w, recordatur P5w.mindW y → duranteCorpore P5w.mindW) :=
  prop_521_mensNihilImaginaturNecRecordaturNisiDuranteCorpore P5w.mindW rfl
    (fun m' x' hm _ => by show m' = P5w.mindW; exact hm)
    (fun m' y' hm _ => by show m' = P5w.mindW; exact hm)

/-- **P5p22 fires on `P5w`**: the idea `trueW` (Idea) is of `bodyW`
    (`ideaOf` widened), perceives it under the form of eternity
    (`subSpecieAeternitatis` widened) and is in `godW` (`InGod`, via the
    `inAnother` disjunct — `trueW ≠ godW`). -/
theorem witness_522 :
    ∃ i : P5w, Idea i ∧ ideaOf i P5w.bodyW ∧
      subSpecieAeternitatis i P5w.bodyW ∧
      InGod ⟨P5w.godW, godW_isGod⟩ i :=
  prop_522_ideaInDeoEssentiamHumaniCorporisSubAeternitatisSpecieExprimit
    P5w.godW P5w.bodyW godW_isGod rfl
    ⟨P5w.trueW, Or.inr rfl, ⟨rfl, rfl⟩⟩
    (fun i hi hof _ => by
      rcases hof with ⟨hi', _⟩
      subst hi'
      exact ⟨rfl, rfl⟩)
    (fun i hi => by
      rcases hi with rfl | rfl
      · exact Or.inl (fun h => P5w.noConfusion h)
      · exact Or.inl (fun h => P5w.noConfusion h))

/-- **P5p23 fires on `P5w`** (CONSUMING `prop_522`): the idea `trueW`
    belongs to the essence of `mindW` (`pertinetEssentiae` widened) and
    is eternal (`eternal` widened with `trueW`); the destruction field is
    inhabited only at `mind2W` (not a `Mens`), so the negation at `mindW`
    is non-vacuous only outside the premise's sort. -/
theorem witness_523 :
    ¬ mensCumCorporeAbsoluteDestruiPotest P5w.mindW ∧
      ∃ i : P5w, Idea i ∧ pertinetEssentiae i P5w.mindW ∧ eternal i :=
  prop_523_mensCumCorporeAbsoluteNonDestruitur P5w.mindW P5w.godW P5w.bodyW
    rfl godW_isGod rfl
    ⟨P5w.trueW, Or.inr rfl, ⟨rfl, rfl⟩⟩
    (fun i hi hof _ => by
      rcases hof with ⟨hi', _⟩
      subst hi'
      exact ⟨rfl, rfl⟩)
    (fun i hi => by
      rcases hi with rfl | rfl
      · exact Or.inl (fun h => P5w.noConfusion h)
      · exact Or.inl (fun h => P5w.noConfusion h))
    (fun i hi hof _ => by
      rcases hof with ⟨hi', _⟩
      subst hi'
      exact ⟨rfl, rfl⟩)
    (fun i hi hpert => by
      rcases hpert with ⟨hi', _⟩
      subst hi'
      exact Or.inr (Or.inl rfl))
    (fun m' hm => by
      have hm' : m' = P5w.mindW := hm
      show ¬ (m' = P5w.mind2W)
      intro h
      rw [hm'] at h
      exact mindW_ne_mind2W h)

/-- **P5p24 fires on `P5w`**: `mindW` is in the proportional field's
    graph. -/
theorem witness_524 :
    quoMagisResSingularesIntelligitEoMagisDeumIntelligit P5w.mindW :=
  prop_524_quoMagisResSingularesIntelligitEoMagisDeumIntelligit P5w.mindW rfl
    (fun m' hm => by show m' = P5w.mindW; exact hm)

/-- **P5p25 fires on `P5w`** (CONSUMING `prop_524`): the highest-virtue
    field at `mindW`, through the `prop_524` call. -/
theorem witness_525 :
    summusMentisConatusSummaVirtusEstResTertioCognitionisGenereIntelligere P5w.mindW :=
  prop_525_summusMentisConatusSummaVirtusTertioGenereIntelligere P5w.mindW rfl
    (fun m' hm => by show m' = P5w.mindW; exact hm)
    (fun m' hm _ => by show m' = P5w.mindW; exact hm)

/-- **P5p26 fires on `P5w`**: `aptior` at `mindW` is inhabited and the
    proportional desire field holds there. -/
theorem witness_526 :
    quoAptiorEoMagisCupitResTertioCognitionisGenereIntelligere P5w.mindW :=
  prop_526_quoMensAptiorEoMagisCupitTertioGenereIntelligere P5w.mindW rfl rfl
    (fun m' hm _ => by show m' = P5w.mindW; exact hm)

/-- **P5p27 fires on `P5w`** (CONSUMING `prop_525`): the acquiescence
    field at `mindW`, through the `prop_525` call. -/
theorem witness_527 :
    exTertioCognitionisGenereOriturSummaMentisAcquiescentia P5w.mindW :=
  prop_527_exTertioCognitionisGenereOriturSummaMentisAcquiescentia P5w.mindW rfl
    (fun m' hm => by show m' = P5w.mindW; exact hm)
    (fun m' hm _ => by show m' = P5w.mindW; exact hm)
    (fun m' hm _ => by show m' = P5w.mindW; exact hm)

/-- **P5p28 fires on `P5w`**: the striving/desire is inhabited at
    `mindW`, the "from the first" field only at `mind2W` (not a `Mens` —
    so the negation at `mindW` is non-vacuous only outside the premise's
    sort), and the "from the second" field at `mindW`. -/
theorem witness_528 :
    ¬ cupiditasCognoscendiTertioGenereExPrimoOritur P5w.mindW ∧
      cupiditasCognoscendiTertioGenereExSecundoOritur P5w.mindW :=
  prop_528_cupiditasTertioGenereExPrimoNonOriturExSecundoOritur P5w.mindW rfl rfl
    (fun m' hm _ => by
      have hm' : m' = P5w.mindW := hm
      show ¬ (m' = P5w.mind2W)
      intro h
      rw [hm'] at h
      exact mindW_ne_mind2W h)
    (fun m' hm _ => by show m' = P5w.mindW; exact hm)

/-- The two stated Pars V axioms are jointly satisfied on `P5w`
    (`pars5AxiomsP5`), kernel-checked. -/
theorem pars5AxiomsInhabited : Pars5Axioms P5w := inferInstance

/-! ## The P5p29–P5p38 witness theorems (`amor Dei intellectualis` block) -/

/-- **P5p29 fires on `P5w`**: the universal limb fires at `x = thingW` (it is
    non-vacuous) and the second limb holds at `mindW`. `concipitCorporisPraesentemActualemExistentiam`
    is inhabited only at `mind2W` (not a `Mens`) — non-vacuity outside the
    premise's sort, disclosed. -/
theorem witness_529 :
    (∀ x : P5w, intelligitSubSpecieAeternitatis P5w.mindW x →
      ¬ concipitCorporisPraesentemActualemExistentiam P5w.mindW) ∧
      concipitCorporisEssentiamSubSpecieAeternitatis P5w.mindW :=
  prop_529_quidquidMensSubSpecieAeternitatisIntelligitExCorporeEssentia P5w.mindW rfl
    (fun m' x' hm _hx => by
      have hm' : m' = P5w.mindW := hm
      show ¬ (m' = P5w.mind2W)
      intro h
      rw [hm'] at h
      exact mindW_ne_mind2W h)
    (fun m' hm => by show m' = P5w.mindW; exact hm)

/-- **P5p30 fires on `P5w`**: the antecedent
    `cognoscitSeEtCorpusSubSpecieAeternitatis mindW` is inhabited, so the
    conditional is non-vacuous over the premise's sort; both limbs hold
    (`deumCognoscit` and `scitSeInDeoEsseEtPerDeumConcipi mindW godW`). -/
theorem witness_530 :
    cognoscitSeEtCorpusSubSpecieAeternitatis P5w.mindW ∧
      (cognoscitSeEtCorpusSubSpecieAeternitatis P5w.mindW →
        deumCognoscit P5w.mindW ∧
          scitSeInDeoEsseEtPerDeumConcipi P5w.mindW P5w.godW) :=
  ⟨rfl, prop_530_mensSeEtCorpusSubSpecieAeternitatisCognoscitDeumCognoscit
    P5w.mindW P5w.godW rfl godW_isGod
    (fun m' hm _ => by show m' = P5w.mindW; exact hm)
    (fun m' g' hm hg _ => by
      have hm' : m' = P5w.mindW := hm
      have hg' : g' = P5w.godW := hg.1.1
      exact ⟨hm', hg'⟩)⟩

/-- **P5p31 fires on `P5w`**: `eternal mindW` holds (the widening of `eternal`
    with the disjunct `a = mindW`), so the conditional is non-vacuous over the
    premise's sort. -/
theorem witness_531 :
    eternal P5w.mindW ∧
      (eternal P5w.mindW →
        tertiumCognitionisGenusPendetAMenteUtAFormaliCausa P5w.mindW) :=
  ⟨Or.inr (Or.inr rfl),
    prop_531_tertiumCognitionisGenusPendetAMenteUtAFormaliCausa P5w.mindW rfl
      (fun m' hm _ => by show m' = P5w.mindW; exact hm)⟩

/-- **P5p32 fires on `P5w`**: both limbs hold at `mindW`. -/
theorem witness_532 :
    delectaturTertioCognitionisGenere P5w.mindW ∧
      concomitanteIdeaDeiTanquamCausa P5w.mindW :=
  prop_532_quidquidTertioCognitionisGenereIntelligimusDelectamur P5w.mindW rfl
    (fun m' hm => by show m' = P5w.mindW; exact hm)
    (fun m' hm => by show m' = P5w.mindW; exact hm)

/-- **P5p33 fires on `P5w`**: `amorDeiIntellectualis mindW godW` is inhabited
    and its eternity field holds. -/
theorem witness_533 :
    amorDeiIntellectualis P5w.mindW P5w.godW ∧
      amorDeiIntellectualisEstAeternus P5w.mindW P5w.godW :=
  ⟨⟨rfl, rfl⟩, prop_533_amorDeiIntellectualisEstAeternus P5w.mindW P5w.godW
    rfl godW_isGod ⟨rfl, rfl⟩
    (fun _ _ hm _hg _ => ⟨hm, _hg.1.1⟩)⟩

/-- **P5p34 fires on `P5w`**: `passionibusObnoxius mindW` holds (the widening
    of `passionibusObnoxius` with the disjunct `m = mindW`), so the
    conditional is non-vacuous over the premise's sort; `duranteCorpore
    mindW` holds (unchanged from P5p21). -/
theorem witness_534 :
    passionibusObnoxius P5w.mindW ∧
      (passionibusObnoxius P5w.mindW → duranteCorpore P5w.mindW) :=
  ⟨Or.inr rfl, prop_534_mensNonNisiDuranteCorporePassionibusObnoxia P5w.mindW rfl
    (fun m' hm _ => by show m' = P5w.mindW; exact hm)⟩

/-- **P5p35 fires on `P5w`**: God's infinite intellectual love of himself holds
    at `godW`. -/
theorem witness_535 :
    deusSeIpsumAmatAmoreIntellectualiInfinito P5w.godW :=
  prop_535_deusSeIpsumAmatAmoreIntellectualiInfinito P5w.godW godW_isGod
    (fun g' hg => by show g' = P5w.godW; exact hg.1.1)

/-- **P5p36 fires on `P5w`**: CONSUMING `prop_535`; both limbs hold at
    `(mindW, godW)`. -/
theorem witness_536 :
    amorMentisErgaDeumEstIpseDeiAmorQuoDeusSeIpsumAmat P5w.mindW P5w.godW ∧
      amorMentisErgaDeumParsEstInfinitiAmorisQuoDeusSeIpsumAmat P5w.mindW P5w.godW :=
  prop_536_amorMentisErgaDeumEstIpseDeiAmorQuoDeusSeIpsumAmat P5w.mindW P5w.godW
    rfl godW_isGod ⟨rfl, rfl⟩
    (fun g' hg => by show g' = P5w.godW; exact hg.1.1)
    (fun m' g' hm hg _ _ => ⟨hm, hg.1.1⟩)
    (fun m' g' hm hg _ _ => ⟨hm, hg.1.1⟩)

/-- **P5p37 fires on `P5w`**: CONSUMING `prop_533`; both universal negations
    hold at `(mindW, godW)` because both three-place fields are inhabited
    only at `m = mind2W` (not a `Mens`) — non-vacuity outside the premise's
    sort, disclosed. -/
theorem witness_537 :
    (∀ x : P5w, ¬ contrariusAmoriIntellectuali P5w.mindW P5w.godW x) ∧
      (∀ x : P5w, ¬ potestTollereAmoremIntellectualem P5w.mindW P5w.godW x) :=
  prop_537_nihilContrariumAmoriIntellectuali P5w.mindW P5w.godW rfl godW_isGod ⟨rfl, rfl⟩
    (fun m' g' hm _hg _ => ⟨hm, _hg.1.1⟩)
    (fun m' g' hm _hg _ _ x => by
      have hm' : m' = P5w.mindW := hm
      show ¬ (m' = P5w.mind2W ∧ g' = P5w.godW ∧ x = P5w.affW1)
      rintro ⟨h1, _, _⟩
      rw [hm'] at h1
      exact mindW_ne_mind2W h1)
    (fun m' g' hm _hg _ _ x => by
      have hm' : m' = P5w.mindW := hm
      show ¬ (m' = P5w.mind2W ∧ g' = P5w.godW ∧ x = P5w.affW2)
      rintro ⟨h1, _, _⟩
      rw [hm'] at h1
      exact mindW_ne_mind2W h1)

/-- **P5p38 fires on `P5w`**: the antecedent
    `quoPluresResSecundoEtTertioGenereIntelligit mindW` is inhabited, so the
    conditional is non-vacuous over the premise's sort; both limbs hold. -/
theorem witness_538 :
    quoPluresResSecundoEtTertioGenereIntelligit P5w.mindW ∧
      (quoPluresResSecundoEtTertioGenereIntelligit P5w.mindW →
        minusPatiturAbAffectibusMalis P5w.mindW ∧ mortemMinusTimet P5w.mindW) :=
  ⟨rfl, prop_538_quoPluresResSecundoEtTertioGenereIntelligitMinusPatitur P5w.mindW rfl
    (fun m' hm _ => by show m' = P5w.mindW; exact hm)
    (fun m' hm _ => by show m' = P5w.mindW; exact hm)⟩

/-! ## The P5p39–P5p42 witness theorems (the closing block) -/

/-- **P5p39 fires on `P5w`** (CONSUMING `prop_510`, `prop_514`, `prop_515`,
    `prop_516`, `prop_533`): `mindW` has the apt body `bodyW`, so the
    greatest part of its mind is eternal. All five calls fire on the
    narrow graphs. -/
theorem witness_539 :
    corpusAdPlurimaAptumHabet P5w.mindW P5w.bodyW ∧
      maximaParsMentisEstAeterna P5w.mindW :=
  ⟨⟨rfl, rfl⟩,
    prop_539_quiCorpusAdPlurimaAptumHabetMaximaParsMentisEstAeterna
      P5w.mindW P5w.bodyW P5w.godW P5w.changeW P5w.bodyW P5w.thingW
      rfl rfl godW_isGod ⟨rfl, rfl⟩
      (fun m' _ _ _ h => by
        have hm' : m' = P5w.mindW := h.1
        show m' = P5w.mindW
        exact hm')
      (fun m' hm _ => by show m' = P5w.mindW; exact hm)
      (fun m' _ hm _ _ => by show m' = P5w.mindW; exact hm)
      (fun m' b' _ hb' _ => by show b' = P5w.bodyW; exact hb')
      (fun m' _ hm _ _ => by show m' = P5w.mindW; exact hm)
      ⟨rfl, rfl⟩
      (fun m' x' _ hm haff => ⟨hm, haff.1⟩)
      (fun m' _ _ hm _ _ => by show m' = P5w.mindW; exact hm)
      (Or.inr (Or.inr (Or.inr (Or.inr rfl))))
      ⟨rfl, Or.inr rfl⟩ ⟨rfl, Or.inl rfl⟩
      (fun m' g' _ hm hg _ _ _ => ⟨hm, Or.inr (Or.inr (Or.inr hg.1.1))⟩)
      (fun m' g' _ hm hg _ _ _ => ⟨hm, hg.1.1⟩)
      ⟨rfl, rfl⟩ ⟨rfl, rfl⟩
      (fun m' g' hm hg _ _ _ => ⟨hm, hg.1.1⟩)
      ⟨rfl, rfl⟩
      (fun m' g' hm hg _ => ⟨hm, hg.1.1⟩)
      (fun m' _ hm _ _ _ _ _ _ => by show m' = P5w.mindW; exact hm)⟩

/-- **P5p40 fires on `P5w`**: `thingW` is the one thing in the four
    perfection/action/passion graphs; both conditionals hold with their
    antecedents inhabited (so the conditionals are non-vacuous over the
    premise's sort). -/
theorem witness_540 :
    (plusPerfectionisHabet P5w.thingW →
        magisAgit P5w.thingW ∧ minusPatitur P5w.thingW) ∧
      (magisAgit P5w.thingW → perfectior P5w.thingW) :=
  prop_540_quoPlusPerfectionisHabetEoMagisAgitMinusPatitur P5w.thingW
    (fun _ h => ⟨h, h⟩)
    (fun _ h => h)

/-- **P5p41 fires on `P5w`**: the antecedent `¬ scitMentemAeternamEsse
    mindW` holds because the epistemic graph is inhabited only at
    `mind2W` (not a `Mens`), and `suumUtileQuaerit mindW` holds, so the
    conditional is non-vacuous over the premise's sort. -/
theorem witness_541 :
    ¬ scitMentemAeternamEsse P5w.mindW ∧
      (¬ scitMentemAeternamEsse P5w.mindW →
        pietatemEtReligionemEtQuaeAdAnimositatemEtGenerositatemReferunturPrimaHabet
          P5w.mindW) := by
  have hnot : ¬ scitMentemAeternamEsse P5w.mindW := by
    show ¬ (P5w.mindW = P5w.mind2W)
    intro h
    exact mindW_ne_mind2W h
  have h : ¬ scitMentemAeternamEsse P5w.mindW →
      pietatemEtReligionemEtQuaeAdAnimositatemEtGenerositatemReferunturPrimaHabet
        P5w.mindW :=
    prop_541_quamvisNesciremusMentemAeternamEssePrimaHaberemus P5w.mindW rfl rfl
      (fun m' hm _ _ => by show m' = P5w.mindW; exact hm)
  exact ⟨hnot, h⟩

/-- **P5p42 fires on `P5w`** (CONSUMING `prop_536`): all four limbs hold
    at `mindW`; the two negative limbs are non-vacuous because the two
    negated fields are inhabited only at `mind2W` (not a `Mens`). -/
theorem witness_542 :
    (¬ beatitudoEstVirtutisPraemium P5w.mindW ∧
        beatitudoEstIpsaVirtus P5w.mindW) ∧
      (¬ gaudetBeatitudineQuiaLibidinesCoercet P5w.mindW ∧
        potestasLibidinesCoercendiExBeatitudineOritur P5w.mindW) :=
  prop_542_beatitudoNonEstVirtutisPraemiumSedIpsaVirtus P5w.mindW P5w.godW
    rfl godW_isGod ⟨rfl, rfl⟩
    (fun g' hg => by show g' = P5w.godW; exact hg.1.1)
    (fun m' g' hm hg _ _ => ⟨hm, hg.1.1⟩)
    (fun m' g' hm hg _ _ => ⟨hm, hg.1.1⟩)
    (fun m' g' hm _ _ _ _ => by show m' = P5w.mindW; exact hm)
    (fun m' hm _ => by
      have hm' : m' = P5w.mindW := hm
      show ¬ (m' = P5w.mind2W)
      rw [hm']
      exact mindW_ne_mind2W)
    (fun m' hm _ => by show m' = P5w.mindW; exact hm)
    (fun m' hm _ => by
      have hm' : m' = P5w.mindW := hm
      show ¬ (m' = P5w.mind2W)
      rw [hm']
      exact mindW_ne_mind2W)

end Ethica.Pars5.Models.Witness

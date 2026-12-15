/-
  Spinoza, *Ethica* Pars III — non-vacuity witness for the nine Pars III
  vocabulary fields added by the imitation-of-affects arc (P3p24–P3p31,
  GAP-51 / D27).

  GAP-46's second standing process rule requires a newly added relation to be
  INHABITED in a committed model and to satisfy a theorem's hypothesis
  non-vacuously. This file supplies a world where the nine new fields are
  non-empty and invokes the arc's propositions so their bridges are discharged
  with real witnesses.

  The nine new fields:
  - `conatusAdAffirmandum`, `conatusAdNegandum` (P3p25–P3p26);
  - `conducitAdLaetitiam`, `conducitAdTristitiam`,
    `conatusAdPromovendum`, `conatusAdAmovendum` (P3p28);
  - `aspicitCumLaetitia`, `conatusAdAgendum` (P3p29);
  - `causaInternaAffectus` (P3p30).

  The P3p32–P3p40 arc (GAP-52 / D28) extends this same world with
  `potitur`, `invidet`, `conatusAdPotiendum` and witnesses `witness_332`–
  `witness_340` (`newVocabularyInhabited`).

  The P3p41–P3p49 arc (GAP-53 / D29) extends it further with
  `eiusdemClassis` (`eiusdemClassisInhabited`) and witnesses `witness_341`–
  `witness_349`; `Amor`/`Odium`/`causaExternaAffectus`/`secluditExistentiam`/
  `freelyExistent`/`conducitAdLaetitiam` were widened on this world so the
  new bridges are discharged non-vacuously (one representative witness per
  proposition; no claim of textual adequacy).

  The witness universe (`Iw`, seven elements): `godW` (the substance),
  `mindW`, `otherW` (another man), `thingW` (the object/content), `conW`
  (the mind's conatus), `affectW` and `affectSimW` (two affects, the second
  similar to the first).

  What this witness does NOT show (disclosed): it instantiates
  `Pars3World` (with the `Pars2World` / `EthicaWorld` it extends) only — no
  axiom class is instantiated, so it shows the propositions' signatures are
  jointly satisfiable with inhabited vocabulary, not that the world satisfies
  the committed axiom register; the bridges hold by the graph chosen, not by
  content; one pair per relation only. One specific internal clash is
  disclosed: `freelyExistent a := a = godW ∨ a = otherW` while
  `constrained a := a ≠ godW`, so `otherW` is BOTH free and constrained in
  this world (a deliberate graph choice on the witness, not a content
  claim).
-/
import Ethica.Pars3.Propositions

namespace Ethica.Pars3.Models.ImitatioWitness

open Ethica.Pars1 Ethica.Pars2 Ethica.Pars3
open EthicaWorld Pars2World Pars3World

/-! ## The seven-element world -/

inductive Iw
  | godW | mindW | otherW | thingW | conW | affectW | affectSimW

/-! ## The base layer (`EthicaWorld`) -/

instance ethicaWorldI : EthicaWorld Iw where
  inItself a                    := a = Iw.godW
  perSeConceived a              := a = Iw.godW
  involvesExistence a           := a = Iw.godW
  natureRequiresExistence a     := a = Iw.godW
  inAnother a                   := a ≠ Iw.godW
  conceivedThroughAnother a     := a ≠ Iw.godW
  limitedBy _ _                 := False
  intellectPerceivesAsEssence _ a := a = Iw.godW
  absolutelyInfinite a          := a = Iw.godW
  expressesEternalEssence _     := True
  exprimit _ _                  := False
  freelyExistent a              := a = Iw.godW ∨ a = Iw.otherW
  constrained a                 := a ≠ Iw.godW
  eternal a                     := a = Iw.godW
  objContinetur _ _             := False
  refertur _ _                  := False

/-! ## The Pars II layer -/

instance pars2WorldI : Pars2World Iw where
  -- GAP-67: the Part II closing block's five vocabulary fields — read
  -- `False` in this world (not inhabited here; width unchanged).
  confusa _ := False
  Falsa _ := False
  formaFalsitatis _ := False
  cognitioDurationis _ _ := False
  distinguitVerumAFalso _ := False
  toEthicaWorld            := ethicaWorldI
  Cogitatio _              := True
  Extensio _               := True
  Corpus a                 := a = Iw.thingW
  pertinetEssentiae _ _    := False
  Idea _                   := False
  ideaOf _ _               := False
  intrinsecasVeraeIdeae _  := False
  Vera _                   := False
  duratioIndefinita _      := False
  Perfectio _              := False
  ResSingularis a          := a ≠ Iw.godW
  Homo a                   := a = Iw.otherW
  ModusCogitandi _         := False
  Affectus a               := a = Iw.affectW ∨ a = Iw.affectSimW
  inEodemIndividuo _ _     := False
  afficitur _ _            := False
  percipitur _             := False
  Mens a                   := a = Iw.mindW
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
  aversatur a b            := (a = Iw.otherW ∨ a = Iw.mindW) ∧ b = Iw.thingW
  secluditExistentiam a b          := a = Iw.otherW ∧ b = Iw.affectW
  recordatur m x                   := m = Iw.mindW ∧ x = Iw.thingW
  imaginatur m x                   := m = Iw.mindW ∧
    (x = Iw.thingW ∨ x = Iw.otherW)
  -- GAP-66 (P2p14–18, P2p24–27): the six new Pars II vocabulary fields, empty on this world (disclosed).
  aptaAdPluraPercipiendum _ := False
  compositaExPluribusIdeis _ := False
  involvitNaturam _ _ := False
  involvitCognitionemAdequatam _ _ := False
  utPraesensContemplatur _ _ := False
  simulAffectumSemel _ _ _ := False

/-! ## The Pars III layer -/

instance pars3WorldI : Pars3World Iw where
  toPars2World := pars2WorldI
  CausaAdequata a b                := a = Iw.mindW ∧ b = Iw.thingW
  CausaInadaequata _ _             := False
  affectioCorporis _ _             := False
  augetPotentiam _ _               := False
  minuitPotentiam _ _              := False
  transitioAdMajoremPerfectionem a := a = Iw.affectW ∨ a = Iw.affectSimW
  transitioAdMinoremPerfectionem a := a = Iw.affectW ∨ a = Iw.affectSimW
  imaginatioDefixa _               := False
  determinat _ _                   := False
  oriturEx a b                     := a = Iw.affectW ∧ b = Iw.affectW
  essentiaDeterminataAdAgendum x h := x = Iw.affectW ∧ h = Iw.otherW
  destruit _ _                     := False
  causaExterna _ _                 := False
  inEodemSubjecto _ _              := False
  conatus a b                      := a = Iw.conW ∧ b = Iw.mindW
  estActualisEssentia _ _          := False
  tempusFinitumInvolvit _          := False
  conscius a b                     := a = Iw.mindW ∧ b = Iw.mindW
  conatusAdImaginandum _ _         := False
  conatusAdRecordandum _ _         := False
  simulAffecta m a b               := m = Iw.mindW ∧ a = Iw.thingW ∧
    b = Iw.affectW
  afficiturMente _ a               := a = Iw.affectW ∨ a = Iw.affectSimW
  causaPerAccidens _ _             := False
  causaPerSe _ _                   := False
  similis a b                      := b = Iw.mindW ∨ b = Iw.affectW ∨
    a = Iw.affectSimW
  Amor a b                         := (a = Iw.mindW ∧ b = Iw.thingW) ∨
    (a = Iw.mindW ∧ b = Iw.otherW) ∨ (a = Iw.otherW ∧ b = Iw.mindW)
  Odium a b                        := (a = Iw.mindW ∧ b = Iw.thingW) ∨
    (a = Iw.mindW ∧ b = Iw.otherW) ∨ (a = Iw.otherW ∧ b = Iw.mindW) ∨
    (a = Iw.otherW ∧ b = Iw.thingW)
  imagoRei _ _                     := False
  junctaImaginiTemporis _          := False
  affectusExImagine _ _ _          := False
  idemImagoEtConstitutio _ _       := False
  ponitExistentiam _ _             := False
  imaginaturAlterumAffectum m x a  := m = Iw.mindW ∧
    (x = Iw.thingW ∨ x = Iw.otherW ∨ x = Iw.mindW) ∧ a = Iw.affectW
  causaExternaAffectus x a         := (x = Iw.mindW ∨ x = Iw.otherW) ∧
    (a = Iw.affectW ∨ a = Iw.affectSimW)
  opponitur _ _                    := False
  exprimitPotentiam _              := False
  conatusAdAffirmandum k _         := k = Iw.conW
  conatusAdNegandum k _            := k = Iw.conW
  conducitAdLaetitiam x            := x = Iw.thingW ∨ x = Iw.otherW ∨
    x = Iw.mindW
  conducitAdTristitiam x           := x = Iw.thingW ∨ x = Iw.otherW ∨
    x = Iw.mindW
  conatusAdPromovendum k _         := k = Iw.conW
  conatusAdAmovendum k _           := k = Iw.conW
  aspicitCumLaetitia h x           := h = Iw.otherW ∧ x = Iw.thingW
  conatusAdAgendum k _             := k = Iw.conW
  causaInternaAffectus _ a         := a = Iw.affectSimW
  potitur a b                      := (a = Iw.mindW ∨ a = Iw.otherW) ∧
    b = Iw.thingW
  invidet a b                      := a = Iw.mindW ∧
    (b = Iw.thingW ∨ b = Iw.otherW ∨ b = Iw.mindW)
  conatusAdPotiendum k x c         := k = Iw.conW ∧ x = Iw.thingW ∧
    c = Iw.affectW
  eiusdemClassis a b               := a = Iw.thingW ∧ b = Iw.otherW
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

/-- `conatusAdAffirmandum` / `conatusAdNegandum` are INHABITED. -/
theorem conatusAffirmandiNegandiqueInhabited :
    (∃ k : Iw, conatusAdAffirmandum k Iw.thingW) ∧
      (∃ k' : Iw, conatusAdNegandum k' Iw.thingW) :=
  ⟨⟨Iw.conW, rfl⟩, ⟨Iw.conW, rfl⟩⟩

/-- **P3p25 fires non-vacuously** with both new conatus-target fields. -/
theorem witness_325 :
    (∃ k : Iw, conatusAdAffirmandum k Iw.thingW) ∧
      (∃ k' : Iw, conatusAdNegandum k' Iw.thingW) :=
  prop_325_affirmareNegare Iw.mindW Iw.mindW Iw.thingW Iw.thingW
    Iw.affectW Iw.affectW
    (Or.inl rfl)
    ⟨rfl, Or.inr (Or.inr rfl), rfl⟩ (Or.inl rfl)
    ⟨rfl, Or.inr (Or.inr rfl), rfl⟩ (Or.inl rfl)
    (fun _ _ _ _ _ _ => ⟨Iw.conW, rfl⟩)
    (fun _ _ _ _ _ _ => ⟨Iw.conW, rfl⟩)

/-- `mindW` neither loves nor hates itself on `Iw`. -/
private theorem noAmorOdiumSelf :
    ¬ Amor Iw.mindW Iw.mindW ∧ ¬ Odium Iw.mindW Iw.mindW := by
  constructor
  · intro h
    rcases h with ⟨_, h⟩ | ⟨_, h⟩ | ⟨h, _⟩
    all_goals cases h
  · intro h
    rcases h with ⟨_, h⟩ | ⟨_, h⟩ | ⟨h, _⟩ | ⟨h, _⟩
    all_goals cases h

/-- **P3p27 fires non-vacuously**: `similis` and `afficiturMente` are
    inhabited and the imitation bridge returns the real pair
    `(affectSimW, affectSimW)`. -/
theorem witness_327 :
    ∃ b : Iw, afficiturMente Iw.mindW b ∧ similis b Iw.affectW :=
  prop_327_imitatioAffectuum Iw.mindW Iw.mindW Iw.affectW
    (Or.inl rfl)
    noAmorOdiumSelf
    ⟨rfl, Or.inr (Or.inr rfl), rfl⟩
    (fun _ _ _ _ _ => ⟨Iw.affectSimW, Or.inr rfl, Or.inr (Or.inr rfl)⟩)

/-- **P3p28 fires non-vacuously** with the four P3p28 fields inhabited. -/
theorem witness_328 :
    (∃ k : Iw, conatusAdPromovendum k Iw.thingW) ∧
      (∃ k' : Iw, conatusAdAmovendum k' Iw.thingW) :=
  prop_328_promovereAmovere Iw.mindW Iw.thingW Iw.thingW
    ⟨rfl, Or.inl rfl⟩ (Or.inl rfl)
    ⟨rfl, Or.inl rfl⟩ (Or.inl rfl)
    (fun _ _ _ _ => ⟨Iw.conW, rfl⟩)
    (fun _ _ _ _ => ⟨Iw.conW, rfl⟩)

/-- **P3p29 fires non-vacuously** with `aspicitCumLaetitia` and
    `conatusAdAgendum` inhabited. -/
theorem witness_329 :
    (∃ k : Iw, conatusAdAgendum k Iw.thingW) ∧
      aversatur Iw.mindW Iw.thingW :=
  prop_329_agereAversari Iw.mindW Iw.otherW Iw.thingW Iw.thingW
    ⟨rfl, rfl⟩ ⟨Or.inl rfl, rfl⟩
    ⟨rfl, Or.inl rfl⟩ ⟨rfl, Or.inl rfl⟩
    (fun _ _ _ _ _ => ⟨Iw.conW, rfl⟩)
    (fun _ _ _ him hav => ⟨Or.inr him.1, hav.2⟩)

/-- **P3p30 fires non-vacuously** with `causaInternaAffectus` inhabited. -/
theorem witness_330 :
    (∃ c : Iw, Laetitia c ∧ afficiturMente Iw.mindW c ∧
      causaInternaAffectus Iw.mindW c) ∧
    (∃ d : Iw, Tristitia d ∧ afficiturMente Iw.mindW d ∧
      causaInternaAffectus Iw.mindW d) :=
  prop_330_gloriaPudor Iw.mindW Iw.otherW Iw.thingW Iw.affectW Iw.affectW
    ⟨rfl, rfl⟩ ⟨rfl, rfl⟩
    ⟨rfl, Or.inr (Or.inl rfl), rfl⟩ (Or.inl rfl)
    ⟨rfl, Or.inr (Or.inl rfl), rfl⟩ (Or.inl rfl)
    (fun _ _ _ _ _ _ _ _ =>
      ⟨Iw.affectSimW, Or.inr rfl, Or.inr rfl, rfl⟩)
    (fun _ _ _ _ _ _ _ _ =>
      ⟨Iw.affectSimW, Or.inr rfl, Or.inr rfl, rfl⟩)

/-! ## The P3p32–P3p40 vocabulary and witnesses (GAP-52) -/

/-- The three new `Pars3World` fields are INHABITED on `Iw`. -/
theorem newVocabularyInhabited :
    (∃ a b : Iw, potitur a b) ∧ (∃ a b : Iw, invidet a b) ∧
      (∃ k x c : Iw, conatusAdPotiendum k x c) :=
  ⟨⟨Iw.mindW, Iw.thingW, ⟨Or.inl rfl, rfl⟩⟩,
   ⟨Iw.mindW, Iw.otherW, ⟨rfl, Or.inr (Or.inl rfl)⟩⟩,
   ⟨Iw.conW, Iw.thingW, Iw.affectW, rfl, rfl, rfl⟩⟩

/-- **P3p32 fires non-vacuously**: `potitur` inhabited and the bridge
    yields a real removal endeavour. -/
theorem witness_332 :
    ∃ k : Iw, conatusAdAmovendum k Iw.thingW :=
  prop_332_gaudiumSolius Iw.mindW Iw.otherW Iw.thingW Iw.affectW
    ⟨Or.inr rfl, rfl⟩
    ⟨rfl, Or.inr (Or.inl rfl), rfl⟩
    (Or.inl rfl)
    (fun _ _ _ _ _ _ _ => ⟨Iw.conW, rfl⟩)

/-- **P3p33 fires non-vacuously**: `similis`, `Amor`, `afficiturMente` and
    `causaExternaAffectus` are inhabited and the bridge returns a real
    promotion endeavour at the reciprocal-love affect. -/
theorem witness_333 :
    ∃ k : Iw, conatusAdPromovendum k Iw.affectSimW :=
  prop_333_amorReciprocus Iw.mindW Iw.thingW Iw.affectSimW
    (Or.inl ⟨rfl, rfl⟩)
    (Or.inl rfl)
    (Or.inr rfl)
    (Or.inr rfl)
    ⟨Or.inl rfl, Or.inr rfl⟩
    (fun _ _ _ _ _ _ _ _ => ⟨Iw.conW, rfl⟩)

/-- **P3p34 consumes P3p33 and fires non-vacuously**: the glory
    (internal-cause joy) is `affectSimW`. -/
theorem witness_334 :
    ∃ c : Iw, Laetitia c ∧ afficiturMente Iw.mindW c ∧
      causaInternaAffectus Iw.mindW c :=
  prop_334_gloriaExAmore Iw.mindW Iw.thingW Iw.affectW
    (Or.inl ⟨rfl, rfl⟩)
    (Or.inl rfl)
    (Or.inl rfl)
    (Or.inl rfl)
    ⟨Or.inl rfl, Or.inl rfl⟩
    ⟨rfl, Or.inl rfl, rfl⟩
    (fun _ _ _ _ _ _ _ _ => ⟨Iw.conW, rfl⟩)
    (fun _ _ _ _ _ _ _ _ _ =>
      ⟨Iw.affectSimW, Or.inr rfl, Or.inr rfl, rfl⟩)

/-- **P3p35 fires non-vacuously**: `potitur` and `invidet` are inhabited;
    the bridges return hatred of the loved thing and envy of the rival. -/
theorem witness_335 :
    Odium Iw.mindW Iw.thingW ∧ invidet Iw.mindW Iw.otherW :=
  prop_335_zelotypiaOdium Iw.mindW Iw.thingW Iw.otherW Iw.affectW
    (Or.inl ⟨rfl, rfl⟩)
    ⟨Or.inl rfl, rfl⟩
    ⟨Or.inr rfl, rfl⟩
    ⟨rfl, Or.inr rfl⟩
    ⟨rfl, Or.inr (Or.inl rfl), rfl⟩
    (Or.inl rfl)
    (fun _ _ _ ham _ _ _ => by
      rcases ham with ⟨hm, hr⟩ | ⟨hm, hr⟩ | ⟨hm, hr⟩
      · exact Or.inl ⟨hm, hr⟩
      · exact Or.inr (Or.inl ⟨hm, hr⟩)
      · exact Or.inr (Or.inr (Or.inl ⟨hm, hr⟩)))
    (fun _ _ _ _ _ _ him _ =>
      let ⟨hm, ho, _⟩ := him
      ⟨hm, ho⟩)

/-- **P3p36 fires non-vacuously**: `recordatur`, `simulAffecta` and the new
    `conatusAdPotiendum` are inhabited. -/
theorem witness_336 :
    ∃ k : Iw, conatusAdPotiendum k Iw.thingW Iw.affectW :=
  prop_336_recordatioPotiri Iw.mindW Iw.thingW Iw.affectW Iw.affectW
    ⟨rfl, rfl⟩
    ⟨rfl, rfl, rfl⟩
    (Or.inl rfl)
    (Or.inl rfl)
    (fun _ _ _ _ hrec hsim _ _ => ⟨Iw.conW, rfl, hrec.2, hsim.2.2⟩)
/-- **P3p37 fires non-vacuously**: `Cupiditas`, `oriturEx`, sadness and joy
    are inhabited at `affectW`; both limbs return a real conatus. -/
theorem witness_337 :
    (∃ k : Iw, conatusAdAmovendum k Iw.affectW) ∧
      (∃ k' : Iw, conatusAdPromovendum k' Iw.affectW) :=
  prop_337_cupiditasProAffectu Iw.affectW Iw.affectW Iw.affectW Iw.affectW
    (Or.inl rfl)
    ⟨rfl, rfl⟩
    ⟨Iw.otherW, rfl, ⟨rfl, rfl⟩⟩
    (Or.inl rfl)
    ⟨rfl, rfl⟩
    ⟨Iw.otherW, rfl, ⟨rfl, rfl⟩⟩
    (fun _ _ _ _ _ => ⟨Iw.conW, rfl⟩)
    (fun _ _ _ _ _ => ⟨Iw.conW, rfl⟩)

/-- **P3p38 fires non-vacuously**: from `Amor` + `Odium` the added sadness
    is `affectW`. -/
theorem witness_338 :
    ∃ s : Iw, Tristitia s :=
  prop_338_odiumExAmato Iw.mindW Iw.thingW
    (Or.inl ⟨rfl, rfl⟩)
    (Or.inl ⟨rfl, rfl⟩)
    (fun _ _ _ _ => ⟨Iw.affectW, Or.inl rfl⟩)

/-- **P3p39 consumes P3p328 and fires non-vacuously**: hatred of `thingW`
    yields removal, love of `thingW` yields promotion. -/
theorem witness_339 :
    (∃ k : Iw, conatusAdAmovendum k Iw.thingW) ∧
      (∃ k' : Iw, conatusAdPromovendum k' Iw.thingW) :=
  prop_339_odiumAmorBeneficium Iw.mindW Iw.thingW Iw.thingW
    (Or.inl ⟨rfl, rfl⟩)
    (Or.inl ⟨rfl, rfl⟩)
    ⟨rfl, Or.inl rfl⟩
    ⟨rfl, Or.inl rfl⟩
    (fun _ _ ho => by
      rcases ho with ⟨_, hx⟩ | ⟨_, hx⟩ | ⟨_, hx⟩ | ⟨_, hx⟩
      · exact Or.inl hx
      · exact Or.inr (Or.inl hx)
      · exact Or.inr (Or.inr hx)
      · exact Or.inl hx)
    (fun _ _ ham => by
      rcases ham with ⟨_, hy⟩ | ⟨_, hy⟩ | ⟨_, hy⟩
      · exact Or.inl hy
      · exact Or.inr (Or.inl hy)
      · exact Or.inr (Or.inr hy))
    (fun _ _ _ _ => ⟨Iw.conW, rfl⟩)
    (fun _ _ _ _ => ⟨Iw.conW, rfl⟩)

/-- **P3p40 fires non-vacuously**: reciprocal hatred `Odium mindW otherW` is
    returned from `Odium otherW mindW` + `imaginatur mindW otherW`. -/
theorem witness_340 :
    Odium Iw.mindW Iw.otherW :=
  prop_340_odiumReciprocum Iw.mindW Iw.otherW
    (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)))
    ⟨rfl, Or.inr rfl⟩
    (fun m' o' _ him => by
      rcases him with ⟨hm, ho⟩
      rcases ho with h1 | h2
      · exact Or.inl ⟨hm, h1⟩
      · exact Or.inr (Or.inl ⟨hm, h2⟩))

/-- The new `eiusdemClassis` field is INHABITED on `Iw`. -/
theorem eiusdemClassisInhabited :
    ∃ a b : Iw, eiusdemClassis a b :=
  ⟨Iw.thingW, Iw.otherW, rfl, rfl⟩

/-- **P3p41 fires non-vacuously**: reciprocal love `Amor mindW otherW` is
    returned from `Amor otherW mindW` + `imaginatur mindW otherW`. -/
theorem witness_341 :
    Amor Iw.mindW Iw.otherW :=
  prop_341_amorContra Iw.mindW Iw.otherW
    (Or.inr (Or.inr ⟨rfl, rfl⟩))
    ⟨rfl, Or.inr rfl⟩
    (fun m' o' _ him => by
      rcases him with ⟨hm, ho⟩
      rcases ho with h1 | h2
      · exact Or.inl ⟨hm, h1⟩
      · exact Or.inr (Or.inl ⟨hm, h2⟩))

/-- **P3p42 consumes P3p33 and fires non-vacuously**: the reciprocal-love
    endeavour is `conW`, the imagined excluder `otherW` excludes the
    glory-cause `affectW`, and the sadness is `affectW`. -/
theorem witness_342 :
    ∃ s : Iw, Tristitia s :=
  prop_342_beneficiumIngratum Iw.mindW Iw.thingW Iw.affectW Iw.otherW
    (Or.inl ⟨rfl, rfl⟩)
    (Or.inl rfl)
    (Or.inl rfl)
    (Or.inl rfl)
    ⟨Or.inl rfl, Or.inl rfl⟩
    (fun _ _ _ _ _ _ _ _ => ⟨Iw.conW, rfl⟩)
    ⟨rfl, Or.inr rfl⟩
    ⟨rfl, rfl⟩
    (fun _ _ _ _ _ _ _ _ => ⟨Iw.affectW, Or.inl rfl⟩)

/-- **P3p43 fires non-vacuously**: reciprocal hatred returns `Odium mindW
    otherW` and reciprocal love returns `Amor mindW otherW`. -/
theorem witness_343 :
    Odium Iw.mindW Iw.otherW ∧ Amor Iw.mindW Iw.otherW :=
  prop_343_odiumReciprocoAmore Iw.mindW Iw.otherW
    (Or.inr (Or.inl ⟨rfl, rfl⟩))
    (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)))
    ⟨rfl, Or.inr rfl⟩
    (Or.inr (Or.inr ⟨rfl, rfl⟩))
    (fun _ _ h1 _ _ => h1)
    (fun _ _ _ him => by
      rcases him with ⟨hm, ho⟩
      rcases ho with h1 | h2
      · exact Or.inl ⟨hm, h1⟩
      · exact Or.inr (Or.inl ⟨hm, h2⟩))

/-- **P3p44 fires non-vacuously**: from `Amor` + `Odium` the added joy is
    `affectW`. -/
theorem witness_344 :
    ∃ j : Iw, Laetitia j :=
  prop_344_odiumInAmorem Iw.mindW Iw.thingW
    (Or.inl ⟨rfl, rfl⟩)
    (Or.inl ⟨rfl, rfl⟩)
    (fun _ _ _ _ => ⟨Iw.affectW, Or.inl rfl⟩)

/-- **P3p45 fires non-vacuously**: `Odium mindW otherW` is returned. -/
theorem witness_345 :
    Odium Iw.mindW Iw.otherW :=
  prop_345_odiumInAmata Iw.mindW Iw.otherW Iw.thingW Iw.affectW
    (Or.inl ⟨rfl, rfl⟩)
    (Or.inr (Or.inr (Or.inr ⟨rfl, rfl⟩)))
    (Or.inl rfl)
    (Or.inl rfl)
    ⟨rfl, Or.inr rfl⟩
    ⟨rfl, Or.inl rfl, rfl⟩
    (Or.inl rfl)
    (fun _ _ _ _ _ _ _ => Or.inr (Or.inl ⟨rfl, rfl⟩))

/-- **P3p46 fires non-vacuously**: `eiusdemClassis` is inhabited at
    `(thingW, otherW)` and the generalisation returns love of the class
    member. -/
theorem witness_346 :
    ∀ y : Iw, eiusdemClassis y Iw.otherW →
      (Amor Iw.mindW y ∨ Odium Iw.mindW y) :=
  prop_346_classisAmorOdium Iw.mindW Iw.otherW Iw.affectW
    (Or.inl (Or.inl rfl))
    (Or.inl rfl)
    ⟨Or.inr rfl, Or.inl rfl⟩
    (fun _ _ _ y hc => by
      rcases hc with ⟨hy, _⟩
      exact Or.inl (Or.inl ⟨rfl, hy⟩))

/-- **P3p47 fires non-vacuously**: the accompanying sadness is `affectW`. -/
theorem witness_347 :
    Laetitia Iw.affectW ∧ ∃ s : Iw, Tristitia s :=
  prop_347_laetitiaCumTristitia Iw.mindW Iw.thingW Iw.affectW Iw.affectW
    (Or.inl ⟨rfl, rfl⟩)
    (Or.inl rfl)
    ⟨rfl, Or.inl rfl, rfl⟩
    (Or.inl rfl)
    (Or.inl rfl)
    (fun _ _ _ _ _ _ _ => ⟨Iw.affectW, Or.inl rfl⟩)

/-- **P3p48 fires non-vacuously** at the non-self pair `(m = thingW,
    x = otherW, c = mindW)`: two distinct candidate causes (`otherW` and
    `mindW`) destroy love and hatred toward `otherW`. -/
theorem witness_348 :
    ¬ Amor Iw.thingW Iw.otherW ∧ ¬ Odium Iw.thingW Iw.otherW :=
  prop_348_amorOdiumPerCausam Iw.thingW Iw.otherW Iw.mindW Iw.affectW
    Iw.affectW
    (Or.inl rfl)
    ⟨Or.inr rfl, Or.inl rfl⟩
    ⟨Or.inl rfl, Or.inl rfl⟩
    (Or.inl rfl)
    ⟨Or.inr rfl, Or.inl rfl⟩
    ⟨Or.inl rfl, Or.inl rfl⟩
    (fun h => by cases h)
    (fun _ _ _ _ => by
      intro h
      rcases h with ⟨h, _⟩ | ⟨h, _⟩ | ⟨_, h⟩
      all_goals cases h)
    (fun _ _ _ _ => by
      intro h
      rcases h with ⟨h, _⟩ | ⟨h, _⟩ | ⟨_, h⟩ | ⟨_, h⟩
      all_goals cases h)

/-- **P3p49 (distributive) fires non-vacuously**: `otherW` is free,
    imagined by `mindW`, and the joy cause `affectW` returns the left
    disjunct `Amor mindW otherW` (the hatred branch is the same call with
    a sadness cause and the right disjunct). -/
theorem witness_349 :
    Amor Iw.mindW Iw.otherW ∨ Odium Iw.mindW Iw.otherW :=
  prop_349_amorOdiumLiberum Iw.mindW Iw.otherW
    (Or.inr rfl)
    ⟨rfl, Or.inr rfl⟩
    (Or.inl ⟨Iw.affectW, Or.inl rfl, ⟨Or.inr rfl, Or.inl rfl⟩⟩)
    (fun m' x' j' hfree him _ _ => by
      rcases him with ⟨hm, hx⟩
      rcases hx with hx | hx
      · rcases hfree with hg | ho
        · cases hx.symm.trans hg
        · cases hx.symm.trans ho
      · exact Or.inr (Or.inl ⟨hm, hx⟩))
    (fun m' x' s' hfree him _ _ => by
      rcases him with ⟨hm, hx⟩
      rcases hx with hx | hx
      · rcases hfree with hg | ho
        · cases hx.symm.trans hg
        · cases hx.symm.trans ho
      · exact Or.inr (Or.inl ⟨hm, hx⟩))

end Ethica.Pars3.Models.ImitatioWitness

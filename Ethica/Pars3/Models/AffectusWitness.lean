/-
  Spinoza, *Ethica* Pars III — satisfiability witness for the affect
  definitions V–XLVIII vocabulary (the `Pars3World` fields added with
  `Affectuum definitiones` V–XXIV and XXV–XLVIII plus the *affectuum
  generalis definitio*; rows `ont3-*`, definitions rows `3ad5`–`3ad48` and
  `3agd`).

  GAP-46's second standing process rule asks every newly added relation to
  be INHABITED in a committed model. The fields added with the affect
  definitions are definitional vocabulary (no proposition consumes them), so
  no §5 hypothesis is discharged here; what this witness shows is that ALL
  FORTY-TWO definitions (V–XXIV, XXV–XLVIII) and the general definition are
  satisfiable — none is contradictory or vacuous — on one finite world.

  The universe (`Fw`, thirteen elements): `godW` (the substance, base layer
  mirrors the other witnesses); `mindW` (the mind); `bodyW` (its body);
  `joyW` (a joy affect, `Laetitia`); `sadW` (a sadness affect,
  `Tristitia`); `imgW` (an image); `thingW` / `otherW` (things); `qualW`
  (a contemptuous imagination); `evilW` (an evil); `conW` (a conatus);
  `cupW` (a desire, `Cupiditas`, the genus of XXV–XLVIII's cupiditas
  definitions); `factumW` (a deed, for `Poenitentia`'s *facti*).

  What this witness does NOT show (disclosed): it instantiates
  `Pars3World` (with `Pars2World` / `EthicaWorld`) only — NO axiom class
  (`Pars1Axioms`, `CausalAxioms`, `Pars2Axioms`, `Pars2Comprehension`,
  `Pars2Individuation`) is instantiated; it shows joint satisfiability of
  the definitions' vocabulary, not textual adequacy; the fields are
  deliberately narrow graphs (one or two pairs), not claims about
  Spinoza's text. For XXV–XLVIII several pre-existing graphs were WIDENED
  (never narrowed) — `Amor`, `Odium`, `afficiturMente`, `benefecit`,
  `malefecit`, `plusJustoSentit`, `minusJustoSentit` — and `Homo`,
  `essentiaDeterminataAdAgendum`, `Idea`, `conatusAdAgendum` and
  `imaginaturAlterumAffectum` are now inhabited; the widenings are listed at
  `affectusDefinitionesXXVInhabited`.

  Theorems registered (kind `model`, Pars III): `affectusDefinitionesInhabited`
  (V–XXIV) and `affectusDefinitionesXXVInhabited` (XXV–XLVIII + general
  definition).
-/
import Ethica.Pars3.Definitions

namespace Ethica.Pars3.Models.AffectusWitness

open Ethica.Pars1 Ethica.Pars2 Ethica.Pars3
open EthicaWorld Pars2World Pars3World

/-! ## The thirteen-element world -/

/-- The witness universe: `godW` (the substance), the mind `mindW`, its
    body `bodyW`, a joy `joyW`, a sadness `sadW`, an image `imgW`, two
    things `thingW` / `otherW`, a contemptuous imagination `qualW`, an
    evil `evilW`, the conatus `conW`, a desire `cupW` (XXV–XLVIII's
    `Cupiditas` element) and a deed `factumW` (`Poenitentia`).

    Disclosed type shift at `qualW`: in `Irrisio` (3ad11) `Contemptus q`
    uses Def. V's imagination predicate with `q = qualW` for the Latin's
    *aliquid quod contemnimus* — a despised thing/quality, not an affect;
    `qualW` is an element of the same `Thing` type, so the witness inhabits
    the shifted reading. -/
inductive Fw
  | godW | mindW | bodyW | joyW | sadW | imgW | thingW | otherW | qualW | evilW | conW
  | cupW | factumW

/-! ## The base layer (`EthicaWorld`) -/

/-- The base `EthicaWorld` on `Fw`; mirrors the other witnesses (only
    `godW` is in itself / free / eternal). -/
instance ethicaWorldF : EthicaWorld Fw where
  inItself a                    := a = Fw.godW
  perSeConceived a              := a = Fw.godW
  involvesExistence a           := a = Fw.godW
  natureRequiresExistence a     := a = Fw.godW
  inAnother a                   := a ≠ Fw.godW
  conceivedThroughAnother a     := a ≠ Fw.godW
  limitedBy _ _                 := False
  intellectPerceivesAsEssence _ a := a = Fw.godW
  absolutelyInfinite a          := a = Fw.godW
  expressesEternalEssence _     := True
  exprimit _ _                  := False
  freelyExistent a              := a = Fw.godW
  constrained a                 := a ≠ Fw.godW
  eternal a                     := a = Fw.godW
  objContinetur _ _             := False
  refertur _ _                  := False

/-! ## The Pars II layer -/

/-- `Pars2World` on `Fw`: `Mens` at `mindW`, `Corpus` at `bodyW`; the rest
    `False`. -/
instance pars2WorldF : Pars2World Fw where
  -- GAP-67: the Part II closing block's five vocabulary fields — read
  -- `False` in this world (not inhabited here; width unchanged).
  confusa _ := False
  Falsa _ := False
  formaFalsitatis _ := False
  cognitioDurationis _ _ := False
  distinguitVerumAFalso _ := False
  toEthicaWorld            := ethicaWorldF
  Cogitatio _              := True
  Extensio _               := True
  Corpus a                 := a = Fw.bodyW
  pertinetEssentiae _ _    := False
  Idea a                   := a = Fw.imgW
  ideaOf _ _               := False
  intrinsecasVeraeIdeae _  := False
  Vera _                   := False
  duratioIndefinita _      := False
  Perfectio _              := False
  ResSingularis a          := a ≠ Fw.godW
  Homo h                   := h = Fw.mindW
  ModusCogitandi _         := False
  Affectus _               := True
  inEodemIndividuo _ _     := False
  afficitur _ _            := False
  percipitur _             := False
  Mens a                   := a = Fw.mindW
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
  aversatur _ _            := False
  secluditExistentiam _ _          := False
  recordatur _ _                   := False
  imaginatur m x                   := (m = Fw.mindW ∧ x = Fw.otherW) ∨
    (m = Fw.mindW ∧ x = Fw.evilW)
  -- GAP-66 (P2p14–18, P2p24–27): the six new Pars II vocabulary fields, empty on this world (disclosed).
  aptaAdPluraPercipiendum _ := False
  compositaExPluribusIdeis _ := False
  involvitNaturam _ _ := False
  involvitCognitionemAdequatam _ _ := False
  utPraesensContemplatur _ _ := False
  simulAffectumSemel _ _ _ := False

/-! ## The Pars III layer -/

/-- `Pars3World` on `Fw`: the fields the affect definitions V–XXIV spell out
    are INHABITED with the narrow graphs listed below; everything else is
    `False`. -/
instance pars3WorldF : Pars3World Fw where
  toPars2World := pars2WorldF
  CausaAdequata _ _                := False
  CausaInadaequata _ _             := False
  affectioCorporis _ _             := False
  augetPotentiam _ _               := False
  minuitPotentiam _ _              := False
  transitioAdMajoremPerfectionem a := a = Fw.joyW
  transitioAdMinoremPerfectionem a := a = Fw.sadW
  imaginatioDefixa a               := a = Fw.thingW
  determinat _ _                   := False
  oriturEx _ _                     := False
  essentiaDeterminataAdAgendum a h := a = Fw.cupW ∧ h = Fw.mindW
  destruit _ _                     := False
  causaExterna _ _                 := False
  inEodemSubjecto _ _              := False
  conatus _ _                      := False
  estActualisEssentia _ _          := False
  tempusFinitumInvolvit _          := False
  conscius _ _                     := False
  conatusAdImaginandum _ _         := False
  conatusAdRecordandum _ _         := False
  simulAffecta _ _ _               := False
  afficiturMente m a               := m = Fw.mindW ∧ (a = Fw.joyW ∨ a = Fw.sadW ∨ a = Fw.cupW)
  causaPerAccidens y a             := (y = Fw.otherW ∧ a = Fw.joyW) ∨
    (y = Fw.otherW ∧ a = Fw.sadW)
  causaPerSe _ _                   := False
  similis y m                      := y = Fw.otherW ∧ m = Fw.mindW
  Amor m x                         := (m = Fw.mindW ∧ (x = Fw.thingW ∨ x = Fw.mindW)) ∨
    (m = Fw.thingW ∧ x = Fw.mindW)
  Odium m x                        := (m = Fw.mindW ∧ x = Fw.otherW) ∨
    (m = Fw.otherW ∧ x = Fw.mindW)
  imagoRei i x                     := i = Fw.imgW ∧ x = Fw.thingW
  junctaImaginiTemporis i          := i = Fw.imgW
  affectusExImagine m a i          := m = Fw.mindW ∧
    (a = Fw.joyW ∨ a = Fw.sadW) ∧ i = Fw.imgW
  idemImagoEtConstitutio _ _       := False
  ponitExistentiam _ _             := False
  imaginaturAlterumAffectum m y a  := m = Fw.mindW ∧ y = Fw.otherW ∧ a = Fw.cupW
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
  conatusAdAgendum a x             := a = Fw.cupW ∧ x = Fw.thingW
  causaInternaAffectus _ _         := False
  potitur _ _                      := False
  invidet _ _                      := False
  conatusAdPotiendum _ _ _         := False
  eiusdemClassis _ _               := False
  ponitPotentiam _ _               := False
  imaginatioParumTangens a         := a = Fw.qualW
  imaginaturInesse m q x           := m = Fw.mindW ∧ q = Fw.qualW ∧ x = Fw.otherW
  inconstans a                     := a = Fw.joyW ∨ a = Fw.sadW
  dubitatDeEventu m x              := m = Fw.mindW ∧ x = Fw.thingW
  causaDubitandiSublata m x        := m = Fw.mindW ∧ x = Fw.thingW
  imagoReiPraeteritae i            := i = Fw.imgW
  praeterSpemEvenit x              := x = Fw.thingW
  Malum e                          := e = Fw.evilW
  evenit e y                       := e = Fw.evilW ∧ y = Fw.otherW
  benefecit x y                    := x = Fw.thingW ∧ (y = Fw.otherW ∨ y = Fw.mindW)
  malefecit x y                    := x = Fw.otherW ∧ (y = Fw.thingW ∨ y = Fw.mindW)
  plusJustoSentit m x              := m = Fw.mindW ∧ (x = Fw.thingW ∨ x = Fw.mindW)
  minusJustoSentit m x             := m = Fw.mindW ∧ (x = Fw.otherW ∨ x = Fw.mindW)
  contristaturExAlteriusFelicitate m x := m = Fw.mindW ∧ x = Fw.otherW
  gaudetExAlteriusMalo m x         := m = Fw.mindW ∧ x = Fw.otherW
  gaudetExAlteriusBono m x         := m = Fw.mindW ∧ x = Fw.thingW
  contristaturExAlteriusMalo m x   := m = Fw.mindW ∧ x = Fw.thingW
  contemplaturSeSuamquePotentiam m := m = Fw.mindW
  contemplaturSuamImpotentiam m    := m = Fw.mindW
  creditFecisseLiberoDecreto m f   := m = Fw.mindW ∧ f = Fw.factumW
  imaginaturLaudari m x            := m = Fw.mindW ∧ x = Fw.thingW
  imaginaturVituperari m x         := m = Fw.mindW ∧ x = Fw.thingW
  cupit m x                        := m = Fw.mindW ∧ (x = Fw.thingW ∨ x = Fw.joyW)
  cupitPotiri m x                  := m = Fw.mindW ∧ x = Fw.thingW
  memoriaFovet m x a               := m = Fw.mindW ∧ x = Fw.thingW ∧ a = Fw.cupW
  memoriaCoercet m a               := m = Fw.mindW ∧ a = Fw.cupW
  conatusAdBenefaciendum a x       := a = Fw.cupW ∧ x = Fw.thingW
  miseret m x                      := m = Fw.mindW ∧ x = Fw.thingW
  conatusAdMalumInferendum a x     := a = Fw.cupW ∧ (x = Fw.otherW ∨ x = Fw.thingW)
  metuit m e                       := m = Fw.mindW ∧ e = Fw.evilW
  conatusAdVitandumMalum a e       := a = Fw.cupW ∧ e = Fw.evilW
  cumPericuloQuodAequalesMetuunt m x := m = Fw.mindW ∧ x = Fw.thingW
  coerceturTimorePericuliQuodAequalesAudent m a := m = Fw.mindW ∧ a = Fw.cupW
  coerceturAdmiratione m a         := m = Fw.mindW ∧ a = Fw.cupW
  conatusAdFaciendum a x           := a = Fw.cupW ∧ x = Fw.thingW
  conatusAdOmittendum a y          := a = Fw.cupW ∧ y = Fw.otherW
  placetHominibus x                := x = Fw.thingW
  displicetHominibus y             := y = Fw.otherW
  immoderata a                     := a = Fw.cupW
  convivium x                      := x = Fw.thingW
  potatio x                        := x = Fw.thingW
  divitiae x                       := x = Fw.thingW
  commixtioCorporum x              := x = Fw.thingW
  ideaConfusa i                    := i = Fw.imgW
  affirmatVimExistendi m i         := m = Fw.mindW ∧ i = Fw.imgW
  determinatAdHocPotiusQuamAdIllud m i := m = Fw.mindW ∧ i = Fw.imgW

/-! ## The kernel-checked facts -/

/-- **All eighteen affect definitions V–XXIV are INHABITED on `Fw`** — the
    definitions are jointly satisfiable (none is contradictory, and none is
    forced vacuous by the new vocabulary). `Contemptus` at `qualW`;
    `Propensio` at `joyW`; `Aversio` at `sadW`; `Devotio` at
    `(mindW, thingW)`; `Irrisio` at `joyW`; `Spes`/`Securitas`/`Gaudium` at
    `joyW`; `Metus`/`Desperatio`/`ConscientiaeMorsus`/`Commiseratio` at
    `sadW`; `Favor`/`Existimatio`/`Misericordia` at `(mindW, thingW)`;
    `Indignatio`/`Despectus`/`Invidia` at `(mindW, otherW)`.
    `Irrisio`'s `q` is `qualW` under the disclosed `Contemptus q` type shift;
    `Commiseratio`'s `y`/`e` use `imaginatur`'s imagined-content reading
    with `similis y m` asserted (both disclosed in `Definitions.lean`). -/
theorem affectusDefinitionesInhabited :
    (∃ x : Fw, Contemptus x) ∧
    (∃ a : Fw, Propensio a) ∧
    (∃ a : Fw, Aversio a) ∧
    (∃ m x : Fw, Devotio m x) ∧
    (∃ a : Fw, Irrisio a) ∧
    (∃ a : Fw, Spes a) ∧
    (∃ a : Fw, Metus a) ∧
    (∃ a : Fw, Securitas a) ∧
    (∃ a : Fw, Desperatio a) ∧
    (∃ a : Fw, Gaudium a) ∧
    (∃ a : Fw, ConscientiaeMorsus a) ∧
    (∃ a : Fw, Commiseratio a) ∧
    (∃ m x : Fw, Favor m x) ∧
    (∃ m x : Fw, Indignatio m x) ∧
    (∃ m x : Fw, Existimatio m x) ∧
    (∃ m x : Fw, Despectus m x) ∧
    (∃ m x : Fw, Invidia m x) ∧
    (∃ m x : Fw, Misericordia m x) :=
  ⟨⟨Fw.qualW, rfl⟩,
   ⟨Fw.joyW, rfl, Fw.otherW, Or.inl ⟨rfl, rfl⟩⟩,
   ⟨Fw.sadW, rfl, Fw.otherW, Or.inr ⟨rfl, rfl⟩⟩,
   ⟨Fw.mindW, Fw.thingW, Or.inl ⟨rfl, Or.inl rfl⟩, rfl⟩,
   ⟨Fw.joyW, rfl, Fw.mindW, Fw.otherW, Fw.qualW,
     ⟨rfl, Or.inl rfl⟩, Or.inl ⟨rfl, rfl⟩, rfl, ⟨rfl, rfl, rfl⟩⟩,
   ⟨Fw.joyW, rfl, Or.inl rfl, Fw.mindW, Fw.thingW, Fw.imgW,
     ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inl rfl, rfl⟩, ⟨rfl, rfl⟩, rfl,
     ⟨rfl, rfl⟩⟩,
   ⟨Fw.sadW, rfl, Or.inr rfl, Fw.mindW, Fw.thingW, Fw.imgW,
     ⟨rfl, Or.inr (Or.inl rfl)⟩, ⟨rfl, Or.inr rfl, rfl⟩, ⟨rfl, rfl⟩, rfl,
     ⟨rfl, rfl⟩⟩,
   ⟨Fw.joyW, rfl, Fw.mindW, Fw.thingW, Fw.imgW,
     ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inl rfl, rfl⟩, ⟨rfl, rfl⟩, rfl,
     ⟨rfl, rfl⟩⟩,
   ⟨Fw.sadW, rfl, Fw.mindW, Fw.thingW, Fw.imgW,
     ⟨rfl, Or.inr (Or.inl rfl)⟩, ⟨rfl, Or.inr rfl, rfl⟩, ⟨rfl, rfl⟩, rfl,
     ⟨rfl, rfl⟩⟩,
   ⟨Fw.joyW, rfl, Fw.mindW, Fw.thingW, Fw.imgW,
     ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inl rfl, rfl⟩, ⟨rfl, rfl⟩, rfl, rfl⟩,
   ⟨Fw.sadW, rfl, Fw.mindW, Fw.thingW, Fw.imgW,
     ⟨rfl, Or.inr (Or.inl rfl)⟩, ⟨rfl, Or.inr rfl, rfl⟩, ⟨rfl, rfl⟩, rfl, rfl⟩,
   ⟨Fw.sadW, rfl, Fw.mindW, Fw.otherW, Fw.evilW,
     ⟨rfl, Or.inr (Or.inl rfl)⟩, Or.inl ⟨rfl, rfl⟩, ⟨rfl, rfl⟩,
     Or.inr ⟨rfl, rfl⟩, rfl, ⟨rfl, rfl⟩⟩,
   ⟨Fw.mindW, Fw.thingW, Or.inl ⟨rfl, Or.inl rfl⟩, ⟨Fw.otherW, rfl, Or.inl rfl⟩⟩,
   ⟨Fw.mindW, Fw.otherW, Or.inl ⟨rfl, rfl⟩, ⟨Fw.thingW, rfl, Or.inl rfl⟩⟩,
   ⟨Fw.mindW, Fw.thingW, Or.inl ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inl rfl⟩⟩,
   ⟨Fw.mindW, Fw.otherW, Or.inl ⟨rfl, rfl⟩, ⟨rfl, Or.inl rfl⟩⟩,
   ⟨Fw.mindW, Fw.otherW, Or.inl ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩,
   ⟨Fw.mindW, Fw.thingW, Or.inl ⟨rfl, Or.inl rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩⟩

/-- **All twenty-four affect definitions XXV–XLVIII AND the *affectuum
    generalis definitio* are INHABITED on `Fw`** — jointly satisfiable, none
    contradictory or forced vacuous. `AcquiescentiaInSeIpso`/`Gloria` at
    `joyW`; `Humilitas`/`Poenitentia`/`Pudor` at `sadW`; `Superbia` and
    `Abjectio` at `mindW` (the person); `Desiderium`/`Aemulatio`/`Gratia`/
    `Benevolentia`/`Ira`/`Vindicta`/`Crudelitas`/`Timor`/`Audacia`/
    `Pusillanimitas`/`Consternatio`/`Humanitas`/`Ambitio`/`Luxuria`/`Ebrietas`/
    `Avaritia`/`Libido` at `cupW` (the one desire element, since `Cupiditas` is
    the genus of all of them); `AffectusGeneralis` at `imgW` (the element that
    is an `Idea` and `ideaConfusa`).

    Disclosed: the witness universe `Fw` has two new elements (`cupW` a desire,
    `factumW` a deed); `Homo` is `mindW` and `essentiaDeterminataAdAgendum` is
    `cupW`'s, so `Cupiditas` holds of `cupW`; `Idea` is `imgW`; several
    existing graphs were widened (not narrowed) for the new definitions —
    `Amor` (self-love and thingW→mindW), `Odium` (both directions, for
    `Vindicta`'s *reciproco odio*), `afficiturMente` (cupW added),
    `benefecit`/`malefecit` (the beneficiary/victim `mindW` added),
    `plusJustoSentit`/`minusJustoSentit` (the reflexive `m m` pair added),
    `conatusAdAgendum` and `imaginaturAlterumAffectum` (inhabited now; they
    were `False`). The old eighteen-definition theorem is unaffected by the
    widenings and is restated with the widened disjuncts.

    What it does NOT show (unchanged from the file header): only the
    vocabulary class is instantiated (no axiom stack); the graphs are narrow
    and arbitrary, not textual-adequacy claims. -/
theorem affectusDefinitionesXXVInhabited :
    (∃ a : Fw, AcquiescentiaInSeIpso a) ∧
    (∃ a : Fw, Humilitas a) ∧
    (∃ a : Fw, Poenitentia a) ∧
    (∃ m : Fw, Superbia m) ∧
    (∃ m : Fw, Abjectio m) ∧
    (∃ a : Fw, Gloria a) ∧
    (∃ a : Fw, Pudor a) ∧
    (∃ a : Fw, Desiderium a) ∧
    (∃ a : Fw, Aemulatio a) ∧
    (∃ a : Fw, Gratia a) ∧
    (∃ a : Fw, Benevolentia a) ∧
    (∃ a : Fw, Ira a) ∧
    (∃ a : Fw, Vindicta a) ∧
    (∃ a : Fw, Crudelitas a) ∧
    (∃ a : Fw, Timor a) ∧
    (∃ a : Fw, Audacia a) ∧
    (∃ a : Fw, Pusillanimitas a) ∧
    (∃ a : Fw, Consternatio a) ∧
    (∃ a : Fw, Humanitas a) ∧
    (∃ a : Fw, Ambitio a) ∧
    (∃ a : Fw, Luxuria a) ∧
    (∃ a : Fw, Ebrietas a) ∧
    (∃ a : Fw, Avaritia a) ∧
    (∃ a : Fw, Libido a) ∧
    (∃ i : Fw, AffectusGeneralis i) :=
  ⟨⟨Fw.joyW, rfl, Fw.mindW, rfl, ⟨rfl, Or.inl rfl⟩, rfl⟩,
   ⟨Fw.sadW, rfl, Fw.mindW, rfl, ⟨rfl, Or.inr (Or.inl rfl)⟩, rfl⟩,
   ⟨Fw.sadW, rfl, Fw.mindW, Fw.factumW, ⟨rfl, Or.inr (Or.inl rfl)⟩, ⟨rfl, rfl⟩⟩,
   ⟨Fw.mindW, Or.inl ⟨rfl, Or.inr rfl⟩, ⟨rfl, Or.inr rfl⟩⟩,
   ⟨Fw.mindW, ⟨rfl, Or.inr rfl⟩, Fw.sadW, rfl, ⟨rfl, Or.inr (Or.inl rfl)⟩⟩,
   ⟨Fw.joyW, rfl, Fw.mindW, Fw.thingW, ⟨rfl, Or.inl rfl⟩, ⟨rfl, rfl⟩⟩,
   ⟨Fw.sadW, rfl, Fw.mindW, Fw.thingW, ⟨rfl, Or.inr (Or.inl rfl)⟩, ⟨rfl, rfl⟩⟩,
   ⟨Fw.cupW, ⟨Fw.mindW, rfl, ⟨rfl, rfl⟩⟩, Fw.mindW, Fw.thingW,
     ⟨rfl, Or.inr (Or.inr rfl)⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl, rfl⟩, ⟨rfl, rfl⟩⟩,
   ⟨Fw.cupW, ⟨Fw.mindW, rfl, ⟨rfl, rfl⟩⟩, Fw.mindW, Fw.thingW, Fw.otherW,
     ⟨rfl, Or.inr (Or.inr rfl)⟩, ⟨rfl, Or.inl rfl⟩, ⟨rfl, rfl, rfl⟩⟩,
   ⟨Fw.cupW, ⟨Fw.mindW, rfl, ⟨rfl, rfl⟩⟩, Fw.mindW, Fw.thingW,
     ⟨rfl, Or.inr (Or.inr rfl)⟩, ⟨rfl, rfl⟩, ⟨rfl, Or.inr rfl⟩,
     Or.inr ⟨rfl, rfl⟩⟩,
   ⟨Fw.cupW, ⟨Fw.mindW, rfl, ⟨rfl, rfl⟩⟩, Fw.mindW, Fw.thingW,
     ⟨rfl, Or.inr (Or.inr rfl)⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩,
   ⟨Fw.cupW, ⟨Fw.mindW, rfl, ⟨rfl, rfl⟩⟩, Fw.mindW, Fw.otherW,
     ⟨rfl, Or.inr (Or.inr rfl)⟩, Or.inl ⟨rfl, rfl⟩, ⟨rfl, Or.inl rfl⟩⟩,
   ⟨Fw.cupW, ⟨Fw.mindW, rfl, ⟨rfl, rfl⟩⟩, Fw.mindW, Fw.otherW,
     ⟨rfl, Or.inr (Or.inr rfl)⟩, Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩,
     ⟨rfl, Or.inr rfl⟩, ⟨rfl, Or.inl rfl⟩⟩,
   ⟨Fw.cupW, ⟨Fw.mindW, rfl, ⟨rfl, rfl⟩⟩, Fw.mindW, Fw.thingW,
     ⟨rfl, Or.inr (Or.inr rfl)⟩, Or.inl (Or.inl ⟨rfl, Or.inl rfl⟩),
     ⟨rfl, Or.inr rfl⟩⟩,
   ⟨Fw.cupW, ⟨Fw.mindW, rfl, ⟨rfl, rfl⟩⟩, Fw.mindW, Fw.evilW,
     ⟨rfl, Or.inr (Or.inr rfl)⟩, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩,
   ⟨Fw.cupW, ⟨Fw.mindW, rfl, ⟨rfl, rfl⟩⟩, Fw.mindW, Fw.thingW,
     ⟨rfl, Or.inr (Or.inr rfl)⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩,
   ⟨Fw.cupW, ⟨Fw.mindW, rfl, ⟨rfl, rfl⟩⟩, Fw.mindW,
     ⟨rfl, Or.inr (Or.inr rfl)⟩, ⟨rfl, rfl⟩⟩,
   ⟨Fw.cupW, ⟨Fw.mindW, rfl, ⟨rfl, rfl⟩⟩, Fw.mindW, Fw.evilW,
     ⟨rfl, Or.inr (Or.inr rfl)⟩, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩,
   ⟨Fw.cupW, ⟨Fw.mindW, rfl, ⟨rfl, rfl⟩⟩, Fw.mindW, Fw.thingW, Fw.otherW,
     ⟨rfl, Or.inr (Or.inr rfl)⟩, ⟨rfl, rfl⟩, rfl, ⟨rfl, rfl⟩, rfl⟩,
   ⟨Fw.cupW, rfl, ⟨Fw.mindW, rfl, ⟨rfl, rfl⟩⟩, Fw.mindW, Fw.joyW,
     ⟨rfl, Or.inr (Or.inr rfl)⟩, ⟨rfl, Or.inr rfl⟩,
     rfl, Fw.mindW, Fw.thingW, ⟨rfl, Or.inl rfl⟩, ⟨rfl, rfl⟩⟩,
   ⟨Fw.cupW, rfl, Fw.mindW, Fw.thingW, ⟨rfl, Or.inr (Or.inr rfl)⟩, rfl,
     Or.inl ⟨⟨Fw.mindW, rfl, ⟨rfl, rfl⟩⟩, ⟨rfl, Or.inl rfl⟩⟩⟩,
   ⟨Fw.cupW, rfl, Fw.mindW, Fw.thingW, ⟨rfl, Or.inr (Or.inr rfl)⟩, rfl,
     ⟨⟨Fw.mindW, rfl, ⟨rfl, rfl⟩⟩, ⟨rfl, Or.inl rfl⟩⟩, Or.inl ⟨rfl, Or.inl rfl⟩⟩,
   ⟨Fw.cupW, rfl, Fw.mindW, Fw.thingW, ⟨rfl, Or.inr (Or.inr rfl)⟩, rfl,
     ⟨⟨Fw.mindW, rfl, ⟨rfl, rfl⟩⟩, ⟨rfl, Or.inl rfl⟩⟩, Or.inl ⟨rfl, Or.inl rfl⟩⟩,
   ⟨Fw.cupW, Fw.mindW, Fw.thingW, ⟨rfl, Or.inr (Or.inr rfl)⟩, rfl,
     ⟨⟨Fw.mindW, rfl, ⟨rfl, rfl⟩⟩, ⟨rfl, Or.inl rfl⟩⟩, Or.inl ⟨rfl, Or.inl rfl⟩⟩,
   ⟨Fw.imgW, rfl, rfl, Fw.mindW, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩⟩

end Ethica.Pars3.Models.AffectusWitness

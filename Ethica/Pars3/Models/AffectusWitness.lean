/-
  Spinoza, *Ethica* Pars III — satisfiability witness for the affect
  definitions V–XXIV vocabulary (the seventeen `Pars3World` fields added
  with `Affectuum definitiones` V–XXIV; rows `ont3-*`, definitions rows
  `3ad5`–`3ad24`).

  GAP-46's second standing process rule asks every newly added relation to
  be INHABITED in a committed model. The seventeen fields added with the
  affect definitions are definitional vocabulary (no proposition consumes
  them), so no §5 hypothesis is discharged here; what this witness shows is
  that ALL EIGHTEEN affect definitions are satisfiable — none is
  contradictory or vacuous — on one finite world.

  The universe (`Fw`, eleven elements): `godW` (the substance, base layer
  mirrors the other witnesses); `mindW` (the mind); `bodyW` (its body);
  `joyW` (a joy affect, `Laetitia`); `sadW` (a sadness affect,
  `Tristitia`); `imgW` (an image); `thingW` / `otherW` (things); `qualW`
  (a contemptuous imagination); `evilW` (an evil); `conW` (a conatus).

  What this witness does NOT show (disclosed): it instantiates
  `Pars3World` (with `Pars2World` / `EthicaWorld`) only — NO axiom class
  (`Pars1Axioms`, `CausalAxioms`, `Pars2Axioms`, `Pars2Comprehension`,
  `Pars2Individuation`) is instantiated; it shows joint satisfiability of
  the definitions' vocabulary, not textual adequacy; the fields are
  deliberately narrow graphs (one or two pairs), not claims about
  Spinoza's text.

  Theorems registered (kind `model`, Pars III): `affectusDefinitionesInhabited`.
-/
import Ethica.Pars3.Definitions

namespace Ethica.Pars3.Models.AffectusWitness

open Ethica.Pars1 Ethica.Pars2 Ethica.Pars3
open EthicaWorld Pars2World Pars3World

/-! ## The eleven-element world -/

/-- The witness universe: `godW` (the substance), the mind `mindW`, its
    body `bodyW`, a joy `joyW`, a sadness `sadW`, an image `imgW`, two
    things `thingW` / `otherW`, a contemptuous imagination `qualW`, an
    evil `evilW`, and the conatus `conW`.

    Disclosed type shift at `qualW`: in `Irrisio` (3ad11) `Contemptus q`
    uses Def. V's imagination predicate with `q = qualW` for the Latin's
    *aliquid quod contemnimus* — a despised thing/quality, not an affect;
    `qualW` is an element of the same `Thing` type, so the witness inhabits
    the shifted reading. -/
inductive Fw
  | godW | mindW | bodyW | joyW | sadW | imgW | thingW | otherW | qualW | evilW | conW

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
  toEthicaWorld            := ethicaWorldF
  Cogitatio _              := True
  Extensio _               := True
  Corpus a                 := a = Fw.bodyW
  pertinetEssentiae _ _    := False
  Idea _                   := False
  ideaOf _ _               := False
  intrinsecasVeraeIdeae _  := False
  Vera _                   := False
  duratioIndefinita _      := False
  Perfectio _              := False
  ResSingularis a          := a ≠ Fw.godW
  Homo _                   := False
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
  essentiaDeterminataAdAgendum _ _ := False
  destruit _ _                     := False
  causaExterna _ _                 := False
  inEodemSubjecto _ _              := False
  conatus _ _                      := False
  estActualisEssentia _ _          := False
  tempusFinitumInvolvit _          := False
  conscius _ _                     := False
  secluditExistentiam _ _          := False
  conatusAdImaginandum _ _         := False
  conatusAdRecordandum _ _         := False
  simulAffecta _ _ _               := False
  afficiturMente m a               := m = Fw.mindW ∧ (a = Fw.joyW ∨ a = Fw.sadW)
  recordatur _ _                   := False
  causaPerAccidens y a             := (y = Fw.otherW ∧ a = Fw.joyW) ∨
    (y = Fw.otherW ∧ a = Fw.sadW)
  causaPerSe _ _                   := False
  similis y m                      := y = Fw.otherW ∧ m = Fw.mindW
  Amor m x                         := m = Fw.mindW ∧ x = Fw.thingW
  Odium m x                        := m = Fw.mindW ∧ x = Fw.otherW
  imagoRei i x                     := i = Fw.imgW ∧ x = Fw.thingW
  junctaImaginiTemporis i          := i = Fw.imgW
  affectusExImagine m a i          := m = Fw.mindW ∧
    (a = Fw.joyW ∨ a = Fw.sadW) ∧ i = Fw.imgW
  idemImagoEtConstitutio _ _       := False
  imaginatur m x                   := (m = Fw.mindW ∧ x = Fw.otherW) ∨
    (m = Fw.mindW ∧ x = Fw.evilW)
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
  imaginatioParumTangens a         := a = Fw.qualW
  imaginaturInesse m q x           := m = Fw.mindW ∧ q = Fw.qualW ∧ x = Fw.otherW
  inconstans a                     := a = Fw.joyW ∨ a = Fw.sadW
  dubitatDeEventu m x              := m = Fw.mindW ∧ x = Fw.thingW
  causaDubitandiSublata m x        := m = Fw.mindW ∧ x = Fw.thingW
  imagoReiPraeteritae i            := i = Fw.imgW
  praeterSpemEvenit x              := x = Fw.thingW
  Malum e                          := e = Fw.evilW
  evenit e y                       := e = Fw.evilW ∧ y = Fw.otherW
  benefecit x y                    := x = Fw.thingW ∧ y = Fw.otherW
  malefecit x y                    := x = Fw.otherW ∧ y = Fw.thingW
  plusJustoSentit m x              := m = Fw.mindW ∧ x = Fw.thingW
  minusJustoSentit m x             := m = Fw.mindW ∧ x = Fw.otherW
  contristaturExAlteriusFelicitate m x := m = Fw.mindW ∧ x = Fw.otherW
  gaudetExAlteriusMalo m x         := m = Fw.mindW ∧ x = Fw.otherW
  gaudetExAlteriusBono m x         := m = Fw.mindW ∧ x = Fw.thingW
  contristaturExAlteriusMalo m x   := m = Fw.mindW ∧ x = Fw.thingW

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
   ⟨Fw.mindW, Fw.thingW, ⟨rfl, rfl⟩, rfl⟩,
   ⟨Fw.joyW, rfl, Fw.mindW, Fw.otherW, Fw.qualW,
     ⟨rfl, Or.inl rfl⟩, ⟨rfl, rfl⟩, rfl, ⟨rfl, rfl, rfl⟩⟩,
   ⟨Fw.joyW, rfl, Or.inl rfl, Fw.mindW, Fw.thingW, Fw.imgW,
     ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inl rfl, rfl⟩, ⟨rfl, rfl⟩, rfl,
     ⟨rfl, rfl⟩⟩,
   ⟨Fw.sadW, rfl, Or.inr rfl, Fw.mindW, Fw.thingW, Fw.imgW,
     ⟨rfl, Or.inr rfl⟩, ⟨rfl, Or.inr rfl, rfl⟩, ⟨rfl, rfl⟩, rfl,
     ⟨rfl, rfl⟩⟩,
   ⟨Fw.joyW, rfl, Fw.mindW, Fw.thingW, Fw.imgW,
     ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inl rfl, rfl⟩, ⟨rfl, rfl⟩, rfl,
     ⟨rfl, rfl⟩⟩,
   ⟨Fw.sadW, rfl, Fw.mindW, Fw.thingW, Fw.imgW,
     ⟨rfl, Or.inr rfl⟩, ⟨rfl, Or.inr rfl, rfl⟩, ⟨rfl, rfl⟩, rfl,
     ⟨rfl, rfl⟩⟩,
   ⟨Fw.joyW, rfl, Fw.mindW, Fw.thingW, Fw.imgW,
     ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inl rfl, rfl⟩, ⟨rfl, rfl⟩, rfl, rfl⟩,
   ⟨Fw.sadW, rfl, Fw.mindW, Fw.thingW, Fw.imgW,
     ⟨rfl, Or.inr rfl⟩, ⟨rfl, Or.inr rfl, rfl⟩, ⟨rfl, rfl⟩, rfl, rfl⟩,
   ⟨Fw.sadW, rfl, Fw.mindW, Fw.otherW, Fw.evilW,
     ⟨rfl, Or.inr rfl⟩, Or.inl ⟨rfl, rfl⟩, ⟨rfl, rfl⟩,
     Or.inr ⟨rfl, rfl⟩, rfl, ⟨rfl, rfl⟩⟩,
   ⟨Fw.mindW, Fw.thingW, ⟨rfl, rfl⟩, ⟨Fw.otherW, rfl, rfl⟩⟩,
   ⟨Fw.mindW, Fw.otherW, ⟨rfl, rfl⟩, ⟨Fw.thingW, rfl, rfl⟩⟩,
   ⟨Fw.mindW, Fw.thingW, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩,
   ⟨Fw.mindW, Fw.otherW, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩,
   ⟨Fw.mindW, Fw.otherW, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩,
   ⟨Fw.mindW, Fw.thingW, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩⟩

end Ethica.Pars3.Models.AffectusWitness

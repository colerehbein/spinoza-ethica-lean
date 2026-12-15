/-
  Spinoza, *Ethica* Pars III — non-vacuity witness for P3p6's expression
  premise (`hexprAttributi`), on the Pars I expression world `Ew`.

  Companion to `Ethica/Pars1/Models/ExpressionWitness.lean`, which
  proves `exprimit` INHABITED and discharges 1p25c's `hmodiExprimit`
  non-vacuously. This file extends the same two-element world to
  `Pars2World` / `Pars3World` and then INVOKES `prop_36` on it, so that:

  - `hexprAttributi : ∃ a, Attribute a g ∧ exprimit x a` is satisfied at
    `(x, g) = (modus, god)` with `exprimit` genuinely inhabited (not
    `False.elim`);
  - the theorem's conclusion `∃ c, conatus c x` is INHABITED, so the
    whole signature is shown jointly satisfiable rather than being
    vacuously true of a world where `conatus` is empty.

  What this witness does NOT show (disclosed):
  - `destruit` is empty here, so `hessentia` and the *sed contra*
    (`hopponit`) are VACUOUS on this world: P3p4's relation is not
    exercised, and `opponitur` is consequently unexercised. The witness
    targets the expression premise (step 1), which is what the review
    finding was about;
  - `exprimitPotentiam` is read `True` (every thing expresses the power
    determinately) and `conatus` `True`: on a two-element world these
    are non-discriminating maximal readings, so the step-2 bridge is
    satisfied by construction, not by content;
  - no attribute distinction, no divine-power term, no essence-as-Thing
    layer exists here (D20/D21; GAP-48's resolution path).

  Theorems registered (kind `model`, pars 3): `modusResSingularis`,
  `exprimitPotentiamHolds`, `witness_3p6`.
-/
import Ethica.Pars1.Models.ExpressionWitness
import Ethica.Pars3.Propositions

namespace Ethica.Pars3.Models.ExpressionWitness

open Ethica.Pars1 Ethica.Pars2 Ethica.Pars3 Ethica.Pars1.Models.ExpressionWitness
open EthicaWorld Pars2World Pars3World

/-! ## The Pars II layer over `Ew` -/

/-- `Pars2World` on `Ew`: the base `EthicaWorld` is the expression
    witness's (`toEthicaWorld := ethicaWorldE`), and the Pars II
    vocabulary is kept minimal — `modus` is the only particular thing,
    the mind-side and corpuscular vocabulary is empty. Nothing here is
    read non-trivially except `ResSingularis` (which the invocation
    needs) and `ideaOf` (which no theorem here consumes). -/
instance pars2WorldE : Pars2World Ew where
  -- GAP-67: the Part II closing block's five vocabulary fields — read
  -- `False` in this world (not inhabited here; width unchanged).
  confusa _ := False
  Falsa _ := False
  formaFalsitatis _ := False
  cognitioDurationis _ _ := False
  distinguitVerumAFalso _ := False
  toEthicaWorld            := ethicaWorldE
  Cogitatio _              := True
  Extensio _               := True
  Corpus x                 := x = Ew.modus
  pertinetEssentiae _ _    := False
  Idea _                   := True
  ideaOf i _               := i = Ew.god
  intrinsecasVeraeIdeae _  := True
  duratioIndefinita _      := False
  Perfectio _              := True
  ResSingularis x          := x ≠ Ew.god
  Homo _                   := False
  ModusCogitandi _         := True
  Affectus _               := False
  inEodemIndividuo _ _     := False
  afficitur c _            := c = Ew.modus
  percipitur _             := False
  Mens _                   := False
  CorpusHumanum _          := False
  parsCorporis _ _         := False
  Fluidum _                := False
  Molle _                  := False
  Durum _                  := False
  afficiturExterno _ _     := False
  indigetAdConservandum _ _ := False
  ExternumAd y c           := y ≠ c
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
  -- the 2p32 truth predicate (row ont2-Vera): empty on this world —
  -- this witness is the Pars III expression one (disclosed).
  Vera _ := False
  -- Aversion relation (row ont-aversatur, Pars II–III layer): empty on this
  -- world — this witness is the Pars III expression one (disclosed).
  aversatur _ _ := False
  secluditExistentiam _ _          := False
  recordatur _ _                   := False
  imaginatur _ _                   := False
  -- GAP-66 (P2p14–18, P2p24–27): the six new Pars II vocabulary fields, empty on this world (disclosed).
  aptaAdPluraPercipiendum _ := False
  compositaExPluribusIdeis _ := False
  involvitNaturam _ _ := False
  involvitCognitionemAdequatam _ _ := False
  utPraesensContemplatur _ _ := False
  simulAffectumSemel _ _ _ := False

/-! ## The Pars III layer over `Ew` -/

/-- `Pars3World` on `Ew`. `destruit` is empty (so P3p4's premise and the
    *sed contra* are vacuous — disclosed in the header), `causaExterna`
    total, `exprimitPotentiam` total and `conatus` total — the last two
    are exactly what the invocation needs to make the conclusion
    inhabited rather than vacuously true. `opponitur` stays empty: with
    nothing destroying anything it could not be exercised anyway. -/
instance pars3WorldE : Pars3World Ew where
  toPars2World := pars2WorldE
  CausaAdequata _ _                := False
  CausaInadaequata _ _             := False
  affectioCorporis _ _             := False
  augetPotentiam _ _               := False
  minuitPotentiam _ _              := False
  transitioAdMajoremPerfectionem _ := False
  transitioAdMinoremPerfectionem _ := False
  imaginatioDefixa _               := False
  determinat _ _                   := False
  oriturEx _ _                     := False
  essentiaDeterminataAdAgendum _ _ := False
  destruit _ _                     := False
  causaExterna _ _                 := True
  inEodemSubjecto _ _              := False
  conatus _ _                      := True
  estActualisEssentia _ _          := False
  tempusFinitumInvolvit _          := False
  conscius _ _                     := False
  conatusAdImaginandum _ _         := False
  conatusAdRecordandum _ _         := False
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
  exprimitPotentiam _              := True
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

/-- `modus` is a singular thing on this world (`ResSingularis x` is
    `x ≠ Ew.god`) — the antecedent `hres` of P3p6 is occupied. -/
theorem modusResSingularis : ResSingularis Ew.modus := modus_ne_god

/-- `exprimitPotentiam Ew.modus` holds — the predicate P3p6 DERIVES
    (`exprimitPotentiam x` is a conclusion, not a premise) is itself
    inhabited here, so the derived step is not an empty slot. -/
theorem exprimitPotentiamHolds : exprimitPotentiam Ew.modus := trivial

/-- **P3p6 fires non-vacuously.** `prop_36_unaquaequeResConatur` is
    instantiated at `x = modus` and `g = god hexists`, with
    `hexprAttributi` discharged by `hexprAttributiHolds` (the relation
    is INHABITED there) and `hg : IsGod g` by `isGodE` through
    `godAt`. The conclusion `∃ c, conatus c Ew.modus` is a witness, not
    `False.elim`: `conatus` is total on this world, and the mode `modus`
    is the thing that expresses God's attribute. -/
theorem witness_3p6 : ∃ c : Ew, conatus c Ew.modus :=
  prop_36_unaquaequeResConatur
    (x := Ew.modus) (g := Pars1.god ⟨Ew.god, isGodE⟩)
    (hres := modusResSingularis)
    (hessentia := fun h => h)
    (hexterne := fun _ _ h => h.elim)
    (hopponit := fun _ _ _ _ _ h => h.elim)
    (hg := (godAt ⟨Ew.god, isGodE⟩).symm ▸ (isGodE : IsGod Ew.god))
    (hexprAttributi := hexprAttributiHolds ⟨Ew.god, isGodE⟩)
    (hpotentiaExprimit := fun _ _ _ _ => trivial)
    (hcomm := fun _ => ⟨Ew.god, fun _ _ => trivial⟩)

/-- Sanity: the conclusion of `witness_3p6` is inhabited by `god`'s
    endeavour at the mode — a concrete `c`, not an empty existential. -/
example : conatus Ew.god Ew.modus := trivial

end Ethica.Pars3.Models.ExpressionWitness

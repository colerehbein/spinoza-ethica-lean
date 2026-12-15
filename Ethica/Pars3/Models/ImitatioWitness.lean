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

  The witness universe (`Iw`, seven elements): `godW` (the substance),
  `mindW`, `otherW` (another man), `thingW` (the object/content), `conW`
  (the mind's conatus), `affectW` and `affectSimW` (two affects, the second
  similar to the first).

  What this witness does NOT show (disclosed): it instantiates
  `Pars3World` (with the `Pars2World` / `EthicaWorld` it extends) only — no
  axiom class is instantiated, so it shows the propositions' signatures are
  jointly satisfiable with inhabited vocabulary, not that the world satisfies
  the committed axiom register; the bridges hold by the graph chosen, not by
  content; one pair per relation only.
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
  freelyExistent a              := a = Iw.godW
  constrained a                 := a ≠ Iw.godW
  eternal a                     := a = Iw.godW
  objContinetur _ _             := False
  refertur _ _                  := False

/-! ## The Pars II layer -/

instance pars2WorldI : Pars2World Iw where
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
  oriturEx _ _                     := False
  essentiaDeterminataAdAgendum _ _ := False
  destruit _ _                     := False
  causaExterna _ _                 := False
  inEodemSubjecto _ _              := False
  conatus a b                      := a = Iw.conW ∧ b = Iw.mindW
  estActualisEssentia _ _          := False
  tempusFinitumInvolvit _          := False
  conscius a b                     := a = Iw.mindW ∧ b = Iw.mindW
  secluditExistentiam _ _          := False
  conatusAdImaginandum _ _         := False
  conatusAdRecordandum _ _         := False
  simulAffecta _ _ _               := False
  afficiturMente _ a               := a = Iw.affectSimW
  recordatur _ _                   := False
  causaPerAccidens _ _             := False
  causaPerSe _ _                   := False
  similis a b                      := b = Iw.mindW ∨ b = Iw.affectW ∨
    a = Iw.affectSimW
  Amor a b                         := a = Iw.mindW ∧ b = Iw.thingW
  Odium _ _                        := False
  imagoRei _ _                     := False
  junctaImaginiTemporis _          := False
  affectusExImagine _ _ _          := False
  idemImagoEtConstitutio _ _       := False
  imaginatur m x                   := m = Iw.mindW ∧
    (x = Iw.thingW ∨ x = Iw.otherW ∨ x = Iw.mindW)
  ponitExistentiam _ _             := False
  imaginaturAlterumAffectum m x a  := m = Iw.mindW ∧
    (x = Iw.thingW ∨ x = Iw.otherW ∨ x = Iw.mindW) ∧ a = Iw.affectW
  causaExternaAffectus _ _         := False
  opponitur _ _                    := False
  exprimitPotentiam _              := False
  conatusAdAffirmandum k _         := k = Iw.conW
  conatusAdNegandum k _            := k = Iw.conW
  conducitAdLaetitiam x            := x = Iw.thingW
  conducitAdTristitiam x           := x = Iw.thingW
  conatusAdPromovendum k _         := k = Iw.conW
  conatusAdAmovendum k _           := k = Iw.conW
  aspicitCumLaetitia h x           := h = Iw.otherW ∧ x = Iw.thingW
  conatusAdAgendum k _             := k = Iw.conW
  causaInternaAffectus _ a         := a = Iw.affectSimW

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

/-- **P3p27 fires non-vacuously**: `similis` and `afficiturMente` are
    inhabited and the imitation bridge returns the real pair
    `(affectSimW, affectSimW)`. -/
theorem witness_327 :
    ∃ b : Iw, afficiturMente Iw.mindW b ∧ similis b Iw.affectW :=
  prop_327_imitatioAffectuum Iw.mindW Iw.otherW Iw.affectW
    (Or.inl rfl)
    ⟨fun h => Iw.noConfusion h.2, fun h => h⟩
    ⟨rfl, Or.inr (Or.inl rfl), rfl⟩
    (fun _ _ _ _ _ => ⟨Iw.affectSimW, rfl, Or.inr (Or.inr rfl)⟩)

/-- **P3p28 fires non-vacuously** with the four P3p28 fields inhabited. -/
theorem witness_328 :
    (∃ k : Iw, conatusAdPromovendum k Iw.thingW) ∧
      (∃ k' : Iw, conatusAdAmovendum k' Iw.thingW) :=
  prop_328_promovereAmovere Iw.mindW Iw.thingW Iw.thingW
    ⟨rfl, Or.inl rfl⟩ rfl
    ⟨rfl, Or.inl rfl⟩ rfl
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
      ⟨Iw.affectSimW, Or.inr rfl, rfl, rfl⟩)
    (fun _ _ _ _ _ _ _ _ =>
      ⟨Iw.affectSimW, Or.inr rfl, rfl, rfl⟩)

end Ethica.Pars3.Models.ImitatioWitness

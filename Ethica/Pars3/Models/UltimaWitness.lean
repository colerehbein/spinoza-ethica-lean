/-
  Spinoza, *Ethica* Pars III — non-vacuity witness for the last ten
  propositions (P3p50–P3p59, GAP-54 / D30) and the one new vocabulary field
  they add (`ponitPotentiam`).

  GAP-46's second standing process rule requires a newly added relation to be
  INHABITED in a committed model and to satisfy a theorem's hypothesis
  non-vacuously. This file supplies a fresh nine-element world where the new
  field `ponitPotentiam` is non-empty and invokes all ten propositions so
  their bridges are discharged with real witnesses.

  Why a fresh world rather than an extension of `ImitatioWitness.lean`:
  P3p58/P3p59 need a JOY affect and a DESIRE affect that are actions
  (`Actio m x := Affectus x ∧ CausaAdequata m x`) and P3p59's bridge needs a
  SAD affect that is not an action — two requirements the earlier world
  (where `Laetitia` and `Tristitia` hold of the same two elements) cannot
  satisfy at once. Here `Laetitia = {joyW, joyW2}` and `Tristitia = {sadW}`
  are disjoint, and `CausaAdequata` covers `{joyW, joyW2, conW}` only, so the
  distinction is a deliberate graph choice on this witness, not a content
  claim.

  The witness universe (`Uw`, nine elements): `godW` (the substance),
  `mindW` and `mind2W` (two minds), `otherW` (another man, the sole `Homo`),
  `thingW` (the object/content), `conW` (the mind's conatus, the sole
  `Cupiditas`), `joyW` / `joyW2` (two joys) and `sadW` (sadness).

  What this witness does NOT show (disclosed): it instantiates `Pars3World`
  (with the `Pars2World` / `EthicaWorld` it extends) only — no axiom class is
  instantiated, so it shows the propositions' signatures are jointly
  satisfiable with inhabited vocabulary, not that the world satisfies the
  committed axiom register; the bridges hold by the graph chosen, not by
  content; one representative witness per proposition, no claim of textual
  adequacy. `imaginatur` is inhabited only on `mindW` (self-imagination
  included, for P3p53); `afficiturMente` is non-total by design (mindW sees
  joyW/sadW, mind2W sees joyW2, otherW sees sadW) so that P3p57's
  "distinct essences ⇒ distinct affects" bridge is dischargeable.
-/
import Ethica.Pars3.Propositions

namespace Ethica.Pars3.Models.UltimaWitness

open Ethica.Pars1 Ethica.Pars2 Ethica.Pars3
open EthicaWorld Pars2World Pars3World

/-! ## The nine-element world -/

inductive Uw
  | godW | mindW | mind2W | otherW | thingW | conW | joyW | joyW2 | sadW

/-! ## The base layer (`EthicaWorld`) -/

instance ethicaWorldU : EthicaWorld Uw where
  inItself a                    := a = Uw.godW
  perSeConceived a              := a = Uw.godW
  involvesExistence a           := a = Uw.godW
  natureRequiresExistence a     := a = Uw.godW
  inAnother a                   := a ≠ Uw.godW
  conceivedThroughAnother a     := a ≠ Uw.godW
  limitedBy _ _                 := False
  intellectPerceivesAsEssence _ a := a = Uw.godW
  absolutelyInfinite a          := a = Uw.godW
  expressesEternalEssence _     := True
  exprimit _ _                  := False
  freelyExistent a              := a = Uw.godW
  constrained a                 := a ≠ Uw.godW
  eternal a                     := a = Uw.godW
  objContinetur _ _             := False
  refertur _ _                  := False

/-! ## The Pars II layer -/

instance pars2WorldU : Pars2World Uw where
  -- GAP-67: the Part II closing block's five vocabulary fields — read
  -- `False` in this world (not inhabited here; width unchanged).
  confusa _ := False
  Falsa _ := False
  formaFalsitatis _ := False
  cognitioDurationis _ _ := False
  distinguitVerumAFalso _ := False
  toEthicaWorld            := ethicaWorldU
  Cogitatio _              := True
  Extensio _               := True
  Corpus a                 := a = Uw.thingW
  pertinetEssentiae _ _    := False
  Idea _                   := False
  ideaOf _ _               := False
  intrinsecasVeraeIdeae _  := False
  Vera _                   := False
  duratioIndefinita _      := False
  Perfectio _              := False
  ResSingularis a          := a ≠ Uw.godW
  Homo a                   := a = Uw.otherW
  ModusCogitandi _         := False
  Affectus a               := a = Uw.joyW ∨ a = Uw.joyW2 ∨
    a = Uw.sadW ∨ a = Uw.conW
  inEodemIndividuo _ _     := False
  afficitur _ _            := False
  percipitur _             := False
  Mens a                   := a = Uw.mindW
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
  recordatur m x                   := m = Uw.mindW ∧
    (x = Uw.thingW ∨ x = Uw.otherW ∨ x = Uw.mindW)
  imaginatur m x                   := m = Uw.mindW ∧
    (x = Uw.thingW ∨ x = Uw.otherW ∨ x = Uw.mindW)
  -- GAP-66 (P2p14–18, P2p24–27): the six new Pars II vocabulary fields, empty on this world (disclosed).
  aptaAdPluraPercipiendum _ := False
  compositaExPluribusIdeis _ := False
  involvitNaturam _ _ := False
  involvitCognitionemAdequatam _ _ := False
  utPraesensContemplatur _ _ := False
  simulAffectumSemel _ _ _ := False

/-! ## The Pars III layer -/

instance pars3WorldU : Pars3World Uw where
  toPars2World := pars2WorldU
  CausaAdequata a b                := a = Uw.mindW ∧
    (b = Uw.joyW ∨ b = Uw.joyW2 ∨ b = Uw.conW)
  CausaInadaequata _ _             := False
  affectioCorporis _ _             := False
  augetPotentiam _ _               := False
  minuitPotentiam _ _              := False
  transitioAdMajoremPerfectionem a := a = Uw.joyW ∨ a = Uw.joyW2
  transitioAdMinoremPerfectionem a := a = Uw.sadW
  imaginatioDefixa a               := a = Uw.thingW ∨ a = Uw.otherW ∨
    a = Uw.mindW
  determinat _ _                   := False
  oriturEx _ _                     := False
  essentiaDeterminataAdAgendum x h := x = Uw.conW ∧ h = Uw.otherW
  destruit _ _                     := False
  causaExterna _ _                 := False
  inEodemSubjecto _ _              := False
  conatus a b                      := a = Uw.conW ∧ b = Uw.mindW
  estActualisEssentia c x          := (c = Uw.mindW ∧ x = Uw.mindW) ∨
    (c = Uw.mind2W ∧ x = Uw.mind2W)
  tempusFinitumInvolvit _          := False
  conscius _ _                     := False
  conatusAdImaginandum k x         := k = Uw.conW ∧ x = Uw.thingW
  conatusAdRecordandum _ _         := False
  simulAffecta _ _ _               := False
  afficiturMente m a               := (m = Uw.mindW ∧
      (a = Uw.joyW ∨ a = Uw.sadW)) ∨ (m = Uw.mind2W ∧ a = Uw.joyW2) ∨
    (m = Uw.otherW ∧ a = Uw.sadW)
  causaPerAccidens _ a             := a = Uw.joyW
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
  causaExternaAffectus x a         :=
    (x = Uw.thingW ∧ (a = Uw.joyW ∨ a = Uw.sadW)) ∨
    (x = Uw.otherW ∧ (a = Uw.joyW2 ∨ a = Uw.sadW)) ∨
    (x = Uw.conW ∧ (a = Uw.joyW ∨ a = Uw.sadW))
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
  ponitPotentiam x m               := x = Uw.thingW ∧
    (m = Uw.mindW ∨ m = Uw.mind2W)
  imaginatioParumTangens _         := False
  imaginaturInesse _ _ _           := False
  inconstans _                     := False
  dubitatDeEventu _ _              := False
  causaDubitandiSublata _ _        := False
  imagoReiPraeteritae _            := False
  praeterSpemEvenit _              := False
  Malum _                          := False
  evenit _ _                       := False
  benefecit _ _                    := False
  malefecit _ _                    := False
  plusJustoSentit _ _              := False
  minusJustoSentit _ _             := False
  contristaturExAlteriusFelicitate _ _ := False
  gaudetExAlteriusMalo _ _         := False
  gaudetExAlteriusBono _ _         := False
  contristaturExAlteriusMalo _ _   := False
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

/-- The new `ponitPotentiam` field is INHABITED on `Uw`. -/
theorem ponitPotentiamInhabited : ∃ x m : Uw, ponitPotentiam x m :=
  ⟨Uw.thingW, Uw.mindW, rfl, Or.inl rfl⟩

/-! ### Helper characterisations of the finite graph (private) -/

private theorem cea_thingW {a : Uw} (h : causaExternaAffectus Uw.thingW a) :
    a = Uw.joyW ∨ a = Uw.sadW := by
  rcases h with ⟨_, h⟩ | ⟨h, _⟩ | ⟨h, _⟩
  · exact h
  · cases h
  · cases h

private theorem cea_otherW {a : Uw}
    (h : causaExternaAffectus Uw.otherW a) :
    a = Uw.joyW2 ∨ a = Uw.sadW := by
  rcases h with ⟨h, _⟩ | ⟨_, h⟩ | ⟨h, _⟩
  · cases h
  · exact h
  · cases h

private theorem am_mindW {a : Uw} (h : afficiturMente Uw.mindW a) :
    a = Uw.joyW ∨ a = Uw.sadW := by
  rcases h with ⟨_, h⟩ | ⟨h, _⟩ | ⟨h, _⟩
  · exact h
  · cases h
  · cases h

private theorem am_mind2W {a : Uw} (h : afficiturMente Uw.mind2W a) :
    a = Uw.joyW2 := by
  rcases h with ⟨h, _⟩ | ⟨_, h⟩ | ⟨h, _⟩
  · cases h
  · exact h
  · cases h

/-- **P3p50 fires non-vacuously**: `causaPerAccidens` is inhabited and the
    bridge returns a joy affect for `thingW`. -/
theorem witness_350 :
    ∃ a : Uw, (Laetitia a ∨ Tristitia a) ∧ causaPerAccidens Uw.thingW a :=
  prop_350_resPerAccidensSpeiMetus Uw.thingW
    (fun _ => ⟨Uw.joyW, Or.inl (Or.inl rfl), rfl⟩)

/-- **P3p51 fires non-vacuously**: `mindW` and `otherW` are affected
    differently by `conW`, and `mindW` is affected by two distinct affects of
    `conW`. -/
theorem witness_351 :
    (∃ m1 m2 a b : Uw, m1 ≠ m2 ∧
      afficiturMente m1 a ∧ causaExternaAffectus Uw.conW a ∧
      afficiturMente m2 b ∧ causaExternaAffectus Uw.conW b ∧ a ≠ b) ∧
    (∃ a b : Uw,
      afficiturMente Uw.mindW a ∧ causaExternaAffectus Uw.conW a ∧
      afficiturMente Uw.mindW b ∧ causaExternaAffectus Uw.conW b ∧ a ≠ b) :=
  prop_351_diversimodeAffici Uw.mindW Uw.conW
    ⟨Uw.mindW, Uw.otherW, Uw.joyW, Uw.sadW,
      (fun h => by cases h),
      Or.inl ⟨rfl, Or.inl rfl⟩,
      Or.inr (Or.inr ⟨rfl, Or.inl rfl⟩),
      Or.inr (Or.inr ⟨rfl, rfl⟩),
      Or.inr (Or.inr ⟨rfl, Or.inr rfl⟩),
      (fun h => by cases h)⟩
    ⟨Uw.joyW, Uw.sadW,
      Or.inl ⟨rfl, Or.inl rfl⟩,
      Or.inr (Or.inr ⟨rfl, Or.inl rfl⟩),
      Or.inl ⟨rfl, Or.inr rfl⟩,
      Or.inr (Or.inr ⟨rfl, Or.inr rfl⟩),
      (fun h => by cases h)⟩

/-- **P3p52 fires non-vacuously**: the common object `thingW` sends the mind
    to another recorded object, the singular object `otherW` fixes the mind. -/
theorem witness_352 :
    (∃ z : Uw, recordatur Uw.mindW z ∧ z ≠ Uw.thingW) ∧
      imaginatioDefixa Uw.otherW :=
  prop_352_contemplatioBrevis Uw.mindW Uw.thingW Uw.otherW
    ⟨rfl, Or.inl rfl⟩
    ⟨rfl, Or.inr (Or.inl rfl)⟩
    (fun m' x' him => by
      rcases him with ⟨rfl, hx⟩
      rcases hx with rfl | rfl | rfl
      · exact ⟨Uw.otherW, ⟨rfl, Or.inr (Or.inl rfl)⟩, (fun h => by cases h)⟩
      · exact ⟨Uw.thingW, ⟨rfl, Or.inl rfl⟩, (fun h => by cases h)⟩
      · exact ⟨Uw.thingW, ⟨rfl, Or.inl rfl⟩, (fun h => by cases h)⟩)
    (fun m' y' him => by
      rcases him with ⟨_, hy⟩
      rcases hy with h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr h))

/-- **P3p53 fires non-vacuously**: `imaginatur mindW mindW` holds and the
    bridge returns the joy `joyW`. -/
theorem witness_353 : ∃ j : Uw, Laetitia j :=
  prop_353_mensSeContemplatur Uw.mindW rfl
    ⟨rfl, Or.inr (Or.inr rfl)⟩
    (fun _ _ _ => ⟨Uw.joyW, Or.inl rfl⟩)

/-- **P3p54 fires non-vacuously** with `ponitPotentiam` inhabited: the
    mind's conatus `conW` imagines only `thingW`, which posits its power. -/
theorem witness_354 :
    ∃ k : Uw, conatus k Uw.mindW ∧
      ∀ x' : Uw, conatusAdImaginandum k x' → ponitPotentiam x' Uw.mindW :=
  prop_354_mensPotentiamImaginatur Uw.mindW
    ⟨Uw.conW, rfl, rfl⟩
    (fun _ _ _ hci => by
      rcases hci with ⟨_, hx⟩
      exact ⟨hx, Or.inl rfl⟩)

/-- **P3p55 consumes P3p354 and fires non-vacuously**: the sadness is
    `sadW`. -/
theorem witness_355 : ∃ s : Uw, Tristitia s :=
  prop_355_impotentiaTristitia Uw.mindW rfl
    ⟨Uw.conW, rfl, rfl⟩
    (fun _ _ _ hci => by
      rcases hci with ⟨_, hx⟩
      exact ⟨hx, Or.inl rfl⟩)
    ⟨rfl, Or.inr (Or.inr rfl)⟩
    (fun _ _ hm _ _ _ => by
      rcases hm with rfl
      exact ⟨Uw.sadW, rfl⟩)

/-- **P3p56 fires non-vacuously**: two joy affects with distinct external
    cause-objects are distinct. -/
theorem witness_356 : Uw.joyW ≠ Uw.joyW2 :=
  prop_356_speciesAffectuum Uw.thingW Uw.otherW Uw.joyW Uw.joyW2
    (Or.inl rfl)
    (Or.inl ⟨rfl, Or.inl rfl⟩)
    (Or.inr rfl)
    (Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩))
    (fun h => by cases h)
    (fun a' b' hla hlb hca hcb _ => by
      rcases cea_thingW hca with rfl | rfl
      · rcases cea_otherW hcb with rfl | rfl
        · intro h; cases h
        · rcases hlb with h | h <;> cases h
      · rcases hla with h | h <;> cases h)

/-- **P3p57 fires non-vacuously**: distinct actual essences (`mindW`,
    `mind2W`) carry distinct affects (`joyW`, `joyW2`). -/
theorem witness_357 : Uw.joyW ≠ Uw.joyW2 :=
  prop_357_affectusProEssentia Uw.mindW Uw.mind2W Uw.mindW Uw.mind2W
    Uw.joyW Uw.joyW2
    (Or.inl ⟨rfl, rfl⟩)
    (Or.inr ⟨rfl, rfl⟩)
    (Or.inl ⟨rfl, Or.inl rfl⟩)
    (Or.inr (Or.inl ⟨rfl, rfl⟩))
    (fun h => by cases h)
    (fun x' y' e' f' a' b' hx hy ha hb hne => by
      rcases hx with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
        rcases hy with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact absurd rfl hne
      · rcases am_mindW ha with rfl | rfl <;>
          rcases am_mind2W hb with rfl
        all_goals intro h; cases h
      · rcases am_mind2W ha with rfl <;>
          rcases am_mindW hb with rfl | rfl
        all_goals intro h; cases h
      · exact absurd rfl hne)

/-- **P3p58 consumes P3p353 and fires non-vacuously**: `joyW` is a joy action
    and `conW` a desire action of `mindW`. -/
theorem witness_358 :
    (∃ j : Uw, Laetitia j ∧ Actio Uw.mindW j) ∧
      (∃ c : Uw, Cupiditas c ∧ Actio Uw.mindW c) :=
  prop_358_laetitiaCupiditasActio Uw.mindW rfl
    ⟨rfl, Or.inr (Or.inr rfl)⟩
    (fun _ _ _ => ⟨Uw.joyW, Or.inl rfl⟩)
    (fun _ _ hm _ hlj => by
      rcases hm with rfl
      rcases hlj with rfl | rfl
      · exact ⟨Or.inl rfl, rfl, Or.inl rfl⟩
      · exact ⟨Or.inr (Or.inl rfl), rfl, Or.inr (Or.inl rfl)⟩)
    (fun _ hm => by
      rcases hm with rfl
      exact ⟨Uw.conW, ⟨Uw.otherW, rfl, rfl, rfl⟩,
        Or.inr (Or.inr (Or.inr rfl)), rfl, Or.inr (Or.inr rfl)⟩)

/-- **P3p59 consumes P3p358 and fires non-vacuously**: the only active
    affects of `mindW` are joy or desire; `sadW` is not an action. -/
theorem witness_359 :
    (∀ a : Uw, Actio Uw.mindW a → (Laetitia a ∨ Cupiditas a)) ∧
      ((∃ j : Uw, Laetitia j ∧ Actio Uw.mindW j) ∧
       (∃ c : Uw, Cupiditas c ∧ Actio Uw.mindW c)) :=
  prop_359_nulliAliiAffectus Uw.mindW rfl
    ⟨rfl, Or.inr (Or.inr rfl)⟩
    (fun _ _ _ => ⟨Uw.joyW, Or.inl rfl⟩)
    (fun _ _ hm _ hlj => by
      rcases hm with rfl
      rcases hlj with rfl | rfl
      · exact ⟨Or.inl rfl, rfl, Or.inl rfl⟩
      · exact ⟨Or.inr (Or.inl rfl), rfl, Or.inr (Or.inl rfl)⟩)
    (fun _ hm => by
      rcases hm with rfl
      exact ⟨Uw.conW, ⟨Uw.otherW, rfl, rfl, rfl⟩,
        Or.inr (Or.inr (Or.inr rfl)), rfl, Or.inr (Or.inr rfl)⟩)
    (fun a ha => by
      rcases ha with h | h | h | h
      · exact Or.inr (Or.inl (Or.inl h))
      · exact Or.inr (Or.inl (Or.inr h))
      · exact Or.inr (Or.inr h)
      · exact Or.inl ⟨Uw.otherW, rfl, h, rfl⟩)
    (fun a ha hact => by
      rcases ha with rfl
      rcases hact with ⟨_, had⟩
      rcases had with ⟨_, hb⟩
      rcases hb with h | h | h <;> cases h)

end Ethica.Pars3.Models.UltimaWitness

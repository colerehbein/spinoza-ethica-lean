/-
  Spinoza, *Ethica* Pars IV — satisfiability witness for `Pars4World`
  and the Part IV opening (definitions I–VIII, the stated axiom, and
  P4p1–P4p6).

  The finding (kernel-checked): the Pars IV vocabulary fields and the
  opening definitions/axiom/propositions are simultaneously satisfiable
  on one finite fifteen-element world `P4w`, with the definitions
  inhabited and all six opening propositions fired non-vacuously. No
  vacuous falsity-elimination step is used to discharge a conclusion: every proposition
  witness supplies real inhabitants for the antecedent predicates and
  real (narrow) graphs for the vocabulary.

  What this witness does NOT show (disclosed): it instantiates
  `Pars4World` (with `Pars3World` / `Pars2World` / `EthicaWorld`) and
  `Pars4Axioms` only — NO Pars I/II axiom stack (`Pars1Axioms`,
  `CausalAxioms`, `Pars2Axioms`, `Pars2Comprehension`,
  `Pars2Individuation`) is instantiated; it shows joint satisfiability
  of the opening vocabulary/definitions/axiom and non-vacuous firing of
  the six theorems, not textual adequacy; the graphs are deliberately
  narrow (one or two pairs), not claims about Spinoza's text.

  The `Pars4Axioms` field is satisfied by a finite 2-cycle on the
  singular elements (`mindW` ↔ `bodyW` and every other singular element
  points to `mindW`; `potentior`/`destruit` are the same cycle graph).
  This is a SATISFIABILITY witness only: the axiom as encoded states no
  order/well-foundedness properties of `potentior`, so a finite cyclic
  graph satisfies it; the Part IV text's *in infinitum* ascent (P4p3's
  demonstratio) is carried by `infiniteSuperaturPotentiaExternorum`,
  not by the axiom, and is disclosed as unencoded at GAP-57. Likewise
  `intelligiturPerSolamNaturam` is empty on this world (which is what
  makes the reductio bridge of P4p4 satisfiable); this is disclosed,
  not hidden.

  Theorems registered (kind `model`, Pars IV): `pars4DefinitionsInhabited`,
  `witness_41`, `witness_42`, `witness_43`, `witness_44`, `witness_45`,
  `witness_46`.
-/
import Ethica.Pars4.Propositions

namespace Ethica.Pars4.Models.Witness

open Ethica.Pars1 Ethica.Pars2 Ethica.Pars3 Ethica.Pars4
open EthicaWorld Pars2World Pars3World Pars4World

/-! ## The fifteen-element world -/

/-- The witness universe: `godW` (the substance), `mindW` (the human
    mind/person), `bodyW` (its body / the other singular thing in the
    axiom cycle), `thingW`, `changeW` (a change), `goodW`, `badW`,
    `falseW` / `trueW` (ideas), `posW` / `badPosW` (positive contents),
    `affW1` / `affW2` (two affects/emotions), `cupW` (a desire, for
    `Finis`/`Cupiditas`) and `essW` (man's actual essence / conatus /
    power). -/
inductive P4w
  | godW | mindW | bodyW | thingW | changeW | goodW | badW
  | falseW | trueW | posW | badPosW | affW1 | affW2 | cupW | essW
  deriving DecidableEq

/-! ## Distinctness plumbing (kernel-checked constructor injection) -/

def mindW_ne_god : P4w.mindW ≠ P4w.godW := fun h => P4w.noConfusion h
def bodyW_ne_god : P4w.bodyW ≠ P4w.godW := fun h => P4w.noConfusion h
def bodyW_ne_mindW : P4w.bodyW ≠ P4w.mindW := fun h => P4w.noConfusion h
def affW1_ne_affW2 : P4w.affW1 ≠ P4w.affW2 := fun h => P4w.noConfusion h
def changeW_ne_affW2 : P4w.changeW ≠ P4w.affW2 := fun h => P4w.noConfusion h
def posW_ne_badPosW : P4w.posW ≠ P4w.badPosW := fun h => P4w.noConfusion h

/-! ## The base layer (`EthicaWorld`) -/

/-- The base `EthicaWorld` on `P4w`; mirrors the other witnesses (only
    `godW` is in itself / free / eternal). -/
instance ethicaWorldP4 : EthicaWorld P4w where
  inItself a                    := a = P4w.godW
  perSeConceived a              := a = P4w.godW
  involvesExistence a           := a = P4w.godW
  natureRequiresExistence a     := a = P4w.godW
  inAnother a                   := a ≠ P4w.godW
  conceivedThroughAnother a     := a ≠ P4w.godW
  limitedBy _ _                 := False
  intellectPerceivesAsEssence _ a := a = P4w.godW
  absolutelyInfinite a          := a = P4w.godW
  expressesEternalEssence _     := True
  exprimit _ _                  := False
  freelyExistent a              := a = P4w.godW
  constrained a                 := a ≠ P4w.godW
  eternal a                     := a = P4w.godW
  objContinetur _ _             := False
  refertur _ _                  := False

/-! ## The Pars II layer -/

/-- `Pars2World` on `P4w`: `Mens`/`Homo` at `mindW`, `Corpus` at
    `bodyW`; `Affectus` at `affW1`/`affW2`; `Vera` at `trueW`; `Idea`
    at the two ideas; every other field `False`. -/
instance pars2WorldP4 : Pars2World P4w where
  toEthicaWorld            := ethicaWorldP4
  Cogitatio _              := True
  Extensio _               := True
  Corpus a                 := a = P4w.bodyW
  pertinetEssentiae _ _    := False
  Idea a                   := a = P4w.falseW ∨ a = P4w.trueW
  ideaOf _ _               := False
  intrinsecasVeraeIdeae _  := False
  Vera a                   := a = P4w.trueW
  duratioIndefinita _      := False
  Perfectio _              := False
  ResSingularis a          := a ≠ P4w.godW
  Homo a                   := a = P4w.mindW
  ModusCogitandi _         := False
  Affectus a               := a = P4w.affW1 ∨ a = P4w.affW2
  inEodemIndividuo _ _     := False
  afficitur _ _            := False
  percipitur _             := False
  Mens a                   := a = P4w.mindW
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

/-- `Pars3World` on `P4w`: the fields P4p2–P4p6 consume are inhabited
    with the narrow graphs listed below; everything else is `False`. -/
instance pars3WorldP4 : Pars3World P4w where
  toPars2World := pars2WorldP4
  CausaAdequata _ _                := False
  CausaInadaequata m e             := m = P4w.mindW ∧
    (e = P4w.changeW ∨ e = P4w.affW1)
  affectioCorporis _ _             := False
  augetPotentiam _ _               := False
  minuitPotentiam _ _              := False
  transitioAdMajoremPerfectionem _ := False
  transitioAdMinoremPerfectionem _ := False
  imaginatioDefixa _               := False
  determinat _ _                   := False
  oriturEx _ _                     := False
  essentiaDeterminataAdAgendum a h := a = P4w.cupW ∧ h = P4w.mindW
  destruit e x                     := x ≠ P4w.godW ∧
    e = (if x = P4w.mindW then P4w.bodyW else P4w.mindW)
  causaExterna _ _                 := False
  inEodemSubjecto _ _              := False
  conatus c x                      := c = P4w.essW ∧ x = P4w.mindW
  estActualisEssentia e h          := e = P4w.essW ∧ h = P4w.mindW
  tempusFinitumInvolvit _          := False
  conscius _ _                     := False
  secluditExistentiam _ _          := False
  conatusAdImaginandum _ _         := False
  conatusAdRecordandum _ _         := False
  simulAffecta _ _ _               := False
  afficiturMente _ _               := False
  recordatur _ _                   := False
  causaPerAccidens _ _             := False
  causaPerSe _ _                   := False
  similis _ _                      := False
  Amor _ _                         := False
  Odium _ _                        := False
  imagoRei _ _                     := False
  junctaImaginiTemporis _          := False
  affectusExImagine _ _ _          := False
  idemImagoEtConstitutio _ _       := False
  imaginatur _ _                   := False
  ponitExistentiam _ _             := False
  imaginaturAlterumAffectum _ _ _  := False
  causaExternaAffectus x p         := p = P4w.affW1 ∧ x = P4w.bodyW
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
  inconstans _                     := False
  dubitatDeEventu _ _              := False
  causaDubitandiSublata _ _        := False
  imagoReiPraeteritae _            := False
  praeterSpemEvenit _              := False
  Malum e                          := e = P4w.badW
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
  contemplaturSuamImpotentiam _    := False
  creditFecisseLiberoDecreto _ _   := False
  imaginaturLaudari _ _            := False
  imaginaturVituperari _ _         := False
  cupit _ _                        := False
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

/-- `Pars4World` on `P4w`: every new field is a narrow graph; the
    definitional fields are inhabited at the elements used by
    `pars4DefinitionsInhabited`, and the proposition fields at the
    elements used by `witness_41`–`witness_46`. -/
instance pars4WorldP4 : Pars4World P4w where
  toPars3World := pars3WorldP4
  certoScimusUtile a              := a = P4w.goodW
  certoScimusImpedireQuominusBonumCompotes a := a = P4w.badW
  necessarioPonitExistentiam _ _  := False
  necessarioSecluditExistentiam _ _ := False
  causaDeterminataAdProduci _ _   := False
  nescimusAnCausaDeterminata _ _  := True
  diversumTrahunt a b             := a = P4w.affW1 ∧ b = P4w.affW2
  ejusdemGeneris a b              := a = P4w.affW1 ∧ b = P4w.affW2
  affectusErgaRemTemporalem m a x := m = P4w.mindW ∧ a = P4w.affW1 ∧
    x = P4w.thingW
  potestasEfficiendiPerLegesSuaeNaturae a := a = P4w.essW
  ideaFalsa a                     := a = P4w.falseW
  positivumIdeae i p              := i = P4w.falseW ∧ p = P4w.posW
  tolliturPraesentiaVeri p t      := p = P4w.badPosW ∧ t = P4w.trueW
  parsNaturae a                   := a = P4w.mindW
  absqueAliisConcipiNonPotest a   := a = P4w.mindW
  potentior x y                   := y ≠ P4w.godW ∧
    x = (if y = P4w.mindW then P4w.bodyW else P4w.mindW)
  limitataPotentia a              := a = P4w.essW
  infiniteSuperaturPotentiaExternorum a := a = P4w.essW
  mutationemPatitur h c           := h = P4w.mindW ∧ c = P4w.changeW
  intelligiturPerSolamNaturam _ _ := False
  definiturPotentiaNostra p f     := p = P4w.affW2 ∧ f = P4w.essW
  definiturPotentiaCausaeExternae p x := p = P4w.affW1 ∧ x = P4w.bodyW
  superatReliquasActiones p m     := p = P4w.affW1 ∧ m = P4w.mindW
  adhaeretPertinaciter p m        := p = P4w.affW1 ∧ m = P4w.mindW

/-! ## The stated axiom on `P4w` (a finite 2-cycle witness) -/

/-- `Pars4Axioms` on `P4w`: every singular `x` (`x ≠ godW`) has another
    singular `y` with `y ≠ x`, `potentior y x`, `destruit y x` — the
    cycle `x = mindW ↦ bodyW`, otherwise `↦ mindW`. Disclosed: the
    finite cycle satisfies the axiom only because the encoding commits
    no irreflexivity/transitivity/well-foundedness of `potentior`. -/
instance pars4AxiomsP4 : Pars4Axioms P4w where
  ax41_nullaResSingularisPotentissima x hx := by
    have hxng : x ≠ P4w.godW := hx
    by_cases hxm : x = P4w.mindW
    · refine ⟨P4w.bodyW, bodyW_ne_god, ?_, ?_, ?_⟩
      · rw [hxm]
        exact bodyW_ne_mindW
      · show x ≠ P4w.godW ∧ P4w.bodyW =
          (if x = P4w.mindW then P4w.bodyW else P4w.mindW)
        simp [hxm, hxng]
      · show x ≠ P4w.godW ∧ P4w.bodyW =
          (if x = P4w.mindW then P4w.bodyW else P4w.mindW)
        simp [hxm, hxng]
    · refine ⟨P4w.mindW, mindW_ne_god, ?_, ?_, ?_⟩
      · intro h
        exact hxm h.symm
      · show x ≠ P4w.godW ∧ P4w.mindW =
          (if x = P4w.mindW then P4w.bodyW else P4w.mindW)
        simp [hxm, hxng]
      · show x ≠ P4w.godW ∧ P4w.mindW =
          (if x = P4w.mindW then P4w.bodyW else P4w.mindW)
        simp [hxm, hxng]

/-! ## Kernel-checked facts -/

/-- **All eight Pars IV opening definitions (and Definition VI's field)
    are INHABITED on `P4w`** — jointly satisfiable, none contradictory
    or forced vacuous. `Bonum` at `goodW`; `MalumIV` at `badW`;
    `Contingens` and `Possibile` at `mindW` (nothing in its essence
    posits/excludes existence; we do not know whether any cause is
    determined to produce it);
    `ContrariiAffectus` at `(affW1, affW2)`; Definition VI's
    `affectusErgaRemTemporalem` at `(mindW, affW1, thingW)`; `Finis`
    at `cupW`; `Virtus` at `mindW`. Disclosed: the graphs are narrow,
    not textual adequacy (`pertinetEssentiae` and
    `causaDeterminataAdProduci` are empty, and the epistemic predicate
    `nescimusAnCausaDeterminata` is uniformly `True` on this world —
    disclosed, which is what makes `Contingens`/`Possibile` hold). -/
theorem pars4DefinitionsInhabited :
    (∃ x : P4w, Bonum x) ∧
    (∃ x : P4w, MalumIV x) ∧
    (∃ x : P4w, Contingens x) ∧
    (∃ x : P4w, Possibile x) ∧
    (∃ a b : P4w, ContrariiAffectus a b) ∧
    (∃ m a x : P4w, affectusErgaRemTemporalem m a x) ∧
    (∃ x : P4w, Finis x) ∧
    (∃ h : P4w, Virtus h) := by
  refine ⟨⟨P4w.goodW, rfl⟩, ⟨P4w.badW, rfl⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact ⟨P4w.mindW, mindW_ne_god, fun ⟨_, h1, _⟩ => h1,
      fun ⟨_, h1, _⟩ => h1⟩
  · exact ⟨P4w.mindW, mindW_ne_god, fun _ => trivial⟩
  · exact ⟨P4w.affW1, P4w.affW2, Or.inl rfl, Or.inr rfl,
      ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · exact ⟨P4w.mindW, P4w.affW1, P4w.thingW, rfl, rfl, rfl⟩
  · refine ⟨P4w.cupW, P4w.mindW, rfl, ?_⟩
    exact ⟨rfl, rfl⟩
  · refine ⟨P4w.mindW, rfl, ?_⟩
    refine ⟨P4w.essW, ?_, rfl⟩
    exact ⟨rfl, rfl⟩

/-- **P4p1 fires on `P4w`**: false idea `falseW`, true idea `trueW`,
    positive content `posW`; the reductio bridge is discharged by the
    disjointness of `posW` and `badPosW` (no vacuous falsity elimination), and the
    conclusion `¬ tolliturPraesentiaVeri posW trueW` is inhabited. -/
theorem witness_41 :
    ¬ tolliturPraesentiaVeri P4w.posW P4w.trueW := by
  refine prop_41_falsaeIdeaePositivum P4w.falseW P4w.trueW P4w.posW
    rfl rfl ⟨rfl, rfl⟩ ?_
  intro i' t' p' _hf _hv hp ht
  have h1 : p' = P4w.posW := hp.2
  have h2 : p' = P4w.badPosW := ht.1
  exact absurd (h1.symm.trans h2) posW_ne_badPosW

/-- **P4p2 fires on `P4w`**: `Patitur mindW` is inhabited (partial cause
    `changeW`), both bridges are discharged, and the conclusion
    `parsNaturae mindW ∧ absqueAliisConcipiNonPotest mindW` holds. -/
theorem witness_42 :
    parsNaturae P4w.mindW ∧ absqueAliisConcipiNonPotest P4w.mindW :=
  prop_42_patimurQuatenusNaturaePars P4w.mindW
    ⟨P4w.changeW, rfl, Or.inl rfl⟩
    (fun _ _ h => h.1)
    (fun _ _ h => h.1)

/-- **P4p3 fires on `P4w`** (consuming the stated AXIOMA's cycle
    witness): the man `mindW`'s conatus `essW` is limited and infinitely
    surpassed by external causes. -/
theorem witness_43 :
    limitataPotentia P4w.essW ∧
      infiniteSuperaturPotentiaExternorum P4w.essW :=
  prop_43_visHominisLimitata P4w.mindW P4w.essW rfl ⟨rfl, rfl⟩
    mindW_ne_god
    (fun _ _ _ _ hf _ _ => hf.1)
    (fun _ _ _ _ hf _ _ _ => hf.1)

/-- **P4p4 fires on `P4w`** (consuming `prop_43`): man is a part of
    Nature and cannot be subject to only adequate-cause changes — the
    second limb refuted because `intelligiturPerSolamNaturam` is empty
    while `mutationemPatitur mindW changeW` holds. -/
theorem witness_44 :
    parsNaturae P4w.mindW ∧
      ¬ (∀ m' : P4w, mutationemPatitur P4w.mindW m' →
        (intelligiturPerSolamNaturam m' P4w.mindW ∧
          CausaAdequata P4w.mindW m')) :=
  prop_44_homoParsNaturae P4w.mindW P4w.essW rfl ⟨rfl, rfl⟩
    mindW_ne_god
    (fun _ hh => hh)
    (fun _ _ _ _ hf _ _ => hf.1)
    (fun _ _ _ _ hf _ _ _ => hf.1)
    (by
      intro h' f' _hh _hf hpars _hlim _hsup honly
      rw [hpars] at honly
      have hm : mutationemPatitur P4w.mindW P4w.changeW := ⟨rfl, rfl⟩
      obtain ⟨hint, _⟩ := honly P4w.changeW hm
      exact hint)

/-- **P4p5 fires on `P4w`**: passion `affW1` of `mindW`, external cause
    `bodyW`, conatus `essW`; the negated-own-power limb and the
    external-cause limb both hold. -/
theorem witness_45 :
    ¬ definiturPotentiaNostra P4w.affW1 P4w.essW ∧
      definiturPotentiaCausaeExternae P4w.affW1 P4w.bodyW :=
  prop_45_visPassionisExCausaExterna P4w.mindW P4w.affW1 P4w.bodyW
    P4w.essW
    ⟨Or.inl rfl, rfl, Or.inr rfl⟩
    ⟨rfl, rfl⟩
    ⟨rfl, rfl⟩
    (by
      intro m' p' f' hpass _hcon
      rintro ⟨hp2, _⟩
      rcases hpass.2.2 with hc | h1
      · exact changeW_ne_affW2 (hc.symm.trans hp2)
      · exact affW1_ne_affW2 (h1.symm.trans hp2))
    (fun _ _ _ _ hce => hce)

/-- **P4p6 fires on `P4w`** (consuming `prop_45` and `prop_43`): the
    affect `affW1` of `mindW` overcomes the rest of his power and
    adheres pertinaciously to him. -/
theorem witness_46 :
    superatReliquasActiones P4w.affW1 P4w.mindW ∧
      adhaeretPertinaciter P4w.affW1 P4w.mindW :=
  prop_46_affectusPertinaciterAdhaeret P4w.mindW P4w.affW1
    P4w.bodyW P4w.essW rfl
    ⟨Or.inl rfl, rfl, Or.inr rfl⟩
    ⟨rfl, rfl⟩
    ⟨rfl, rfl⟩
    mindW_ne_god
    (by
      intro m' p' f' hpass _hcon
      rintro ⟨hp2, _⟩
      rcases hpass.2.2 with hc | h1
      · exact changeW_ne_affW2 (hc.symm.trans hp2)
      · exact affW1_ne_affW2 (h1.symm.trans hp2))
    (fun _ _ _ _ hce => hce)
    (fun _ _ _ _ hf _ _ => hf.1)
    (fun _ _ _ _ hf _ _ _ => hf.1)
    (fun _ _ _ _ hpass _hcon _hce _hdefNostra hdefExt _hlim _hsup =>
      ⟨hdefExt.1, hpass.2.1⟩)
    (fun _ _ _ hsupAt => hsupAt)

end Ethica.Pars4.Models.Witness

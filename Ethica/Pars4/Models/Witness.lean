/-
  Spinoza, *Ethica* Pars IV — satisfiability witness for `Pars4World`
  and the Part IV opening (definitions I–VIII, the stated axiom, and
  P4p1–P4p15).

  The finding (kernel-checked): the Pars IV vocabulary fields, the
  opening definitions/axiom/propositions and the P4p7–P4p15 vocabulary
  are simultaneously satisfiable on one finite sixteen-element world
  `P4w`, with the definitions inhabited and all fifteen propositions
  fired non-vacuously. No vacuous falsity-elimination step is used to
  discharge a conclusion: every proposition witness supplies real
  inhabitants for the antecedent predicates and real (narrow) graphs for
  the vocabulary.

  What this witness does NOT show (disclosed): it instantiates
  `Pars4World` (with `Pars3World` / `Pars2World` / `EthicaWorld`) and
  `Pars4Axioms` only — NO Pars I/II axiom stack (`Pars1Axioms`,
  `CausalAxioms`, `Pars2Axioms`, `Pars2Comprehension`,
  `Pars2Individuation`) is instantiated; it shows joint satisfiability
  of the vocabulary/definitions/axiom and non-vacuous firing of the
  propositions, not textual adequacy; the graphs are deliberately
  narrow and coarse, not claims about the text.

  Graphs widened or added for the P4p7–P4p15 witnesses (all disclosed,
  none a claim about Spinoza): `Affectus` has five members (`affW1`,
  `affW2`, `falseW`, `cupW`, `thingW` — the desire/false-idea elements
  are affects, as 3ad1/2p35's reading requires); `Vera` includes `affW1`
  (the true cognition of good and evil); `ideaFalsa` holds of those five
  and `positivumIdeae` of `falseW`/`affW2` (P4p14's limb 1); `potentior`
  and `destruit` keep the 2-cycle and `potentior` gains the pairs
  `(affW1, affW2)`, `(cupW, *)`, `(thingW, *)` (P4p7/P4p14/P4p15); the
  interpretation of *fortior/vehementior* in the P4p7–P4p15 witnesses is
  `potentior`, `intensior` is a COARSE graph (every `Affectus` member
  exceeds every other — it shows the comparisons fire, not the ordering's
  texture, disclosed); `causaExternaAffectus` and
  `definiturPotentiaCausaeExternae` admit both `affW1` and `affW2` at
  `bodyW`; `transitioAdMajoremPerfectionem` holds at `affW1` and
  `conscius _ c` holds at `affW1`; `transitioAdMinoremPerfectionem`
  holds at `affW2` (MOVED off `affW1` for the P4p41 witness — see the
  P4p36–P4p45 paragraph below; the P4p18 witness `witness_418` now
  supplies its sadness at `affW2`); `oriturEx` and
  `essentiaDeterminataAdAgendum` hold for `cupW`/`thingW` at
  `affW1`/`mindW` (so there are two distinct desires — `multis aliis`);
  `oriturEx`'s source slot was widened from `affW1` alone to
  `affW1 ∨ affW2` for that P4p41/P4p18 move (disclosed); the P4p14 /
  P4p15 witnesses `witness_414` and `witness_415` had their `Affectus`
  bridge proof branches adjusted to take the extra `affW2` branch (disclosed); the
  imagining predicates (`causamInPraesentiAdesseImaginatur`,
  `causamNonAdesseImaginatur`, the four P4p10 predicates,
  `remUtNecessariamImaginatur`, `remPraeteritamImaginatur`) and
  `affectusErgaRem` are narrow graphs; `scimusInPraesentiNonExistere`
  holds of `thingW`. The two P4p9 imagining predicates are both true of
  `(mindW, bodyW)` simultaneously in the witness (the counterfactual is
  unpacked into two affects); disclosed.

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
  `witness_41`–`witness_46` (the opening), `witness_47`–`witness_415`
  (P4p7–P4p15), `witness_416`–`witness_425` (P4p16–P4p25),
  `witness_426`–`witness_435` (P4p26–P4p35), `witness_436`–`witness_445`
  (P4p36–P4p45), `witness_446`–`witness_455` (P4p46–P4p55),
  `witness_456`–`witness_465` (P4p56–P4p65) and `witness_466`–`witness_473`
  (P4p66–P4p73).

  Graphs widened or added for the P4p16–P4p25 witnesses (all disclosed,
  none a claim about Spinoza): `aversatur` (`mindW`/`badW`) and `cupit`
  (`mindW` at `goodW`/`thingW`) were `False` on this world and are now
  narrow graphs (P4p19); the twenty-one new Pars4World fields are narrow
  graphs — `respicitFuturum` at `affW1`, `cupiditasPraesentiumSuavium` and
  `cupiditasPraesentium` at `thingW`, `faciliusCoercetur`/
  `faciliusRestinguitur` at `(cupW|thingW, thingW)`, `versaturCirca` at
  `(affW1, thingW)`, `judicatBonum`/`judicatMalum` at `(mindW, goodW|badW)`,
  `suumUtileQuaerit`/`neglegitSuumUtile`/`impotens`/`cupitBeateVivere`/
  `cupitExistere`/`determinaturExIdeisInadaequatis` at `mindW`,
  `determinaturExEoQuodIntelligit`/`exVirtuteAgit` at `thingW`,
  `exVirtuteAbsoluteAgit`/`exDuctuRationisAgit`/`exFundamentoSuumUtileQuaerendi`
  at `mindW`; `priusConcipiPotest` and `alteriusReiCausaConservareConatur`
  are the pair `(goodW, badW)` — disjoint from `Homo`'s `mindW`, so the
  P4p22 and P4p25 reductio bridges' hypotheses are NOT satisfiable on this
  world (disclosed, not hidden: the theorems still fire, their
  negated-conclusion limbs hold because the graph's first slot is never a
  `Virtus`/`Homo` member). `determinaturExIdeisInadaequatis` (`mindW`) and
  `determinaturExEoQuodIntelligit` (`thingW`) are disjoint (disclosed);
  hence `witness_423`'s understanding limb
  (`determinaturExEoQuodIntelligit mindW → exVirtuteAgit mindW`) is only
  VACUOUSLY true on `P4w` — the antecedent is false at `mindW` (no
  element can satisfy both graphs and keep the theorem's two bridges
  consistent: `hnon` would give `¬ exVirtuteAgit` where `haff` gives
  `exVirtuteAgit`). Disclosed: `Virtus mindW` (via D8 at `essW`) and
  `impotens mindW` BOTH hold — the model's man is at once virtuous and
  impotent (L8: `impotens` is a separate field, not the negation of
  `Virtus`). Disclosed: `potentior`'s third disjunct
  `(x = cupW ∨ x = thingW)` ignores its second argument `y`, so
  `witness_418`'s `potentior cupW thingW` fires through that disjunct
  alone (its bridge proof never uses `hl`/`ht`).

  Graphs added or widened for the P4p26–P4p35 witnesses (all disclosed,
  none a claim about Spinoza): the world gains a second element `mind2W`
  (not a `Homo`; it is the subject of the P4p32 passion witness, so the
  P4p32 disagreement is at `mind2W` while the P4p35 agreement is at
  `mindW`); `certoScimusUtile` is widened from `goodW` to `goodW ∨ mindW`
  (so `Bonum mindW` holds for the P4p31/P4p35 witness; disclosed coarse);
  all twenty-four new fields are narrow graphs around `mindW`:
  `exRationeConatur`/`intelligit` on `(thingW, mindW)`,
  `adIntelligendumConducit` at `thingW` and `judicatUtileSibi` at
  `(mindW, thingW)`, `rationeUtitur mindW`, `certoScimusBonumAutMalum` on
  `goodW ∨ badW`, `reveraConducitAdIntelligendum goodW`,
  `impeditIntelligere badW`, `summumMentisBonum`/`deiCognitio` at
  `trueW`, `summaMentisVirtus`/`deumCognoscit` at `mindW`, `naturaDiversa`
  on `(thingW, mindW)`, `juvatAgendiPotentiam goodW mindW`,
  `coercetAgendiPotentiam badW mindW`, `communeHabetCumNatura` on
  `{goodW, mindW, badW} × {mindW}`, `malumPerCommune` on `(badW, bodyW)`,
  `contrarius` on `(badW, mindW)` and the four
  `{mindW, mind2W} × {mindW, mind2W}` pairs, `naturaConvenit` on
  `(goodW, mindW)` and `(mindW, mindW)`, `passionibusObnoxius mind2W`,
  `naturaDiscrepat` on the four `{mindW, mind2W} × {mindW, mind2W}` pairs,
  `affectibusPassionumConflictatur`/`homoVarius`/`homoInconstans` on
  `mindW ∨ mind2W`. Every theorem `witness_426`–`witness_435` fires with
  its hypothesised predicates inhabited (P4p27 at `goodW`; P4p31 at
  `(goodW, mindW)`; P4p32 at `(mind2W, mind2W)`; P4p33 at `(mindW, mindW)`;
  P4p34 at `(mindW, mindW)`; P4p35 at `(mindW, mindW)`).

  **Disclosed diagonal/reflexive triviality (P4p33–P4p35).** `contrarius`
  and `naturaDiscrepat` are full reflexive squares on
  `{mindW, mind2W} × {mindW, mind2W}`, and `naturaConvenit` is reflexive at
  `mindW` (`(mindW, mindW)`). Consequently `witness_433`, `witness_434` and
  `witness_435` fire on the diagonal: `naturaDiscrepat mindW mindW`,
  `contrarius mindW mindW`, and `naturaConvenit mindW mindW`. So `mindW`
  agrees with itself, differs from itself and is contrary to itself at
  once. `witness_432` is also diagonal: `¬ naturaConvenit mind2W mind2W`
  (because `naturaConvenit` is inhabited only at `(goodW, mindW)` and
  `(mindW, mindW)`, not because `mind2W` is excluded by a nontrivial
  relation). These are coarse graph artefacts, not claims about the text.
  No off-diagonal pair of `Homo` elements is available, because only
  `mindW` is a `Homo`; off-diagonal instantiations of P4p33–P4p35 would
  require widening `Homo` (and are not done).

  **Disclosed P4p30 vacuous limb.** `malumPerCommune` is inhabited ONLY at
  `(badW, bodyW)` (inhabited off-subject) and is empty at `mindW`;
  therefore P4p30's limb 1 (`∀ x, ¬ malumPerCommune x mindW`) holds
  VACUOUSLY at the theorem's subject — no `x` satisfies its predicate, so
  the negative limb cannot fire non-vacuously. Limb 2 (`badW` is `MalumIV`
  and contrary to `mindW`) is inhabited.

  **Disclosed P4p32 subject class.** `passionibusObnoxius` is inhabited at
  `mind2W`, which is NOT a `Homo`. P4p32 carries no `Homo` premise: the
  subject class is unrestricted, and `passionibusObnoxius` does NOT carry
  the human subject.

  **Graphs widened or added for the P4p36–P4p45 witnesses (all disclosed,
  none a claim about Spinoza).** The twenty-four new vocabulary fields are
  narrow graphs: `summumBonumVirtutemSectantium` at `goodW`,
  `aequeGaudetDeSummoBono` at `(mindW, goodW)`, `sectaturVirtutem mindW`,
  `cupitBonumAlteri` at `(mindW, goodW|thingW, mindW)`,
  `disponitCorpusHumanumPluribusModisAffici` and
  `aptumRedditCorpusAdCorporaExternaPluribusModisAfficienda` at `thingW`,
  `corpusMinusAptumReddit`/`noxiumHomini`/`aliamMotusQuietisRationemInducit`/
  `inducitDiscordiamInCivitatem`/`Melancholia`/`Titillatio` at `badW`,
  `utileHomini` at `goodW ∨ thingW`, `conservatMotusQuietisRationem`/
  `efficitUtHominesConcorditerVivant`/`Hilaritas`/`Dolor` at `goodW`,
  `conducitAdCommunemSocietatem` at `goodW ∨ thingW`, `directeBona` at
  `affW1`, `directeMala` at `affW2`, `excessumHabet` at
  `badW ∨ cupW ∨ thingW`, `excessumHabetAmor` at `(mindW, thingW)`,
  `bonumEstOdium` at `(mindW, goodW)` and `conaturDestruere` at
  `(mindW, badW)`. Three EXISTING graphs were changed for these witnesses:
  `transitioAdMinoremPerfectionem` moved from `affW1` to `affW2` (so the
  joy `affW1` and the sadness `affW2` of P4p41 are DISTINCT elements and
  the theorem's `¬ directeMala` limb is not contradicted by its
  `directeMala` limb; `witness_418` now supplies its sadness at `affW2`);
  `oriturEx`'s source slot was widened from `affW1` alone to
  `affW1 ∨ affW2` for that move; `Amor` (Pars III) was widened from
  `False` to `(mindW, thingW)` and `Odium` from `False` to `(mindW, badW)`
  (P4p44/P4p45 need a love and a hatred in the premises). Every theorem
  `witness_436`–`witness_445` fires with its premises and conclusion
  inhabited (P4p36 at `goodW`/`mindW`; P4p37 at `(mindW, goodW)`; P4p38 at
  `thingW`/`badW`; P4p39 and P4p40 at `goodW`/`badW`; P4p41 at
  `(affW1, affW2)`; P4p42 at `(goodW, badW)`; P4p43 at `(badW, goodW)`;
  P4p44 at `(mindW, thingW)` and `cupW`; P4p45 at `(mindW, badW)`).

  **Disclosed diagonal/reflexive triviality (P4p37).** `witness_437`'s
  universal `∀ n, Homo n → cupitBonumAlteri mindW goodW n` has only ONE
  `Homo` to range over (`mindW`), so it fires on the DIAGONAL `n = mindW`:
  the *reliquis hominibus* limb is witnessed at the same man as the
  desirer. Widening `Homo` is not done (it would break the `parsNaturae`
  and `Homo`-guarded bridges of the P4p1–P4p25 witnesses); the *alteri* is
  carried by the field name, and the witness fires at the only available
  `Homo`.

  **Disclosed P4p45 non-vacuity.** `bonumEstOdium` is a singleton graph at
  `(mindW, goodW)`; `witness_445` fires at `(mindW, badW)`, where the
  predicate is FALSE, and the falsity is kernel-checked by the disjointness
  of `goodW` and `badW` (no vacuous falsity elimination). `conaturDestruere
  mindW badW` is inhabited, so both bridges fire.

  **Graphs widened or added for the P4p46–P4p55 witnesses (all disclosed,
  none a claim about Spinoza).** The thirteen new vocabulary fields are
  narrow graphs: `compensatOdiumAmore` at `(mindW, mind2W)`, `perSeBonus`
  at `goodW`, `perSeMala`/`inutilis` at `affW2`, `malumEstExistimatio` at
  `(mindW, mindW|badW)`, `malumEstDespectus` at `(mindW, badW)`,
  `favorRationiRepugnat` at `(mind2W, thingW)`, `favorCumRationeConvenit`
  and `favorExRationeOritur` at `(mindW, thingW)`, `exRationeOritur` and
  `summaAcquiescentia` at `affW1`, `virtusEst` at `cupW`, and
  `maximaSuiIgnorantia` at `mindW`. Nineteen EXISTING graphs were widened for
  the defs this block consumes — FIFTEEN from `False` and FOUR from an
  already-inhabited narrow graph (`Amor`, `Odium`, `excessumHabetAmor`,
  `conaturDestruere`): `Amor` to the
  three pairs `(mindW, thingW)`, `(mindW, mindW)`, `(mindW, badW)`;
  `Odium` to `(mindW, badW)` and `(mind2W, mindW)` (a hater who is NOT a
  `Homo`, used by `witness_446`); `plusJustoSentit` to `(mindW, mindW)` and
  `(mindW, badW)`; `minusJustoSentit` to `(mindW, badW)`; `benefecit` to
  `(thingW, bodyW)`; `afficiturMente` to `mindW` at `affW1|affW2`;
  `inconstans` to `affW1|affW2`; `dubitatDeEventu` to `(mindW, thingW)`;
  `affectusExImagine` to `mindW` at `affW1|affW2` with image `thingW`;
  `imagoRei` to `(thingW, thingW)`; `junctaImaginiTemporis` to `thingW`;
  `imaginatur` to `mindW` at `thingW|badW`; `similis` to
  `(thingW, mindW)`; `evenit` to `(badW, thingW)`;
  `contemplaturSeSuamquePotentiam` and `contemplaturSuamImpotentiam` to
  `mindW`; `creditFecisseLiberoDecreto` to `(mindW, thingW)`; and (Pars IV)
  `excessumHabetAmor` to the same three pairs as `Amor`, `conaturDestruere`
  to `(mindW, badW)` and `(mind2W, mindW)` — the last two keep
  `witness_444`/`witness_445` firing (their bridge lambdas were adjusted);
  the four non-`False` widenings are the two `Pars IV` fields plus `Amor`
  and `Odium`.  (Count re-stated after review: 'nine' was an undercount.)
  Every theorem `witness_446`–`witness_455` fires with its premises and
  conclusion inhabited (P4p46 at `mindW`/`mind2W`; P4p47 at
  `(affW1, affW2)`; P4p48 at `(mindW, badW)`; P4p49 at `(mindW, mindW)`;
  P4p50 at `mindW`/`affW2`; P4p51 at `(mindW, thingW)`; P4p52 at `affW1`;
  P4p53 at `affW2`; P4p54 at `affW2`/`mindW`; P4p55 at `mindW`).

  **Disclosed diagonal/reflexive trivialities (P4p46–P4p55).** There is
  ONE `Homo` (`mindW`), so: `witness_448`'s pair is `(mindW, badW)` and
  `Existimatio` also holds at `(mindW, mindW)` — the P4p49 partiality is
  REFLEXIVE (`mindW` esteeming himself, `witness_449` fires on the
  diagonal); `witness_446`'s hater is `mind2W`, who is NOT a `Homo`;
  `witness_451`'s benefactor is `thingW`, NOT a `Homo` (`benefecit
  thingW bodyW`); `affW1` doubles as joy, hope and self-approval, and
  `affW2` doubles as sadness, fear, pity, humility and repentance (one
  element for five affects defined by five Pars III definitions); the
  P4p48 and P4p49 premises share the `plusJustoSentit` graph; and `Abjectio`
  is EMPTY on this world (`minusJustoSentit mindW mindW` is false), so
  `witness_455` fires through its `Superbia` disjunct only. `virtusEst`
  is inhabited at `cupW` (so P4p53/P4p54's negations are not vacuous), and
  `favorRationiRepugnat` at `(mind2W, thingW)` (so P4p51's negation is not
  vacuous).

  **Graphs added or widened for the P4p56–P4p65 witnesses (all disclosed,
  none a claim about Spinoza).** The eighteen new vocabulary fields are
  narrow graphs: `maximamAnimiImpotentiamIndicat` at `mindW`,
  `parasitorumSeuAdulatorumPraesentiamAmat` and `generosorumPraesentiamOdit`
  at `mindW`, `gloriaRationiRepugnat` at `goodW` (so P4p58's negation at
  `affW1` is non-vacuous), `cupiditasExRatione` at `affW1`,
  `exAffectuPassionisDeterminatur` and `rationeDeterminariPotest` at
  `(mindW, thingW)`, `adUnamVelAliquotNecOmnesPartesRefertur` at `affW1`,
  `rationemUtilitatisTotiusHominisHabet` at `goodW` (so P4p60's negation at
  `cupW` is non-vacuous), `exRationisDictamineConcipit` and
  `aequeAfficiturDeReFuturaPraeteritaPraesenti` at `(mindW, thingW)`,
  `metuDucitur` and `bonumTimoreMaliAgit` at `mind2W` (not a `Homo`, and
  `¬ exDuctuRationisAgit mind2W` holds), `cognitioMali` and
  `inadaequataCognitio` at `affW2`, `majusBonum` at `(goodW, mindW)`,
  `minusMalum` at `(badW, badW)`, and `exRationisDuctuSequitur` at
  `mindW` with objects `goodW ∨ badW`. ONE EXISTING graph was widened from
  `False` for these witnesses: `imaginaturLaudari` to `(mindW, thingW)`
  (for P4p58's `Gloria affW1`). No other existing graph changed. Every
  theorem `witness_456`–`witness_465` fires with its premises and
  conclusion inhabited (P4p56 at `mindW`; P4p57 at `mindW`; P4p58 at
  `affW1`; P4p59 at `(mindW, thingW)`; P4p60 at `cupW`/`affW1`; P4p61 at
  `affW1`; P4p62 at `(mindW, thingW)`; P4p63 at `mind2W`; P4p64 at
  `affW2`; P4p65 at `mindW`/`goodW`/`badW`).

  **Disclosed diagonal/reflexive trivialities (P4p56–P4p65).** There is
  still ONE `Homo` (`mindW`) and ONE `MalumIV` element (`badW`), so
  `witness_465` instantiates the two evils on the DIAGONAL `e1 = e2 =
  badW` (and `minusMalum` is inhabited only at that diagonal pair), while
  the two goods are off-diagonal (`goodW`, `mindW`); `majusBonum` has no
  order axioms and holds only at `(goodW, mindW)`. `witness_463`'s subject
  is `mind2W` (not a `Homo`, disclosed, because `metuDucitur` must hold
  where `exDuctuRationisAgit` is false); `witness_461`'s `cupiditasExRatione`
  is at `affW1`, kept apart from `Cupiditas` (`cupW`/`thingW`) precisely
  because P4p44's `excessumHabet` graph covers the `Cupiditas` elements and
  P4p61 asserts non-excess; `witness_458`'s `Gloria affW1` uses the widened
  `imaginaturLaudari mindW thingW`;  `witness_456` calls `prop_455` and
  `witness_452`'s `affW1` still doubles as joy/self-approval.

  **Graphs added or widened for the P4p66–P4p73 witnesses (all disclosed,
  none a claim about Spinoza).** The thirteen new vocabulary fields are
  narrow graphs: `bonumFuturumMajusQuamPraesens` at `(goodW, mindW)`,
  `malumPraesensMinusQuamFuturum` at `(badW, badW)`,
  `deNullaReMinusQuamDeMorteCogitat`, `sapientiaNonMortisSedVitaeMeditatioEst`,
  `liberNascitur`, `nullumBoniEtMaliConceptumFormat`,
  `aequeMagnaVirtusInDeclinandisSuperandisPericulis`, `vivitInterIgnaros`,
  `beneficiaIgnarorumDeclinareStudet`, `cumFideAgit` and
  `magisLiberInCivitateQuamInSolitudine` at `mindW`,
  `gratissimusErgaInvicem` at `(mindW, mindW)`, and `doloMaloAgit` at
  `mind2W` (so P4p72's negation at `mindW` is non-vacuous). **No existing
  graph was widened or narrowed** (0 widened from `False`, 0 widened from
  an inhabited graph). Every theorem `witness_466`–`witness_473` fires with
  its premises and conclusion inhabited (P4p66 at `mindW`; P4p67 at `mindW`;
  P4p68 at `mindW`; P4p69 at `mindW`; P4p70 at `mindW`; P4p71 at
  `(mindW, mindW)`; P4p72 at `mindW`; P4p73 at `mindW`).

  **Disclosed diagonal/reflexive trivialities (P4p66–P4p73).**
  `witness_466` instantiates the two evils on the DIAGONAL `u = v = badW`
  (the only `MalumIV` element) while the two goods are off-diagonal
  (`goodW`, `mindW`); `witness_471` fires on the DIAGONAL `(mindW, mindW)`
  because only `mindW` is a `Homo` on this world (no second free man);
  `witness_472`'s non-vacuity for `¬ doloMaloAgit mindW` uses `mind2W`
  (not a `Homo`) as the sole deceit element. The free man *homo liber* is
  represented by `Homo m` + `exDuctuRationisAgit m` (the text's own
  definition in 4p67/4p68); no separate `liber` predicate is introduced,
  while `liberNascitur` and `magisLiberInCivitateQuamInSolitudine` are the
  two places where the text's *liber* vocabulary is itself a field.
  -/

import Ethica.Pars4.Propositions

namespace Ethica.Pars4.Models.Witness

open Ethica.Pars1 Ethica.Pars2 Ethica.Pars3 Ethica.Pars4
open EthicaWorld Pars2World Pars3World Pars4World

/-! ## The sixteen-element world -/

/-- The witness universe: `godW` (the substance), `mindW` (the human
    mind/person), `bodyW` (its body / the other singular thing in the
    axiom cycle), `thingW`, `changeW` (a change), `goodW`, `badW`,
    `falseW` / `trueW` (ideas), `posW` / `badPosW` (positive contents),
    `affW1` / `affW2` (two affects/emotions), `cupW` (a desire, for
    `Finis`/`Cupiditas`), `essW` (man's actual essence / conatus /
    power) and `mind2W` (a second person, the P4p32 passion witness). -/
inductive P4w
  | godW | mindW | bodyW | thingW | changeW | goodW | badW
  | falseW | trueW | posW | badPosW | affW1 | affW2 | cupW | essW | mind2W
  deriving DecidableEq

/-! ## Distinctness plumbing (kernel-checked constructor injection) -/

def mindW_ne_god : P4w.mindW ≠ P4w.godW := fun h => P4w.noConfusion h
def bodyW_ne_god : P4w.bodyW ≠ P4w.godW := fun h => P4w.noConfusion h
def bodyW_ne_mindW : P4w.bodyW ≠ P4w.mindW := fun h => P4w.noConfusion h
def affW1_ne_affW2 : P4w.affW1 ≠ P4w.affW2 := fun h => P4w.noConfusion h
def changeW_ne_affW2 : P4w.changeW ≠ P4w.affW2 := fun h => P4w.noConfusion h
def posW_ne_badPosW : P4w.posW ≠ P4w.badPosW := fun h => P4w.noConfusion h
def thingW_ne_god : P4w.thingW ≠ P4w.godW := fun h => P4w.noConfusion h
def thingW_ne_cupW : P4w.thingW ≠ P4w.cupW := fun h => P4w.noConfusion h
def affW2_ne_falseW : P4w.affW2 ≠ P4w.falseW := fun h => P4w.noConfusion h
def goodW_ne_mindW : P4w.goodW ≠ P4w.mindW := fun h => P4w.noConfusion h
def goodW_ne_thingW : P4w.goodW ≠ P4w.thingW := fun h => P4w.noConfusion h
def thingW_ne_mindW : P4w.thingW ≠ P4w.mindW := fun h => P4w.noConfusion h
def mind2W_ne_mindW : P4w.mind2W ≠ P4w.mindW := fun h => P4w.noConfusion h
def mind2W_ne_god : P4w.mind2W ≠ P4w.godW := fun h => P4w.noConfusion h
def goodW_ne_badW : P4w.goodW ≠ P4w.badW := fun h => P4w.noConfusion h
def mindW_ne_badW : P4w.mindW ≠ P4w.badW := fun h => P4w.noConfusion h
def goodW_ne_mind2W : P4w.goodW ≠ P4w.mind2W := fun h => P4w.noConfusion h
def mindW_ne_mind2W : P4w.mindW ≠ P4w.mind2W := fun h => P4w.noConfusion h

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
    at the two ideas; `Amor` at `(mindW, thingW)` and `Odium` at
    `(mindW, badW)` (widened for the P4p44/P4p45 witnesses — see the
    P4p36–P4p45 paragraph); the other Pars III fields `False`. -/
instance pars2WorldP4 : Pars2World P4w where
  -- GAP-67: the Part II closing block's five vocabulary fields — read
  -- `False` in this world (not inhabited here; width unchanged).
  confusa _ := False
  Falsa _ := False
  formaFalsitatis _ := False
  cognitioDurationis _ _ := False
  distinguitVerumAFalso _ := False
  toEthicaWorld            := ethicaWorldP4
  Cogitatio _              := True
  Extensio _               := True
  Corpus a                 := a = P4w.bodyW
  pertinetEssentiae _ _    := False
  Idea a                   := a = P4w.falseW ∨ a = P4w.trueW
  ideaOf _ _               := False
  intrinsecasVeraeIdeae _  := False
  Vera a                   := a = P4w.trueW ∨ a = P4w.affW1
  duratioIndefinita _      := False
  Perfectio _              := False
  ResSingularis a          := a ≠ P4w.godW
  Homo a                   := a = P4w.mindW
  ModusCogitandi _         := False
  Affectus a               := a = P4w.affW1 ∨ a = P4w.affW2 ∨ a = P4w.falseW ∨
    a = P4w.cupW ∨ a = P4w.thingW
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
  aversatur m x            := m = P4w.mindW ∧ x = P4w.badW
  secluditExistentiam _ _          := False
  recordatur _ _                   := False
  imaginatur m y                   := m = P4w.mindW ∧
    (y = P4w.thingW ∨ y = P4w.badW)
  -- GAP-66 (P2p14–18, P2p24–27): the six new Pars II vocabulary fields, empty on this world (disclosed).
  aptaAdPluraPercipiendum _ := False
  compositaExPluribusIdeis _ := False
  involvitNaturam _ _ := False
  involvitCognitionemAdequatam _ _ := False
  utPraesensContemplatur _ _ := False
  simulAffectumSemel _ _ _ := False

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
  transitioAdMajoremPerfectionem a := a = P4w.affW1
  transitioAdMinoremPerfectionem a := a = P4w.affW2
  imaginatioDefixa _               := False
  determinat _ _                   := False
  oriturEx k i                     := (k = P4w.cupW ∨ k = P4w.thingW) ∧
    (i = P4w.affW1 ∨ i = P4w.affW2)
  essentiaDeterminataAdAgendum x h := (x = P4w.cupW ∨ x = P4w.thingW) ∧ h = P4w.mindW
  destruit e x                     := x ≠ P4w.godW ∧
    e = (if x = P4w.mindW then P4w.bodyW else P4w.mindW)
  causaExterna _ _                 := False
  inEodemSubjecto _ _              := False
  conatus c x                      := c = P4w.essW ∧ x = P4w.mindW
  estActualisEssentia e h          := e = P4w.essW ∧ h = P4w.mindW
  tempusFinitumInvolvit _          := False
  conscius _ c                     := c = P4w.affW1
  conatusAdImaginandum _ _         := False
  conatusAdRecordandum _ _         := False
  simulAffecta _ _ _               := False
  afficiturMente m a               := m = P4w.mindW ∧
    (a = P4w.affW1 ∨ a = P4w.affW2)
  causaPerAccidens _ _             := False
  causaPerSe _ _                   := False
  similis y m                      := y = P4w.thingW ∧ m = P4w.mindW
  Amor m x                         := (m = P4w.mindW ∧
    (x = P4w.thingW ∨ x = P4w.mindW ∨ x = P4w.badW))
  Odium m x                        := (m = P4w.mindW ∧ x = P4w.badW) ∨
    (m = P4w.mind2W ∧ x = P4w.mindW)
  imagoRei i x                     := i = P4w.thingW ∧ x = P4w.thingW
  junctaImaginiTemporis i          := i = P4w.thingW
  affectusExImagine m a i          := m = P4w.mindW ∧
    (a = P4w.affW1 ∨ a = P4w.affW2) ∧ i = P4w.thingW
  idemImagoEtConstitutio _ _       := False
  ponitExistentiam _ _             := False
  imaginaturAlterumAffectum _ _ _  := False
  causaExternaAffectus x p         := (p = P4w.affW1 ∨ p = P4w.affW2) ∧ x = P4w.bodyW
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
  inconstans a                     := a = P4w.affW1 ∨ a = P4w.affW2
  dubitatDeEventu m x              := m = P4w.mindW ∧ x = P4w.thingW
  causaDubitandiSublata _ _        := False
  imagoReiPraeteritae _            := False
  praeterSpemEvenit _              := False
  Malum e                          := e = P4w.badW
  evenit e y                       := e = P4w.badW ∧ y = P4w.thingW
  benefecit x y                    := x = P4w.thingW ∧ y = P4w.bodyW
  malefecit _ _                    := False
  plusJustoSentit m x              := m = P4w.mindW ∧
    (x = P4w.mindW ∨ x = P4w.badW)
  minusJustoSentit m x             := m = P4w.mindW ∧ x = P4w.badW
  contristaturExAlteriusFelicitate _ _ := False
  gaudetExAlteriusMalo _ _         := False
  gaudetExAlteriusBono _ _         := False
  contristaturExAlteriusMalo _ _   := False
  contemplaturSeSuamquePotentiam m := m = P4w.mindW
  contemplaturSuamImpotentiam m    := m = P4w.mindW
  creditFecisseLiberoDecreto m f   := m = P4w.mindW ∧ f = P4w.thingW
  imaginaturLaudari m x            := m = P4w.mindW ∧ x = P4w.thingW
  imaginaturVituperari _ _         := False
  cupit m x                        := m = P4w.mindW ∧
    (x = P4w.goodW ∨ x = P4w.thingW)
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
  certoScimusUtile a              := a = P4w.goodW ∨ a = P4w.mindW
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
  ideaFalsa a                     := a = P4w.falseW ∨ a = P4w.affW1 ∨ a = P4w.affW2 ∨
    a = P4w.cupW ∨ a = P4w.thingW
  positivumIdeae i p              := (i = P4w.falseW ∨ i = P4w.affW2) ∧ p = P4w.posW
  tolliturPraesentiaVeri p t      := p = P4w.badPosW ∧ t = P4w.trueW
  parsNaturae a                   := a = P4w.mindW
  absqueAliisConcipiNonPotest a   := a = P4w.mindW
  potentior x y                   := (y ≠ P4w.godW ∧
    x = (if y = P4w.mindW then P4w.bodyW else P4w.mindW)) ∨
    (x = P4w.affW1 ∧ y = P4w.affW2) ∨ (x = P4w.cupW ∨ x = P4w.thingW)
  limitataPotentia a              := a = P4w.essW
  infiniteSuperaturPotentiaExternorum a := a = P4w.essW
  mutationemPatitur h c           := h = P4w.mindW ∧ c = P4w.changeW
  intelligiturPerSolamNaturam _ _ := False
  definiturPotentiaNostra p f     := p = P4w.affW2 ∧ f = P4w.essW
  definiturPotentiaCausaeExternae p x := (p = P4w.affW1 ∨ p = P4w.affW2) ∧ x = P4w.bodyW
  superatReliquasActiones p m     := p = P4w.affW1 ∧ m = P4w.mindW
  adhaeretPertinaciter p m        := p = P4w.affW1 ∧ m = P4w.mindW
  coerceturPer a b                := a = P4w.affW2 ∧ b = P4w.affW1
  tolliturPer a b                 := a = P4w.affW2 ∧ b = P4w.affW1
  cognitioBoniEtMali c            := c = P4w.affW1
  intensior a b                   := (a = P4w.affW1 ∨ a = P4w.affW2 ∨ a = P4w.falseW ∨
    a = P4w.cupW ∨ a = P4w.thingW) ∧ (b = P4w.affW1 ∨ b = P4w.affW2 ∨
    b = P4w.falseW ∨ b = P4w.cupW ∨ b = P4w.thingW)
  causamInPraesentiAdesseImaginatur m x := m = P4w.mindW ∧ x = P4w.bodyW
  causamNonAdesseImaginatur m x   := m = P4w.mindW ∧ x = P4w.bodyW
  remCitoAffuturamImaginatur m x  := m = P4w.mindW ∧ x = P4w.thingW
  remLongeFuturamImaginatur m x   := m = P4w.mindW ∧ x = P4w.thingW
  remNonDiuPraeteritamImaginatur m x := m = P4w.mindW ∧ x = P4w.thingW
  remDiuPraeteritamImaginatur m x := m = P4w.mindW ∧ x = P4w.thingW
  remUtNecessariamImaginatur m x  := m = P4w.mindW ∧ x = P4w.thingW
  scimusInPraesentiNonExistere x  := x = P4w.thingW
  remPraeteritamImaginatur m x    := m = P4w.mindW ∧ x = P4w.thingW
  affectusErgaRem m a x           := m = P4w.mindW ∧
    (a = P4w.affW1 ∨ a = P4w.affW2) ∧ x = P4w.thingW
  restinguiturPer a b             := (a = P4w.cupW ∨ a = P4w.thingW) ∧
    (b = P4w.cupW ∨ b = P4w.thingW)
  respicitFuturum i               := i = P4w.affW1
  cupiditasPraesentiumSuavium d   := d = P4w.thingW
  faciliusCoercetur c d           := (c = P4w.cupW ∨ c = P4w.thingW) ∧
    d = P4w.thingW
  faciliusRestinguitur c d        := (c = P4w.cupW ∨ c = P4w.thingW) ∧
    d = P4w.thingW
  versaturCirca i x               := i = P4w.affW1 ∧ x = P4w.thingW
  cupiditasPraesentium d          := d = P4w.thingW
  judicatBonum m x                := m = P4w.mindW ∧ x = P4w.goodW
  judicatMalum m x                := m = P4w.mindW ∧ x = P4w.badW
  suumUtileQuaerit m              := m = P4w.mindW
  neglegitSuumUtile m             := m = P4w.mindW
  impotens m                      := m = P4w.mindW
  cupitBeateVivere m              := m = P4w.mindW
  cupitExistere m                 := m = P4w.mindW
  priusConcipiPotest x y          := x = P4w.goodW ∧ y = P4w.badW
  determinaturExIdeisInadaequatis m := m = P4w.mindW
  determinaturExEoQuodIntelligit m  := m = P4w.thingW
  exVirtuteAgit m                   := m = P4w.thingW
  exVirtuteAbsoluteAgit m           := m = P4w.mindW
  exDuctuRationisAgit m             := m = P4w.mindW
  exFundamentoSuumUtileQuaerendi m  := m = P4w.mindW
  alteriusReiCausaConservareConatur m x := m = P4w.goodW ∧ x = P4w.badW
  exRationeConatur x m := x = P4w.thingW ∧ m = P4w.mindW
  intelligit m x := m = P4w.mindW ∧ x = P4w.thingW
  adIntelligendumConducit x := x = P4w.thingW
  judicatUtileSibi m x := m = P4w.mindW ∧ x = P4w.thingW
  rationeUtitur m := m = P4w.mindW
  certoScimusBonumAutMalum x := x = P4w.goodW ∨ x = P4w.badW
  reveraConducitAdIntelligendum x := x = P4w.goodW
  impeditIntelligere x := x = P4w.badW
  summumMentisBonum b := b = P4w.trueW
  deiCognitio c := c = P4w.trueW
  summaMentisVirtus m := m = P4w.mindW
  deumCognoscit m := m = P4w.mindW
  naturaDiversa x m := x = P4w.thingW ∧ m = P4w.mindW
  juvatAgendiPotentiam x m := x = P4w.goodW ∧ m = P4w.mindW
  coercetAgendiPotentiam x m := x = P4w.badW ∧ m = P4w.mindW
  communeHabetCumNatura x m :=
    (x = P4w.goodW ∨ x = P4w.mindW ∨ x = P4w.badW) ∧ m = P4w.mindW
  malumPerCommune x m := x = P4w.badW ∧ m = P4w.bodyW
  contrarius x m :=
    (x = P4w.badW ∧ m = P4w.mindW) ∨
    ((x = P4w.mindW ∨ x = P4w.mind2W) ∧ (m = P4w.mindW ∨ m = P4w.mind2W))
  naturaConvenit x m :=
    (x = P4w.goodW ∧ m = P4w.mindW) ∨ (x = P4w.mindW ∧ m = P4w.mindW)
  passionibusObnoxius m := m = P4w.mind2W
  naturaDiscrepat x m :=
    (x = P4w.mindW ∨ x = P4w.mind2W) ∧ (m = P4w.mindW ∨ m = P4w.mind2W)
  affectibusPassionumConflictatur m := m = P4w.mindW ∨ m = P4w.mind2W
  homoVarius m := m = P4w.mindW ∨ m = P4w.mind2W
  homoInconstans m := m = P4w.mindW ∨ m = P4w.mind2W
  summumBonumVirtutemSectantium b := b = P4w.goodW
  aequeGaudetDeSummoBono m b := m = P4w.mindW ∧ b = P4w.goodW
  sectaturVirtutem m := m = P4w.mindW
  cupitBonumAlteri m b n := m = P4w.mindW ∧ (b = P4w.goodW ∨ b = P4w.thingW) ∧ n = P4w.mindW
  disponitCorpusHumanumPluribusModisAffici x := x = P4w.thingW
  aptumRedditCorpusAdCorporaExternaPluribusModisAfficienda x := x = P4w.thingW
  corpusMinusAptumReddit y := y = P4w.badW
  utileHomini x := x = P4w.goodW ∨ x = P4w.thingW
  noxiumHomini y := y = P4w.badW
  conservatMotusQuietisRationem x := x = P4w.goodW
  aliamMotusQuietisRationemInducit y := y = P4w.badW
  conducitAdCommunemSocietatem x := x = P4w.goodW ∨ x = P4w.thingW
  efficitUtHominesConcorditerVivant x := x = P4w.goodW
  inducitDiscordiamInCivitatem y := y = P4w.badW
  directeBona a := a = P4w.affW1
  directeMala a := a = P4w.affW2
  Hilaritas h := h = P4w.goodW
  Melancholia m := m = P4w.badW
  excessumHabet a := a = P4w.badW ∨ a = P4w.cupW ∨ a = P4w.thingW
  Titillatio ti := ti = P4w.badW
  Dolor d := d = P4w.goodW
  excessumHabetAmor m x := m = P4w.mindW ∧
    (x = P4w.thingW ∨ x = P4w.mindW ∨ x = P4w.badW)
  bonumEstOdium m x := m = P4w.mindW ∧ x = P4w.goodW
  conaturDestruere m x := (m = P4w.mindW ∧ x = P4w.badW) ∨
    (m = P4w.mind2W ∧ x = P4w.mindW)
  compensatOdiumAmore m x := m = P4w.mindW ∧ x = P4w.mind2W
  perSeBonus a := a = P4w.goodW
  perSeMala a := a = P4w.affW2
  malumEstExistimatio m x := m = P4w.mindW ∧
    (x = P4w.mindW ∨ x = P4w.badW)
  malumEstDespectus m x := m = P4w.mindW ∧ x = P4w.badW
  favorRationiRepugnat m x := m = P4w.mind2W ∧ x = P4w.thingW
  favorCumRationeConvenit m x := m = P4w.mindW ∧ x = P4w.thingW
  favorExRationeOritur m x := m = P4w.mindW ∧ x = P4w.thingW
  exRationeOritur a := a = P4w.affW1
  summaAcquiescentia a := a = P4w.affW1
  virtusEst a := a = P4w.cupW
  inutilis a := a = P4w.affW2
  maximaSuiIgnorantia m := m = P4w.mindW
  maximamAnimiImpotentiamIndicat m := m = P4w.mindW
  parasitorumSeuAdulatorumPraesentiamAmat m := m = P4w.mindW
  generosorumPraesentiamOdit m := m = P4w.mindW
  gloriaRationiRepugnat a := a = P4w.goodW
  cupiditasExRatione c := c = P4w.affW1
  exAffectuPassionisDeterminatur m a := m = P4w.mindW ∧ a = P4w.thingW
  rationeDeterminariPotest m a := m = P4w.mindW ∧ a = P4w.thingW
  adUnamVelAliquotNecOmnesPartesRefertur a := a = P4w.affW1
  rationemUtilitatisTotiusHominisHabet a := a = P4w.goodW
  exRationisDictamineConcipit m x := m = P4w.mindW ∧ x = P4w.thingW
  aequeAfficiturDeReFuturaPraeteritaPraesenti m x := m = P4w.mindW ∧ x = P4w.thingW
  metuDucitur m := m = P4w.mind2W
  bonumTimoreMaliAgit m := m = P4w.mind2W
  cognitioMali c := c = P4w.affW2
  inadaequataCognitio c := c = P4w.affW2
  majusBonum x y := x = P4w.goodW ∧ y = P4w.mindW
  minusMalum x y := x = P4w.badW ∧ y = P4w.badW
  exRationisDuctuSequitur m x := m = P4w.mindW ∧ (x = P4w.goodW ∨ x = P4w.badW)
  bonumFuturumMajusQuamPraesens x y := x = P4w.goodW ∧ y = P4w.mindW
  malumPraesensMinusQuamFuturum x y := x = P4w.badW ∧ y = P4w.badW
  deNullaReMinusQuamDeMorteCogitat m := m = P4w.mindW
  sapientiaNonMortisSedVitaeMeditatioEst m := m = P4w.mindW
  liberNascitur m := m = P4w.mindW
  nullumBoniEtMaliConceptumFormat m := m = P4w.mindW
  aequeMagnaVirtusInDeclinandisSuperandisPericulis m := m = P4w.mindW
  vivitInterIgnaros m := m = P4w.mindW
  beneficiaIgnarorumDeclinareStudet m := m = P4w.mindW
  gratissimusErgaInvicem m n := m = P4w.mindW ∧ n = P4w.mindW
  doloMaloAgit m := m = P4w.mind2W
  cumFideAgit m := m = P4w.mindW
  magisLiberInCivitateQuamInSolitudine m := m = P4w.mindW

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
      · exact Or.inl (by
          show x ≠ P4w.godW ∧ P4w.bodyW =
            (if x = P4w.mindW then P4w.bodyW else P4w.mindW)
          simp [hxm, hxng])
      · show x ≠ P4w.godW ∧ P4w.bodyW =
          (if x = P4w.mindW then P4w.bodyW else P4w.mindW)
        simp [hxm, hxng]
    · refine ⟨P4w.mindW, mindW_ne_god, ?_, ?_, ?_⟩
      · intro h
        exact hxm h.symm
      · exact Or.inl (by
          show x ≠ P4w.godW ∧ P4w.mindW =
            (if x = P4w.mindW then P4w.bodyW else P4w.mindW)
          simp [hxm, hxng])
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
  refine ⟨⟨P4w.goodW, Or.inl rfl⟩, ⟨P4w.badW, rfl⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact ⟨P4w.mindW, mindW_ne_god, fun ⟨_, h1, _⟩ => h1,
      fun ⟨_, h1, _⟩ => h1⟩
  · exact ⟨P4w.mindW, mindW_ne_god, fun _ => trivial⟩
  · exact ⟨P4w.affW1, P4w.affW2, Or.inl rfl, Or.inr (Or.inl rfl),
      ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  · exact ⟨P4w.mindW, P4w.affW1, P4w.thingW, rfl, rfl, rfl⟩
  · refine ⟨P4w.cupW, P4w.mindW, rfl, ?_⟩
    exact ⟨Or.inl rfl, rfl⟩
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
    (Or.inl rfl) (Or.inl rfl) ⟨Or.inl rfl, rfl⟩ ?_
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
    ⟨Or.inl rfl, rfl⟩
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
    ⟨Or.inl rfl, rfl⟩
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
      ⟨by
        rcases hdefExt.1 with h | h
        · exact h
        · rcases hpass.2.2 with hc | h1
          · exact absurd (hc.symm.trans h) changeW_ne_affW2
          · exact absurd (h1.symm.trans h) affW1_ne_affW2,
       hpass.2.1⟩)
    (fun _ _ _ hsupAt => hsupAt)

/-! ## P4p7–P4p15 witnesses -/

/-- Lift membership in `{affW1, affW2}` to the witness's five-element
    `Affectus` / `intensior` disjunction. -/
private theorem memb5_of_memb2 {a : P4w}
    (h : a = P4w.affW1 ∨ a = P4w.affW2) :
    (a = P4w.affW1 ∨ a = P4w.affW2 ∨ a = P4w.falseW ∨ a = P4w.cupW ∨
      a = P4w.thingW) :=
  h.elim (fun h1 => Or.inl h1) (fun h2 => Or.inr (Or.inl h2))

/-- **P4p7 fires on `P4w`**: affect `affW2` is restrained/removed only by
    `affW1` (the bridged `coerceturPer`/`tolliturPer` graph), which is a
    contrary (`ContrariiAffectus affW1 affW2`) and more powerful
    (`potentior affW1 affW2`) affect. -/
theorem witness_47 :
    (∀ b : P4w, coerceturPer P4w.affW2 b →
      ContrariiAffectus b P4w.affW2 ∧ potentior b P4w.affW2) ∧
    (∀ b : P4w, tolliturPer P4w.affW2 b →
      ContrariiAffectus b P4w.affW2 ∧ potentior b P4w.affW2) :=
  prop_47_affectusPerContrariumFortiorem P4w.affW2 (Or.inr (Or.inl rfl))
    (by
      intro a' b' _ hb
      rw [hb.1, hb.2]
      exact ⟨⟨Or.inl rfl, Or.inr (Or.inl rfl), ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩,
        Or.inr (Or.inl ⟨rfl, rfl⟩)⟩)
    (by
      intro a' b' _ hb
      rw [hb.1, hb.2]
      exact ⟨⟨Or.inl rfl, Or.inr (Or.inl rfl), ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩,
        Or.inr (Or.inl ⟨rfl, rfl⟩)⟩)

/-- **P4p8 fires on `P4w`**: `affW1` is both a cognition of good and evil
    and (because it is a joy/sadness transition and `conscius` holds of
    it) the affect as conscious — both directions of the identity proved
    from the witness graphs. -/
theorem witness_48 :
    cognitioBoniEtMali P4w.affW1 ↔
      (Laetitia P4w.affW1 ∨ Tristitia P4w.affW1) ∧ conscius P4w.mindW P4w.affW1 :=
  prop_48_cognitioBoniEtMaliEstAffectus P4w.mindW P4w.affW1
    (fun _ c' h => by rw [h]; exact ⟨Or.inl rfl, rfl⟩)
    (fun _ c' hcons _ => hcons)

/-- **P4p9 fires on `P4w`**: affects `affW2` (cause `bodyW` imagined
    present) and `affW1` (cause `bodyW` imagined absent) at the same
    cause; the comparative `intensior affW2 affW1` is inhabited. -/
theorem witness_49 : intensior P4w.affW2 P4w.affW1 :=
  prop_49_affectusCausaPraesentiIntensior P4w.mindW P4w.bodyW
    P4w.affW2 P4w.affW1
    (Or.inr (Or.inl rfl)) (Or.inl rfl)
    ⟨Or.inr rfl, rfl⟩ ⟨Or.inl rfl, rfl⟩
    ⟨rfl, rfl⟩ ⟨rfl, rfl⟩
    (fun _ _ _ _ ha hb _ _ _ _ => ⟨ha, hb⟩)

/-- **P4p10 fires on `P4w`**: both comparison limbs inhabit the witness's
    `intensior` graph (near-future over far-future; recent over remote
    past). Disclosed: the witness's `intensior` graph is coarse (every
    `Affectus` member exceeds every other), so it shows the theorem
    fires, not the ordering's texture. -/
theorem witness_410 :
    intensior P4w.affW2 P4w.affW1 ∧ intensior P4w.affW2 P4w.affW1 :=
  prop_410_affectusCitoFuturoIntensior P4w.mindW P4w.thingW P4w.thingW
    P4w.affW2 P4w.affW1 P4w.affW2 P4w.affW1
    ⟨rfl, Or.inr rfl, rfl⟩ ⟨rfl, Or.inl rfl, rfl⟩
    ⟨rfl, Or.inr rfl, rfl⟩ ⟨rfl, Or.inl rfl, rfl⟩
    ⟨rfl, rfl⟩ ⟨rfl, rfl⟩ ⟨rfl, rfl⟩ ⟨rfl, rfl⟩
    (fun _ _ _ _ ha hb _ _ => ⟨memb5_of_memb2 ha.2.1, memb5_of_memb2 hb.2.1⟩)
    (fun _ _ _ _ hc hd _ _ => ⟨memb5_of_memb2 hc.2.1, memb5_of_memb2 hd.2.1⟩)

/-- **P4p11 fires on `P4w`**: the affect toward `thingW` imagined
    necessary (`affW2`) over the affect toward a possible/contingent
    thing (`affW1`). -/
theorem witness_411 : intensior P4w.affW2 P4w.affW1 :=
  prop_411_affectusNecessarioIntensior P4w.mindW P4w.thingW P4w.thingW
    P4w.affW2 P4w.affW1
    ⟨rfl, Or.inr rfl, rfl⟩ ⟨rfl, Or.inl rfl, rfl⟩
    ⟨rfl, rfl⟩
    (Or.inl ⟨thingW_ne_god, fun _ => trivial⟩)
    (fun _ _ _ _ _ ha hb _ _ => ⟨memb5_of_memb2 ha.2.1, memb5_of_memb2 hb.2.1⟩)

/-- **P4p12 fires on `P4w`**: `thingW` is known not to exist at present
    and is `Possibile`; the affect toward it (`affW2`) over the affect
    toward a `Contingens` thing (`affW1`). -/
theorem witness_412 : intensior P4w.affW2 P4w.affW1 :=
  prop_412_affectusPossibiliIntensiorContingente P4w.mindW P4w.thingW P4w.thingW
    P4w.affW2 P4w.affW1
    ⟨rfl, Or.inr rfl, rfl⟩ ⟨rfl, Or.inl rfl, rfl⟩
    rfl
    ⟨thingW_ne_god, fun _ => trivial⟩
    ⟨thingW_ne_god, fun ⟨_, hp⟩ => hp.1, fun ⟨_, hp⟩ => hp.1⟩
    (fun _ _ _ _ _ ha hb _ _ _ => ⟨memb5_of_memb2 ha.2.1, memb5_of_memb2 hb.2.1⟩)

/-- **P4p13 fires on `P4w`**: the affect toward the contingent-to-us
    `thingW` (`affW1`, fainter) and the affect toward the past thing
    (`affW2`); `intensior affW2 affW1` is the *remissior* claim's
    orientation. -/
theorem witness_413 : intensior P4w.affW2 P4w.affW1 :=
  prop_413_affectusContingentiPraeteritoRemissior P4w.mindW P4w.thingW P4w.thingW
    P4w.affW1 P4w.affW2
    ⟨rfl, Or.inl rfl, rfl⟩ ⟨rfl, Or.inr rfl, rfl⟩
    rfl
    ⟨thingW_ne_god, fun ⟨_, hp⟩ => hp.1, fun ⟨_, hp⟩ => hp.1⟩
    ⟨rfl, rfl⟩
    (fun _ _ _ _ _ ha hb _ _ _ => ⟨memb5_of_memb2 hb.2.1, memb5_of_memb2 ha.2.1⟩)

/-- **P4p14 fires on `P4w`** (consuming `prop_41`, `prop_48`, `prop_47`):
    both limbs inhabited — nothing positive of affect `affW2` is removed
    by the true cognition `affW1` (`¬ tolliturPraesentiaVeri posW affW1`
    from the disjointness of `posW` and `badPosW`, no vacuous falsity
    elimination), and coercion of `affW2` by `affW1` gives `Affectus
    affW1` and `ContrariiAffectus affW1 affW2` with `potentior affW1
    affW2`. -/
theorem witness_414 :
    ¬ tolliturPraesentiaVeri P4w.posW P4w.affW1 ∧
      (coerceturPer P4w.affW2 P4w.affW1 →
        Affectus P4w.affW1 ∧ ContrariiAffectus P4w.affW1 P4w.affW2 ∧
          potentior P4w.affW1 P4w.affW2) :=
  prop_414_veraCognitioNullumAffectumCoercet P4w.mindW P4w.affW1
    P4w.affW2 P4w.posW
    rfl (Or.inr rfl)
    (Or.inr (Or.inl rfl)) ⟨Or.inr rfl, rfl⟩
    (fun a' h => by
      rcases h with rfl | rfl | rfl | rfl | rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr (Or.inl rfl))
      · exact Or.inl rfl
      · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr rfl))))
    (by
      intro i' t' p' _hf _hv hp ht
      exact absurd (hp.2.symm.trans ht.1) posW_ne_badPosW)
    (fun _ c' h => by rw [h]; exact ⟨Or.inl rfl, rfl⟩)
    (fun _ c' hcons _ => hcons)
    (fun c' h => by
      rcases h with h | h
      · rw [h]; exact Or.inl rfl
      · rw [h]; exact Or.inr (Or.inl rfl))
    (by
      intro a' b' _ hb
      rw [hb.1, hb.2]
      exact ⟨⟨Or.inl rfl, Or.inr (Or.inl rfl), ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩,
        Or.inr (Or.inl ⟨rfl, rfl⟩)⟩)
    (by
      intro a' b' _ hb
      rw [hb.1, hb.2]
      exact ⟨⟨Or.inl rfl, Or.inr (Or.inl rfl), ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩,
        Or.inr (Or.inl ⟨rfl, rfl⟩)⟩)

/-- **P4p15 fires on `P4w`** (consuming `prop_48`, `prop_45`, `prop_43`):
    the desire `cupW` arising from the true cognition `affW1` is
    extinguished/coerced by the other desire `thingW` (which arises from
    the affect `affW1` we undergo). -/
theorem witness_415 :
    ∃ d : P4w, Cupiditas d ∧ d ≠ P4w.cupW ∧
      (restinguiturPer P4w.cupW d ∨ coerceturPer P4w.cupW d) :=
  prop_415_cupiditasExVeraCognitioneRestinguiPotest P4w.mindW P4w.affW1
    P4w.cupW P4w.thingW P4w.affW1 P4w.bodyW P4w.essW
    rfl mindW_ne_god
    rfl (Or.inr rfl)
    ⟨P4w.mindW, rfl, Or.inl rfl, rfl⟩ ⟨Or.inl rfl, Or.inl rfl⟩
    ⟨P4w.mindW, rfl, Or.inr rfl, rfl⟩ thingW_ne_cupW
    ⟨Or.inr rfl, Or.inl rfl⟩ (Or.inl rfl)
    ⟨Or.inl rfl, rfl, Or.inr rfl⟩ ⟨rfl, rfl⟩ ⟨Or.inl rfl, rfl⟩
    (fun _ c' h => by rw [h]; exact ⟨Or.inl rfl, rfl⟩)
    (fun _ c' hcons _ => hcons)
    (fun c' h => by
      rcases h with h | h
      · rw [h]; exact Or.inl rfl
      · rw [h]; exact Or.inr (Or.inl rfl))
    (fun c' hc => by
      rcases hc with ⟨_, _, hx, _⟩
      rcases hx with rfl | rfl
      · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr rfl))))
    (by
      intro m' p' f' hp _hcon
      rintro ⟨hp2, _⟩
      rcases hp.2.2 with hc | h1
      · exact changeW_ne_affW2 (hc.symm.trans hp2)
      · exact affW1_ne_affW2 (h1.symm.trans hp2))
    (fun _ _ _ _ hce => hce)
    (fun _ _ _ _ hf _ _ => hf.1)
    (fun _ _ _ _ hf _ _ _ => hf.1)
    (by
      intro i' c' d' a' f' x' _ _ _ _ _ hd _ _ _ _ _ _
      rcases hd with ⟨_, _, hx, _⟩
      exact Or.inr (Or.inr hx))
    (fun c' d' hc hd _ _ _ => by
      rcases hc with ⟨_, _, hx, _⟩
      rcases hd with ⟨_, _, hy, _⟩
      exact Or.inl ⟨hx, hy⟩)


/-! ## P4p16–P4p25 witnesses -/

/-- **P4p16 fires on `P4w`**: the future-regarding cognition `affW1`, the
    desire `cupW` arising from it, and the desire `thingW` for present
    pleasant things; the comparative-ease disjunction `faciliusCoercetur
    cupW thingW ∨ faciliusRestinguitur cupW thingW` holds (the witness's
    two graphs are the same narrow pair, disclosed). -/
theorem witness_416 :
    faciliusCoercetur P4w.cupW P4w.thingW ∨
      faciliusRestinguitur P4w.cupW P4w.thingW :=
  prop_416_cupiditasFuturaFaciliusCoercetur P4w.affW1 P4w.cupW P4w.thingW
    rfl rfl
    ⟨P4w.mindW, rfl, Or.inl rfl, rfl⟩ ⟨Or.inl rfl, Or.inl rfl⟩
    ⟨P4w.mindW, rfl, Or.inr rfl, rfl⟩ rfl
    (fun _i _c _d _hc _hf hcup' _hor _hd hs => by
      rcases hcup' with ⟨h, _hh, hEss⟩
      exact Or.inl ⟨hEss.1, hs⟩)

/-- **P4p17 fires on `P4w`**: the true cognition `affW1` concerned with the
    contingent `thingW`; the desire `cupW` is more easily coerced than the
    desire `thingW` for present things. -/
theorem witness_417 :
    faciliusCoercetur P4w.cupW P4w.thingW :=
  prop_417_cupiditasContingentiaFaciliusCoercetur P4w.affW1 P4w.cupW
    P4w.thingW P4w.thingW
    rfl (Or.inr rfl)
    ⟨thingW_ne_god, fun ⟨_, hp⟩ => hp.1, fun ⟨_, hp⟩ => hp.1⟩ ⟨rfl, rfl⟩
    ⟨P4w.mindW, rfl, Or.inl rfl, rfl⟩ ⟨Or.inl rfl, Or.inl rfl⟩
    ⟨P4w.mindW, rfl, Or.inr rfl, rfl⟩ rfl
    (fun _i _c _d _x _hc _hv _hcont _hvers hcup' _hor _hd hpres => by
      rcases hcup' with ⟨h, _hh, hEss⟩
      exact ⟨hEss.1, hpres⟩)

/-- **P4p18 fires on `P4w`**: the desire `cupW` arising from the joy
    `affW1` is stronger (`potentior`) than the desire `thingW` arising
    from the sadness `affW2`. Disclosed: the joy `affW1` and the sadness
    `affW2` are now DISTINCT elements (the `transitioAdMinoremPerfectionem`
    move for P4p41), so "the witness's one affect is both a joy and a
    sadness transition" holds at `affW1` only in the pre-move model and no
    longer describes `witness_418`'s inputs; and `potentior`'s third
    disjunct `(x = cupW ∨ x = thingW)` ignores its second argument, so the
    conclusion fires through that disjunct alone (the bridge proof never
    uses `hl`/`ht`). -/
theorem witness_418 : potentior P4w.cupW P4w.thingW :=
  prop_418_cupiditasExLaetitiaFortior P4w.affW1 P4w.affW2 P4w.cupW P4w.thingW
    rfl rfl
    ⟨P4w.mindW, rfl, Or.inl rfl, rfl⟩ ⟨P4w.mindW, rfl, Or.inr rfl, rfl⟩
    ⟨Or.inl rfl, Or.inl rfl⟩ ⟨Or.inr rfl, Or.inr rfl⟩
    (fun _l _t _c _d _hl _ht _hc _hd horc _hord =>
      Or.inr (Or.inr horc.1))

/-- **P4p19 fires on `P4w`** (consuming `prop_48` twice): the man `mindW`
    judges `goodW` good and `badW` bad; by `prop_48`'s identity the
    judgment's cognition is a joy/sadness as conscious, and the two
    bridges yield `cupit mindW goodW` and `aversatur mindW badW`. -/
theorem witness_419 :
    (∀ x : P4w, judicatBonum P4w.mindW x → cupit P4w.mindW x) ∧
      (∀ y : P4w, judicatMalum P4w.mindW y → aversatur P4w.mindW y) :=
  prop_419_quodBonumJudicatAppetitQuodMalumAversatur P4w.mindW rfl
    (fun _m _x _hh _hj => ⟨P4w.affW1, rfl⟩)
    (fun _m c' h => by rw [h]; exact ⟨Or.inl rfl, rfl⟩)
    (fun _m c' hcons _h => hcons)
    (fun m' x' _i hh hj _hc _h => ⟨hh, Or.inl hj.2⟩)
    (fun m' y' _i hh hj _hc _h => ⟨hh, hj.2⟩)

/-- **P4p20 fires on `P4w`**: both limbs hold at `mindW` — seeking one's
    own utility yields `Virtus mindW` (D8 holds: the actual essence
    `essW` has the power), and neglecting it yields `impotens mindW`. -/
theorem witness_420 :
    (suumUtileQuaerit P4w.mindW → Virtus P4w.mindW) ∧
      (neglegitSuumUtile P4w.mindW → impotens P4w.mindW) :=
  prop_420_suumUtileQuaerensVirtutePraeditus P4w.mindW P4w.essW rfl ⟨rfl, rfl⟩
    (fun _m' _f' hh hf _hq => ⟨hh, P4w.essW, ⟨rfl, hf.2⟩, rfl⟩)
    (fun _m' hh _hneg => hh)

/-- **P4p21 fires on `P4w`**: `cupitBeateVivere mindW` holds (`mindW`),
    so the consequent `cupitExistere mindW` is inhabited. -/
theorem witness_421 : cupitExistere P4w.mindW :=
  prop_421_cupitBeatumEsseCupitExistere P4w.mindW rfl
    (fun _m _hh h => h) rfl

/-- **P4p22 fires on `P4w`**: no conatus of the virtuous man `mindW`
    admits `priusConcipiPotest` (the witness's ordering graph is the
    pair `(goodW, badW)`, disjoint from `Virtus`'s `mindW` — disclosed). -/
theorem witness_422 :
    ∀ f : P4w, conatus f P4w.mindW → ¬ priusConcipiPotest P4w.mindW f :=
  prop_422_nullaVirtusPriorConatu P4w.mindW
    ⟨rfl, P4w.essW, ⟨rfl, rfl⟩, rfl⟩
    (fun _h' _f hv' _hf' hp => goodW_ne_mindW (hp.1.symm.trans hv'.1))

/-- **P4p23 fires on `P4w`**: at the man `mindW` (determined from
    inadequate ideas) the from-virtue limb `¬ exVirtuteAgit mindW` holds.
    Disclosed: the understanding limb
    `determinaturExEoQuodIntelligit mindW → exVirtuteAgit mindW` is only
    VACUOUSLY true on `P4w` — `determinaturExIdeisInadaequatis` (`mindW`)
    and `determinaturExEoQuodIntelligit`/`exVirtuteAgit` (`thingW`) are
    disjoint, so the antecedent is false at `mindW`; the understanding
    side is NOT witnessed non-vacuously here. No element can satisfy
    both determination graphs with the theorem's bridges: `hnon` would
    yield `¬ exVirtuteAgit` and `haff` would yield `exVirtuteAgit`. -/
theorem witness_423 :
    ¬ exVirtuteAgit P4w.mindW ∧
      (determinaturExEoQuodIntelligit P4w.mindW → exVirtuteAgit P4w.mindW) :=
  prop_423_exIdeisInadaequatisNonExVirtute P4w.mindW rfl
    (fun _m' hi hv => thingW_ne_mindW (hv.symm.trans hi))
    (fun _m h => h)

/-- **P4p24 fires on `P4w`**: both sides of the *nihil aliud … quam*
    biconditional hold at `mindW` (the three fields share the graph
    `mindW`, disclosed). -/
theorem witness_424 :
    exVirtuteAbsoluteAgit P4w.mindW ↔
      exDuctuRationisAgit P4w.mindW ∧
        exFundamentoSuumUtileQuaerendi P4w.mindW :=
  prop_424_exVirtuteAbsoluteExDuctuRationis P4w.mindW
    (fun _m h => ⟨h, h⟩)
    (fun _m h _h2 => h)

/-- **P4p25 fires on `P4w`**: no other thing `x` is such that `mindW`
    strives to preserve his being for its sake (the witness's
    for-another's-sake graph is the pair `(goodW, badW)`, disjoint from
    `mindW` — disclosed). -/
theorem witness_425 :
    ∀ x : P4w, ¬ alteriusReiCausaConservareConatur P4w.mindW x :=
  prop_425_nemoSuumEsseAlteriusReiCausaConservat P4w.mindW P4w.essW rfl
    ⟨rfl, rfl⟩
    (fun _m' _f _x hh' _hf' hx => goodW_ne_mindW (hx.1.symm.trans hh'))


/-! ## P4p26–P4p35 witnesses -/

/-- **P4p26 fires on `P4w`**: the reason-striving graph and the
    understanding graph coincide on `(thingW, mindW)` (the biconditional
    holds both ways); the reason-user `mindW` judges `thingW` useful and
    `thingW` conduces to understanding — both limbs inhabited. -/
theorem witness_426 :
    (∀ x : P4w, exRationeConatur x P4w.mindW ↔ intelligit P4w.mindW x) ∧
      (rationeUtitur P4w.mindW →
        ∀ x : P4w, judicatUtileSibi P4w.mindW x →
          adIntelligendumConducit x) :=
  prop_426_exRationeNihilAliudQuamIntelligere P4w.mindW
    (fun m' x' => by
      constructor
      · rintro ⟨rfl, rfl⟩; exact ⟨rfl, rfl⟩
      · rintro ⟨rfl, rfl⟩; exact ⟨rfl, rfl⟩)
    (fun m' x' _hr hj => by
      rcases hj with ⟨_, rfl⟩
      rfl)

/-- **P4p27 fires on `P4w`**: `goodW` is certainly known good (`certoScimus
    BonumAutMalum goodW` via `goodW`) and really conduces to understanding
    — the positive disjunct inhabited. -/
theorem witness_427 :
    reveraConducitAdIntelligendum P4w.goodW ∨
      impeditIntelligere P4w.goodW :=
  prop_427_certoScimusNisiAdIntelligendum P4w.goodW (Or.inl rfl)
    (fun x' hx => by
      rcases hx with rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr rfl)

/-- **P4p28 fires on `P4w`**: `trueW` is both the mind's highest good and
    the cognition of God; `mindW` has the mind's highest virtue and knows
    God — both biconditionals hold at the witness elements. -/
theorem witness_428 :
    (summumMentisBonum P4w.trueW ↔ deiCognitio P4w.trueW) ∧
      (summaMentisVirtus P4w.mindW ↔ deumCognoscit P4w.mindW) :=
  prop_428_summumBonumSummaVirtus P4w.trueW P4w.mindW
    (fun b' => by constructor <;> (rintro h; exact h))
    (fun m' => by constructor <;> (rintro h; exact h))

/-- **P4p29 fires on `P4w`**: `thingW` has a nature wholly different from
    `mindW`'s and neither helps nor checks `mindW`'s power; `goodW`
    (Bonum) and `badW` (MalumIV) both have something in common with
    `mindW`'s nature — both limbs inhabited non-vacuously. -/
theorem witness_429 :
    (∀ x : P4w, ResSingularis x → naturaDiversa x P4w.mindW →
      ¬ juvatAgendiPotentiam x P4w.mindW ∧
        ¬ coercetAgendiPotentiam x P4w.mindW) ∧
      (∀ x : P4w, (Bonum x ∨ MalumIV x) →
        communeHabetCumNatura x P4w.mindW) :=
  prop_429_naturaDiversaNecJuvatNecCoercet P4w.mindW
    (fun x hd => by
      rcases hd with ⟨rfl, _⟩
      rintro ⟨hc, _⟩
      rcases hc with h | h | h <;> exact P4w.noConfusion h)
    (fun x _hs hnc => by
      rintro (hj | hc)
      · rcases hj with ⟨rfl, _⟩
        exact hnc ⟨Or.inl rfl, rfl⟩
      · rcases hc with ⟨rfl, _⟩
        exact hnc ⟨Or.inr (Or.inr rfl), rfl⟩)
    (fun x hx => by
      simp only [Bonum, MalumIV, certoScimusUtile,
        certoScimusImpedireQuominusBonumCompotes] at hx
      rcases hx with (rfl | rfl) | rfl
      · exact ⟨Or.inl rfl, rfl⟩
      · exact ⟨Or.inr (Or.inl rfl), rfl⟩
      · exact ⟨Or.inr (Or.inr rfl), rfl⟩)

/-- **P4p30 fires on `P4w`**: at `mindW` the evil-through-commonality
    relation is empty (`malumPerCommune` is inhabited off-subject at
    `(badW, bodyW)`, disclosed); `badW` is `MalumIV` and contrary to
    `mindW` — both limbs inhabited. -/
theorem witness_430 :
    (∀ x : P4w, ¬ malumPerCommune x P4w.mindW) ∧
      (∀ x : P4w, MalumIV x → contrarius x P4w.mindW) :=
  prop_430_nullaResPerCommuneMala P4w.mindW
    (fun x hx => by
      rcases hx with ⟨_, hm⟩
      exact bodyW_ne_mindW hm.symm)
    (fun x hx => by
      simp only [MalumIV, certoScimusImpedireQuominusBonumCompotes] at hx
      rcases hx with rfl
      exact ⟨rfl, rfl⟩)
    (fun x hx => by
      rcases hx with ⟨rfl, _⟩
      exact Or.inl ⟨rfl, rfl⟩)

/-- **P4p31 fires on `P4w`**: `goodW` agrees in nature with `mindW` and is
    `Bonum` (the positive conclusion inhabited). -/
theorem witness_431 : Bonum P4w.goodW :=
  prop_431_naturaConvenitNecessarioBonum P4w.goodW P4w.mindW
    (Or.inl ⟨rfl, rfl⟩)
    (fun x' _m' hc hM => by
      simp only [MalumIV, certoScimusImpedireQuominusBonumCompotes] at hM
      rcases hc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact goodW_ne_badW hM
      · exact mindW_ne_badW hM)
    (fun x' _m' hc _hM => by
      rcases hc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact Or.inl rfl
      · exact Or.inr rfl)

/-- **P4p32 fires on `P4w`**: `mind2W` is subject to passions and does not
    agree in nature with himself (`naturaConvenit` holds only for
    `(goodW,mindW)` and `(mindW,mindW)`) — the negative conclusion
    inhabited. DISCLOSED: this fires on the DIAGONAL `(mind2W, mind2W)`,
    and `passionibusObnoxius mind2W` is not a `Homo` premise (P4p32's
    subject class is unrestricted). -/
theorem witness_432 :
    ¬ naturaConvenit P4w.mind2W P4w.mind2W :=
  prop_432_passioneObnoxiiNonConveniunt P4w.mind2W P4w.mind2W rfl rfl
    (fun m' n' hpm hpn => by
      rcases hpm with rfl
      rcases hpn with rfl
      intro hc
      rcases hc with ⟨h1, _⟩ | ⟨h1, _⟩
      · exact P4w.noConfusion h1
      · exact P4w.noConfusion h1)

/-- **P4p33 fires on `P4w`**: the conflicted man `mindW` differs in
    nature (the discrepat graph covers the conflicted pair), and `mindW`
    is variable and inconstant — both limbs inhabited. DISCLOSED: the
    relation conclusion fires on the DIAGONAL `(mindW, mindW)`;
    `naturaDiscrepat` is a reflexive square on `{mindW, mind2W}`, so
    `mindW` differs from itself (coarse graph artefact). -/
theorem witness_433 :
    naturaDiscrepat P4w.mindW P4w.mindW ∧
      (homoVarius P4w.mindW ∧ homoInconstans P4w.mindW) :=
  prop_433_hominesNaturaDiscreparePossunt P4w.mindW P4w.mindW
    rfl rfl (Or.inl rfl) (Or.inl rfl)
    (fun m' n' _hm _hn hcm hcn => by
      rcases hcm with rfl | rfl <;> rcases hcn with rfl | rfl
      · exact ⟨Or.inl rfl, Or.inl rfl⟩
      · exact ⟨Or.inl rfl, Or.inr rfl⟩
      · exact ⟨Or.inr rfl, Or.inl rfl⟩
      · exact ⟨Or.inr rfl, Or.inr rfl⟩)
    (fun m' _hm hc => by
      rcases hc with rfl | rfl
      · exact ⟨Or.inl rfl, Or.inl rfl⟩
      · exact ⟨Or.inr rfl, Or.inr rfl⟩)

/-- **P4p34 fires on `P4w`**: the conflicted man `mindW` is contrary
    (the contrarius graph covers the conflicted pairs) — conclusion
    inhabited. DISCLOSED: `contrarius mindW mindW` fires on the DIAGONAL
    (`contrarius` is a reflexive square on `{mindW, mind2W}`), so `mindW`
    is contrary to itself (coarse graph artefact); no non-diagonal `Homo`
    pair exists. -/
theorem witness_434 : contrarius P4w.mindW P4w.mindW :=
  prop_434_hominesInvicemContrarii P4w.mindW P4w.mindW
    rfl rfl (Or.inl rfl) (Or.inl rfl)
    (fun m' n' _hm _hn hcm hcn => by
      rcases hcm with rfl | rfl <;> rcases hcn with rfl | rfl
      · exact Or.inr ⟨Or.inl rfl, Or.inl rfl⟩
      · exact Or.inr ⟨Or.inl rfl, Or.inr rfl⟩
      · exact Or.inr ⟨Or.inr rfl, Or.inl rfl⟩
      · exact Or.inr ⟨Or.inr rfl, Or.inr rfl⟩)

/-- **P4p35 fires on `P4w`**: the reason-governed man `mindW` agrees in
    nature with himself (`naturaConvenit mindW mindW`) — conclusion
    inhabited. DISCLOSED: this fires on the DIAGONAL `(mindW, mindW)`;
    `naturaConvenit` is reflexive at `mindW` (coarse graph artefact), and
    no non-diagonal `Homo` pair exists. -/
theorem witness_435 : naturaConvenit P4w.mindW P4w.mindW :=
  prop_435_exDuctuRationisConveniunt P4w.mindW P4w.mindW
    rfl rfl rfl rfl
    (fun m' n' _hm _hn hrm hrn => by
      rcases hrm with rfl
      rcases hrn with rfl
      exact Or.inr ⟨rfl, rfl⟩)


/-! ## P4p36–P4p45 witnesses -/

/-- **P4p36 fires on `P4w`**: `goodW` is the highest good of those who
    pursue virtue, `mindW` (a `Homo`) has something in common with its
    nature (`communeHabetCumNatura goodW mindW` holds) and can equally
    rejoice in it — both limbs inhabited non-vacuously. -/
theorem witness_436 :
    (∀ m : P4w, Homo m → communeHabetCumNatura P4w.goodW m) ∧
      (∀ m : P4w, Homo m → aequeGaudetDeSummoBono m P4w.goodW) :=
  prop_436_summumBonumOmnibusCommune P4w.goodW rfl
    (fun b' hb' m' hm' => by
      rcases hb' with rfl
      rcases hm' with rfl
      exact ⟨Or.inl rfl, rfl⟩)
    (fun b' hb' m' hm' _hc => by
      rcases hb' with rfl
      rcases hm' with rfl
      exact ⟨rfl, rfl⟩)

/-- **P4p37 fires on `P4w`**: the virtue-pursuer `mindW` desires `goodW`
    for himself (`cupit mindW goodW`) and desires it for the other man.
    DISCLOSED: only `mindW` is a `Homo` on this world, so the *reliquis
    hominibus* limb `∀ n, Homo n → cupitBonumAlteri mindW goodW n` fires
    on the DIAGONAL (`n = mindW`) — there is no second `Homo` element. -/
theorem witness_437 :
    ∀ n : P4w, Homo n → cupitBonumAlteri P4w.mindW P4w.goodW n :=
  prop_437_bonumSibiAppetitumAliisCupit P4w.mindW P4w.goodW rfl rfl
    ⟨rfl, Or.inl rfl⟩
    (fun m' b' n' hm' _hsv happ' hn' => by
      rcases hm' with rfl
      rcases hn' with rfl
      exact ⟨rfl, happ'.2, rfl⟩)

/-- **P4p38 fires on `P4w`**: `thingW` satisfies BOTH subject clauses
    (disposing the human body and rendering it apt for affecting external
    bodies) and is `utileHomini`; `badW` renders the body less apt and is
    `noxiumHomini` — both limbs inhabited non-vacuously. -/
theorem witness_438 : utileHomini P4w.thingW ∧ noxiumHomini P4w.badW :=
  prop_438_quodCorpusDisponitHominiUtile P4w.thingW P4w.badW
    (Or.inl rfl) rfl
    (fun x' hx' => by
      rcases hx' with h | h <;> exact Or.inr h)
    (fun y' hy' => hy')

/-- **P4p39 fires on `P4w`**: `goodW` preserves the ratio of motion and
    rest of the human body's parts and is `Bonum`; `badW` induces another
    ratio and is `MalumIV` — both limbs inhabited. -/
theorem witness_439 : Bonum P4w.goodW ∧ MalumIV P4w.badW :=
  prop_439_rationemMotusQuietisConservantBona P4w.goodW P4w.badW rfl rfl
    (fun x' hx' => by
      rcases hx' with rfl
      exact Or.inl rfl)
    (fun y' hy' => by
      rcases hy' with rfl
      rfl)

/-- **P4p40 fires on `P4w`**: `goodW` satisfies both the *conducit ad
    communem societatem* and the *efficit ut homines concorditer vivant*
    clause and is `utileHomini`; `badW` brings discord into the
    commonwealth and is `MalumIV` — both limbs inhabited. -/
theorem witness_440 : utileHomini P4w.goodW ∧ MalumIV P4w.badW :=
  prop_440_quaeAdCommunemSocietatemConducuntUtilia P4w.goodW P4w.badW
    (Or.inl (Or.inl rfl)) rfl
    (fun x' hx' => by
      rcases hx' with h | h
      · rcases h with rfl | rfl
        · exact Or.inl rfl
        · exact Or.inr rfl
      · rcases h with rfl
        exact Or.inl rfl)
    (fun y' hy' => by
      rcases hy' with rfl
      rfl)

/-- **P4p41 fires on `P4w`**: `affW1` is a joy (`transitioAdMajorem
    Perfectionem`) and `affW2` is a sadness (the widened
    `transitioAdMinoremPerfectionem`); the joy is not directly bad and is
    directly good, the sadness is directly bad. DISCLOSED: the joy and the
    sadness here are DISTINCT elements (`affW1`, `affW2`) — the witness
    moved `transitioAdMinoremPerfectionem` off `affW1` to `affW2` for this
    theorem, precisely so that the two limbs are not both read at `affW1`. -/
theorem witness_441 :
    (¬ directeMala P4w.affW1 ∧ directeBona P4w.affW1) ∧
      directeMala P4w.affW2 :=
  prop_441_laetitiaDirecteBonaTristitiaDirecteMala P4w.affW1 P4w.affW2 rfl
    rfl
    (fun l' hl' => by
      rcases hl' with rfl
      exact ⟨fun h => P4w.noConfusion h, rfl⟩)
    (fun t' ht' => ht')

/-- **P4p42 fires on `P4w`**: `goodW` is cheerfulness (and `Bonum`,
    without excess); `badW` is melancholy (and `MalumIV`) — both limbs
    inhabited. -/
theorem witness_442 :
    (¬ excessumHabet P4w.goodW ∧ Bonum P4w.goodW) ∧
      MalumIV P4w.badW :=
  prop_442_hilaritasSemperBonaMelancholiaSemperMala P4w.goodW P4w.badW rfl rfl
    (fun h' hh' => by
      rcases hh' with rfl
      exact ⟨fun h => by
        rcases h with h1 | h1
        · exact P4w.noConfusion h1
        · rcases h1 with h2 | h2
          · exact P4w.noConfusion h2
          · exact P4w.noConfusion h2,
        Or.inl rfl⟩)
    (fun m' hm' => by
      rcases hm' with rfl
      rfl)

/-- **P4p43 fires on `P4w`**: `badW` is titillation, admits of excess and
    is `MalumIV`; `goodW` is pain and `Bonum` — the second limb
    `MalumIV badW → Bonum goodW` is inhabited (its antecedent true and its
    consequent true). -/
theorem witness_443 :
    (excessumHabet P4w.badW ∧ MalumIV P4w.badW) ∧
      (MalumIV P4w.badW → Bonum P4w.goodW) :=
  prop_443_titillatioExcessumHabetDolorEatenusBonus P4w.badW P4w.goodW rfl rfl
    (fun ti' ht' => by
      rcases ht' with rfl
      exact ⟨Or.inl rfl, rfl⟩)
    (fun ti' d' ht' hd' _hm => by
      rcases ht' with rfl
      rcases hd' with rfl
      exact Or.inl rfl)

/-- **P4p44 fires on `P4w`**: `mindW` loves `thingW` (`Amor mindW
    thingW`) and that love admits of excess; the desire `cupW` is a
    `Cupiditas` and admits of excess — both limbs inhabited. -/
theorem witness_444 :
    excessumHabetAmor P4w.mindW P4w.thingW ∧ excessumHabet P4w.cupW :=
  prop_444_amorCupiditasExcessumHaberePossunt P4w.mindW P4w.thingW P4w.cupW
    ⟨rfl, Or.inl rfl⟩ ⟨P4w.mindW, rfl, Or.inl rfl, rfl⟩
    (fun m' x' hm' => by
      rcases hm' with ⟨h1, h2⟩
      exact ⟨h1, h2⟩)
    (fun c' hc' => by
      obtain ⟨h, hh, hx⟩ := hc'
      rcases hh with rfl
      rcases hx.1 with h1 | h1
      · exact Or.inr (Or.inl h1)
      · exact Or.inr (Or.inr h1))

/-- **P4p45 fires on `P4w`**: `mindW` hates `badW` (`Odium mindW badW`),
    endeavouring to destroy it (`conaturDestruere mindW badW`), and that
    hatred is NOT good (`¬ bonumEstOdium mindW badW`) — the predicate
    `bonumEstOdium` is inhabited elsewhere (`(mindW, goodW)`), so the
    negated conclusion is non-vacuous. -/
theorem witness_445 : ¬ bonumEstOdium P4w.mindW P4w.badW :=
  prop_445_odiumNunquamBonum P4w.mindW P4w.badW (Or.inl ⟨rfl, rfl⟩)
    (fun m' x' hm' => by
      rcases hm' with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact Or.inl ⟨h1, h2⟩
      · exact Or.inr ⟨h1, h2⟩)
    (fun m' x' hm' hg => by
      rcases hm' with ⟨_, h2⟩ | ⟨h1, _⟩
      · rcases hg with ⟨_, hx2⟩
        exact goodW_ne_badW (hx2.symm.trans h2)
      · rcases hg with ⟨hx1, _⟩
        exact mind2W_ne_mindW (h1.symm.trans hx1))


/-! ## P4p46–P4p55 witnesses -/

/-- **P4p46 fires on `P4w`**: `mindW` (a `Homo`, living from reason) and
    the other person `mind2W` who hates him (`Odium mind2W mindW`) — the
    man compensates that hatred with love. DISCLOSED: `mind2W` is not a
    `Homo` on this world (`Homo` has only `mindW`), so the hater is
    `mind2W`; the pair `(mind2W, mindW)` was added to the `Odium` graph
    for this theorem (and `conaturDestruere` carried the same pair for
    the P4p45 witness). -/
theorem witness_446 : compensatOdiumAmore P4w.mindW P4w.mind2W :=
  prop_446_odiumAmoreCompensat P4w.mindW P4w.mind2W rfl rfl
    (Or.inr ⟨rfl, rfl⟩)
    (fun m' x' hm' _hduc' hod' => by
      rcases hm' with rfl
      rcases hod' with ⟨_, h2⟩ | ⟨h1, _⟩
      · exact absurd h2 mindW_ne_badW
      · exact ⟨rfl, h1⟩)

/-- **P4p47 fires on `P4w`**: `affW1` is a hope (`Spes`, 3ad12: joy with
    an inconstant image of a future/past thing whose outcome we doubt)
    and `affW2` is a fear (`Metus`, 3ad13: the same with the sadness
    genus); neither is `perSeBonus` (the graph holds only at `goodW`).
    DISCLOSED: the world's Pars III fields needed for the two defs
    (`inconstans`, `dubitatDeEventu`, the imagining/recollection
    predicates) were widened from `False` to narrow graphs for this
    block; they are not a claim about the text. -/
theorem witness_447 : ¬ perSeBonus P4w.affW1 ∧ ¬ perSeBonus P4w.affW2 :=
  prop_447_spesMetusNonPerSeBoni P4w.affW1 P4w.affW2
    ⟨rfl, Or.inl rfl, P4w.mindW, P4w.thingW, P4w.thingW,
      ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inl rfl, rfl⟩, ⟨rfl, rfl⟩, rfl,
      ⟨rfl, rfl⟩⟩
    ⟨rfl, Or.inr rfl, P4w.mindW, P4w.thingW, P4w.thingW,
      ⟨rfl, Or.inr rfl⟩, ⟨rfl, Or.inr rfl, rfl⟩, ⟨rfl, rfl⟩, rfl,
      ⟨rfl, rfl⟩⟩
    (fun _ _ hs' ht' =>
      ⟨fun h => P4w.noConfusion (hs'.1.symm.trans h),
       fun h => P4w.noConfusion (ht'.1.symm.trans h)⟩)

/-- **P4p48 fires on `P4w`**: at the single pair `(mindW, badW)` BOTH
    affects are inhabited — `Existimatio mindW badW` (`Amor mindW badW`
    and `plusJustoSentit mindW badW`) and `Despectus mindW badW`
    (`Odium mindW badW` and `minusJustoSentit mindW badW`) — and both
    are bad. DISCLOSED: the P4p46–P4p55 block widened `Amor` to the three
    pairs `(mindW, thingW)`, `(mindW, mindW)`, `(mindW, badW)` and
    `plusJustoSentit` to `(mindW, mindW)`, `(mindW, badW)` (so that the
    SAME pair carries both affects); the graphs are narrow and not a
    claim about the text. -/
theorem witness_448 :
    malumEstExistimatio P4w.mindW P4w.badW ∧
      malumEstDespectus P4w.mindW P4w.badW :=
  prop_448_existimatioDespectusMali P4w.mindW P4w.badW
    ⟨⟨rfl, Or.inr (Or.inr rfl)⟩, ⟨rfl, Or.inr rfl⟩⟩
    ⟨Or.inl ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
    (fun _ _ hex' => hex'.2)
    (fun _ _ hdes' => hdes'.2)

/-- **P4p49 fires on `P4w`**: `mindW`'s partiality toward himself
    (`Existimatio mindW mindW`, the reflexive instance disclosed at
    `witness_448`) and `mindW` as the man esteemed (`Homo mindW`) yield
    `Superbia mindW` (`Amor mindW mindW ∧ plusJustoSentit mindW mindW`).
    DISCLOSED: the existential of the sentence (`m` esteems `x`) is read
    on the DIAGONAL — only `mindW` is a `Homo`. -/
theorem witness_449 : Superbia P4w.mindW :=
  prop_449_existimatioSuperbiamFacit P4w.mindW P4w.mindW
    ⟨⟨rfl, Or.inr (Or.inl rfl)⟩, ⟨rfl, Or.inl rfl⟩⟩ rfl
    (fun m' x' hex' hx' => by
      rcases hx' with rfl
      exact ⟨⟨rfl, Or.inr (Or.inl rfl)⟩, ⟨rfl, Or.inl rfl⟩⟩)

/-- **P4p50 fires on `P4w`**: `mindW` (a `Homo`, living from reason) is
    affected by the pity `affW2` (`Commiseratio affW2`, 3ad18: sadness
    at the imagined evil of a similar other), and that pity is `perSeMala`
    and `inutilis`. DISCLOSED: `affW2` is the world's ONE sadness
    element, so it is simultaneously the P4p47 fear, the P4p50 pity, the
    P4p53 humility and the P4p54 repentance — the four affect definitions
    share an element here. -/
theorem witness_450 : perSeMala P4w.affW2 ∧ inutilis P4w.affW2 :=
  prop_450_commiseratioPerSeMalaInutilis P4w.mindW P4w.affW2 rfl rfl
    ⟨rfl, P4w.mindW, P4w.thingW, P4w.badW, ⟨rfl, Or.inr rfl⟩,
      ⟨rfl, Or.inl rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, Or.inr rfl⟩, rfl,
      ⟨rfl, rfl⟩⟩
    ⟨rfl, Or.inr rfl⟩
    (fun _ _ _ _ hc' _ => hc'.1)
    (fun _ _ _ _ hc' _ => hc'.1)

/-- **P4p51 fires on `P4w`**: `mindW` approves of `thingW` (`Favor mindW
    thingW`: `Amor mindW thingW` and `benefecit thingW bodyW`); the
    approval is not repugnant to reason (`favorRationiRepugnat` holds only
    at `(mind2W, thingW)`), agrees with reason and arises from it.
    DISCLOSED: `benefecit` was widened from `False` to `(thingW, bodyW)`
    for this def; the `benefactor` is `thingW`, not a `Homo`. -/
theorem witness_451 :
    ¬ favorRationiRepugnat P4w.mindW P4w.thingW ∧
      favorCumRationeConvenit P4w.mindW P4w.thingW ∧
      favorExRationeOritur P4w.mindW P4w.thingW :=
  prop_451_favorRationiNonRepugnat P4w.mindW P4w.thingW
    ⟨⟨rfl, Or.inl rfl⟩, P4w.bodyW, rfl, rfl⟩
    (fun m' x' hfav' => by
      obtain ⟨ham, y, _, _⟩ := hfav'
      intro h
      exact mind2W_ne_mindW (h.1.symm.trans ham.1))
    (fun m' x' hfav' => by
      obtain ⟨ham, y, hben, _⟩ := hfav'
      exact ⟨ham.1, hben⟩)
    (fun m' x' hfav' => by
      obtain ⟨ham, y, hben, _⟩ := hfav'
      exact ⟨ham.1, hben⟩)

/-- **P4p52 fires on `P4w`**: `affW1` is a self-approval
    (`AcquiescentiaInSeIpso affW1`, 3ad25: joy with a man contemplating
    himself and his power of acting), and it is `exRationeOritur` and
    `summaAcquiescentia`. DISCLOSED: `affW1` doubles as `Laetitia`, the
    Spes/hope of `witness_447` and the truth-cognition of P4p14; the
    world's `contemplaturSeSuamquePotentiam` graph is `mindW` alone. -/
theorem witness_452 : exRationeOritur P4w.affW1 ∧ summaAcquiescentia P4w.affW1 :=
  prop_452_acquiescentiaExRationeSumma P4w.affW1
    ⟨rfl, P4w.mindW, rfl, ⟨rfl, Or.inl rfl⟩, rfl⟩
    (fun _ ha' => ha'.1)
    (fun _ ha' _ => ha'.1)

/-- **P4p53 fires on `P4w`**: `affW2` is humility (`Humilitas affW2`,
    3ad26: sadness with a man contemplating his own impotence) and is
    neither a virtue (`virtusEst` holds only at `cupW`) nor from reason
    (`exRationeOritur` holds only at `affW1`). -/
theorem witness_453 : ¬ virtusEst P4w.affW2 ∧ ¬ exRationeOritur P4w.affW2 :=
  prop_453_humilitasNonVirtusNecExRatione P4w.affW2
    ⟨rfl, P4w.mindW, rfl, ⟨rfl, Or.inr rfl⟩, rfl⟩
    (fun _ ha' h => P4w.noConfusion (ha'.1.symm.trans h))
    (fun _ ha' h => P4w.noConfusion (ha'.1.symm.trans h))

/-- **P4p54 fires on `P4w`**: `affW2` is repentance (`Poenitentia affW2`,
    3ad27: sadness with the belief of having done something by a free
    decree of the mind, at `(mindW, thingW)`), it is neither a virtue nor
    from reason, and the repenting man `mindW` is `impotens` (P4p20's
    field, true at `mindW`). DISCLOSED: the *bis miser* of the sentence
    is not a field (it is paired by the text's *seu* with `impotens`). -/
theorem witness_454 :
    (¬ virtusEst P4w.affW2 ∧ ¬ exRationeOritur P4w.affW2) ∧
      impotens P4w.mindW :=
  prop_454_poenitentiaNonVirtusImpotens P4w.affW2 P4w.mindW
    ⟨rfl, P4w.mindW, P4w.thingW, ⟨rfl, Or.inr rfl⟩, ⟨rfl, rfl⟩⟩
    rfl ⟨rfl, Or.inr rfl⟩
    (fun _ hp' h => P4w.noConfusion (hp'.1.symm.trans h))
    (fun _ hp' h => P4w.noConfusion (hp'.1.symm.trans h))
    (fun _ _ _ hm' _ => hm')

/-- **P4p55 fires on `P4w`**: `mindW` is proud (`Superbia mindW`, the
    reflexive instance from `witness_449`) and has the greatest ignorance
    of himself (`maximaSuiIgnorantia mindW`). DISCLOSED: only the
    `Superbia` disjunct of the Latin's *vel* is inhabited — `Abjectio` is
    empty on this world (`minusJustoSentit mindW mindW` is false). -/
theorem witness_455 : maximaSuiIgnorantia P4w.mindW :=
  prop_455_maximaSuperbiaMaximaIgnorantia P4w.mindW
    (Or.inl ⟨⟨rfl, Or.inr (Or.inl rfl)⟩, ⟨rfl, Or.inl rfl⟩⟩)
    (fun m' h => by
      rcases h with hs | hab
      · exact hs.2.1
      · exact hab.1.1)

/-! ## P4p56–P4p65 witnesses -/

/-- **P4p56 fires on `P4w`**: `mindW` is proud (`Superbia mindW`) and its
    greatest pride/abjection indicates the greatest impotence of mind;
    `prop_455` is genuinely called for `maximaSuiIgnorantia mindW`. -/
theorem witness_456 : maximamAnimiImpotentiamIndicat P4w.mindW :=
  prop_456_maximaSuperbiaMaximaImpotentia P4w.mindW
    (Or.inl ⟨⟨rfl, Or.inr (Or.inl rfl)⟩, ⟨rfl, Or.inl rfl⟩⟩)
    (fun m' h => by
      rcases h with hs | hab
      · exact hs.2.1
      · exact hab.1.1)
    (fun m' h => h)

/-- **P4p57 fires on `P4w`**: the proud man `mindW` loves the presence of
    parasites/flatterers and hates that of the generous (both new graphs
    hold at `mindW`). -/
theorem witness_457 :
    parasitorumSeuAdulatorumPraesentiamAmat P4w.mindW ∧
      generosorumPraesentiamOdit P4w.mindW :=
  prop_457_superbusParasitosAmatGenerososOdit P4w.mindW
    ⟨⟨rfl, Or.inr (Or.inl rfl)⟩, ⟨rfl, Or.inl rfl⟩⟩
    (fun _ hs' => hs'.2.1)
    (fun _ hs' => hs'.2.1)

/-- **P4p58 fires on `P4w`**: `affW1` is honour (`Gloria affW1`: joy with
    `mindW` imagining his act praised — `imaginaturLaudari mindW thingW`
    widened from `False`), is not repugnant to reason (`gloriaRationiRepugnat`
    holds only at `goodW`) and arises from reason (`exRationeOritur affW1`). -/
theorem witness_458 :
    ¬ gloriaRationiRepugnat P4w.affW1 ∧ exRationeOritur P4w.affW1 :=
  prop_458_gloriaRationiNonRepugnat P4w.affW1
    ⟨rfl, P4w.mindW, P4w.thingW, ⟨rfl, Or.inl rfl⟩, ⟨rfl, rfl⟩⟩
    (fun _ hg' h => P4w.noConfusion (hg'.1.symm.trans h))
    (fun _ hg' => hg'.1)

/-- **P4p59 fires on `P4w`**: at `(mindW, thingW)` the man is determined to
    the action by a passion-affect and can be determined to it by reason. -/
theorem witness_459 : rationeDeterminariPotest P4w.mindW P4w.thingW :=
  prop_459_actusExPassioneRationeDeterminabiles P4w.mindW P4w.thingW
    ⟨rfl, rfl⟩
    (fun _ _ h => h)

/-- **P4p60 fires on `P4w`**: the desire `cupW` arises from the joy `affW1`
    (which is `adUnamVelAliquotNecOmnesPartesRefertur`), and has no regard
    to the utility of the whole man (`rationemUtilitatisTotiusHominisHabet`
    holds only at `goodW`). -/
theorem witness_460 : ¬ rationemUtilitatisTotiusHominisHabet P4w.cupW :=
  prop_460_cupiditasParticularisUtilitatisTotiusImmemor P4w.cupW P4w.affW1
    ⟨P4w.mindW, rfl, Or.inl rfl, rfl⟩
    ⟨Or.inl rfl, Or.inl rfl⟩
    (Or.inl rfl)
    rfl
    (fun c' s' hc' _hor' _hls' _hpart' h => by
      obtain ⟨h, hh, hx, _⟩ := hc'
      rcases hh with rfl
      rcases hx with rfl | rfl
      · exact P4w.noConfusion h
      · exact P4w.noConfusion h)

/-- **P4p61 fires on `P4w`**: `affW1` is a desire arising from reason and
    does not admit of excess (`excessumHabet` holds only at `badW`, `cupW`,
    `thingW`, not at `affW1`). DISCLOSED: `cupiditasExRatione` is kept
    apart from `Cupiditas` (`cupW`/`thingW`) so P4p44's excess graph and
    P4p61's non-excess are not conflated. -/
theorem witness_461 : ¬ excessumHabet P4w.affW1 :=
  prop_461_cupiditasExRationeExcessumNequit P4w.affW1 rfl
    (fun c' hc' => by
      rcases hc' with rfl
      intro h
      rcases h with h | h | h
      · exact P4w.noConfusion h
      · exact P4w.noConfusion h
      · exact P4w.noConfusion h)

/-- **P4p62 fires on `P4w`**: at `(mindW, thingW)` the mind conceives the
    thing from reason's dictate and is affected equally across the
    temporal cases. -/
theorem witness_462 :
    aequeAfficiturDeReFuturaPraeteritaPraesenti P4w.mindW P4w.thingW :=
  prop_462_aequeAfficiturDeReFuturaPraeteritaPraesenti P4w.mindW P4w.thingW
    ⟨rfl, rfl⟩
    (fun _ _ h => h)

/-- **P4p63 fires on `P4w`**: `mind2W` is led by fear and does good out of
    fear of evil, and is NOT led by reason (`exDuctuRationisAgit` holds
    only at `mindW`). DISCLOSED: `mind2W` is not a `Homo`. -/
theorem witness_463 : ¬ exDuctuRationisAgit P4w.mind2W :=
  prop_463_metuDuctusRationeNonDucitur P4w.mind2W rfl rfl
    (fun m' hmetu' _hagit' hrat => by
      rw [hmetu'] at hrat
      exact mind2W_ne_mindW hrat)

/-- **P4p64 fires on `P4w`**: `affW2` is a knowledge of evil (the sadness
    element) and is an inadequate knowledge. -/
theorem witness_464 : inadaequataCognitio P4w.affW2 :=
  prop_464_cognitioMaliInadaequata P4w.affW2 rfl (fun _ hc' => hc')

/-- **P4p65 fires on `P4w`**: under the guidance of reason `mindW` pursues
    the greater good `goodW` (of `goodW`, `mindW`) and the lesser evil
    `badW`. DISCLOSED: the two evils are DIAGONAL (`e1 = e2 = badW`, the
    only `MalumIV` element); `minusMalum` holds only at that pair. -/
theorem witness_465 :
    exRationisDuctuSequitur P4w.mindW P4w.goodW ∧
      exRationisDuctuSequitur P4w.mindW P4w.badW :=
  prop_465_deDuobusBonisMajusMinusMalum P4w.mindW P4w.goodW P4w.mindW
    P4w.badW P4w.badW rfl (Or.inl rfl) (Or.inr rfl)
    ⟨rfl, rfl⟩ rfl rfl ⟨rfl, rfl⟩
    (fun m' g1' g2' e1' e2' hm' _ _ hmaj' _ _ hmin' => by
      rcases hm' with rfl
      rcases hmaj' with ⟨rfl, rfl⟩
      rcases hmin' with ⟨rfl, rfl⟩
      exact ⟨⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr rfl⟩⟩)


/-! ## P4p66–P4p73 witnesses (the free-man block closing Part IV) -/

/-- **P4p66 fires on `P4w`**: `mindW` (a `Homo`) pursues the future greater
    good `goodW` before the present lesser good `mindW`, and the present
    lesser evil `badW` before the future greater evil `badW`. DISCLOSED: the
    two evils are DIAGONAL (`u = v = badW`, the only `MalumIV` element);
    `malumPraesensMinusQuamFuturum` holds only at that pair, while the two
    goods are off-diagonal (`goodW`, `mindW`). -/
theorem witness_466 :
    exRationisDuctuSequitur P4w.mindW P4w.goodW ∧
      exRationisDuctuSequitur P4w.mindW P4w.badW :=
  prop_466_futurumBonumMajusPraesensMalumMinus P4w.mindW P4w.goodW P4w.mindW
    P4w.badW P4w.badW rfl (Or.inl rfl) (Or.inr rfl) rfl rfl
    ⟨rfl, rfl⟩ ⟨rfl, rfl⟩
    (fun m' x' y' u' v' hm' _ _ _ _ hbmaj' hhmin' => by
      rcases hm' with rfl
      rcases hbmaj' with ⟨rfl, rfl⟩
      rcases hhmin' with ⟨rfl, rfl⟩
      exact ⟨⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr rfl⟩⟩)

/-- **P4p67 fires on `P4w`**: the free man `mindW` (`Homo` + reason-led)
    thinks of nothing less than death and his wisdom is a meditation not of
    death but of life. -/
theorem witness_467 :
    deNullaReMinusQuamDeMorteCogitat P4w.mindW ∧
      sapientiaNonMortisSedVitaeMeditatioEst P4w.mindW :=
  prop_467_homoLiberDeMorteMinusCogitat P4w.mindW rfl rfl
    (fun m' hm' _ => by rcases hm' with rfl; rfl)
    (fun m' hm' _ => by rcases hm' with rfl; rfl)

/-- **P4p68 fires on `P4w`**: `mindW` (a `Homo`) is born free and remains
    free (reason-led), and therefore forms no concept of good and evil. -/
theorem witness_468 : nullumBoniEtMaliConceptumFormat P4w.mindW :=
  prop_468_siLiberNascereturNullumBoniMaliConceptum P4w.mindW rfl rfl rfl
    (fun m' hm' _ _ => by rcases hm' with rfl; rfl)

/-- **P4p69 fires on `P4w`**: the free man `mindW`'s virtue is equally great
    in declining as in overcoming dangers. -/
theorem witness_469 :
    aequeMagnaVirtusInDeclinandisSuperandisPericulis P4w.mindW :=
  prop_469_hominisLiberiVirtusAequeMagna P4w.mindW rfl rfl
    (fun m' hm' _ => by rcases hm' with rfl; rfl)

/-- **P4p70 fires on `P4w`**: the free man `mindW` who lives among the
    ignorant strives to avoid their favours. -/
theorem witness_470 : beneficiaIgnarorumDeclinareStudet P4w.mindW :=
  prop_470_homoLiberInterIgnarosBeneficiaDeclinat P4w.mindW rfl rfl rfl
    (fun m' hm' _ _ => by rcases hm' with rfl; rfl)

/-- **P4p71 fires on `P4w`**: the free man `mindW` is grateful to `mindW`.
    DISCLOSED: only `mindW` is a `Homo` on this world, so the mutual
    gratitude fires on the DIAGONAL `(mindW, mindW)`. -/
theorem witness_471 : gratissimusErgaInvicem P4w.mindW P4w.mindW :=
  prop_471_soliHominesLiberiGratissimiInvicem P4w.mindW P4w.mindW rfl rfl rfl rfl
    (fun m' n' hm' hn' _ _ => by
      rcases hm' with rfl
      rcases hn' with rfl
      exact ⟨rfl, rfl⟩)

/-- **P4p72 fires on `P4w`**: the free man `mindW` does NOT act deceitfully
    (`doloMaloAgit` holds only at `mind2W`, so the negation is non-vacuous)
    and acts in good faith. -/
theorem witness_472 : ¬ doloMaloAgit P4w.mindW ∧ cumFideAgit P4w.mindW :=
  prop_472_homoLiberNunquamDoloMaloSedCumFideAgit P4w.mindW rfl rfl
    (fun m' hm' _ h => by
      rcases hm' with rfl
      exact P4w.noConfusion h)
    (fun m' hm' _ => by rcases hm' with rfl; rfl)

/-- **P4p73 fires on `P4w`**: `mindW`, guided by reason, is more free in the
    state (living by common decree) than in solitude (obeying himself
    alone). -/
theorem witness_473 :
    magisLiberInCivitateQuamInSolitudine P4w.mindW :=
  prop_473_ratioDuctusInCivitateMagisLiber P4w.mindW rfl rfl
    (fun m' hm' _ => by rcases hm' with rfl; rfl)

end Ethica.Pars4.Models.Witness

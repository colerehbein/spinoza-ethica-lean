/-
  Spinoza, *Ethica Ordine Geometrico Demonstrata*
  Pars V — De potentia intellectus seu de libertate humana
  Propositions P5p1–P5p8 (the opening of Part V: the order and
  connection of ideas and of bodily affections, the destruction of
  love/hatred by removing the thought of the external cause, the passion
  that ceases when we form a clear and distinct idea of it, the
  conceivability of every bodily affection, the affect towards a thing
  imagined simply, the mind's power over affects in understanding all
  things as necessary, affects springing from reason as stronger than
  affects towards absent particulars, and the strength of an affect from
  several simultaneous causes)

  Sources: texts/ethica5_la.txt (Latin Library, public domain);
  texts/en_part5_elwes.txt (Elwes 1883, public domain). Citation
  discipline as in Pars I–IV: exact quotes from those files only.

  Pricing discipline (docs/TRANSPARENCY.md): every step the committed
  register cannot derive travels as a NAMED §5 hypothesis on the
  consuming theorem, carries its GAP id (GAP-65), and is repeated at
  its registry row. The only Section III-style commitments of the
  opening are the two STATED axioms of the part (`Pars5Axioms`,
  `ax51_duaeContrariaeActionesInEodemSubjecto` row 5a1 and
  `ax52_effectusPotentiaDefiniturPotentiaCausae` row 5a2 — stated
  axioms, not auxiliary commitments); the vocabulary is `Pars5World`
  vocabulary (D41, the D33 / Pars IV opening pattern). Part V has NO
  DEFINITIONES.

  Derived-vs-priced at a glance:
    P5p1 — priced (two §5 bridges `h218`/`h32`; cites 2p7, 2p6c/2p7c,
           2p18, 3p2; none mechanised as a call).
    P5p2 — priced (three §5 bridges `hdestruitAmor`/`hdestruitOdium`/
           `hfluct`; cites affect definitions 6 and 7).
    P5p3 — priced (one §5 bridge `hdesinit`; cites the general def. of
           the affects, 2p21+s, 3p3). New transition field
           `desinitEssePassio` — NOT `¬ Passio` (disclosed).
    P5p4 — priced (one §5 bridge `hconcept`; cites 2p38, 2p12, lemma 2
           after 2p13s).
    P5p5 — priced (one §5 bridge `hmax`; cites 3p49, 4p11, 2p35s).
    P5p6 — priced (two §5 bridges `hpotentia`/`hminus`; cites 1p29,
           1p28, the preceding proposition (P5p5, mechanised as
           `prop_505` but NOT called — its conclusion `maximusAffectus`
           does not match the step priced here, disclosed), 3p48).
    P5p7 — DERIVED, consuming the stated Axioma I
           (`Pars5Axioms.ax51_duaeContrariaeActionesInEodemSubjecto`,
           row 5a1) plus three §5 bridges `hcommunes`/`hnonfov`/`hadapt`
           (cites 2p17, 4p6, 4p9, 4p40s2, 2p38, Axioma 1 hujus).
    P5p8 — priced (one §5 bridge `hintensior`; cites 3p7, 4p5; the
           scholium's Axioma 2 hujus is deferred at 5p8n).

  Every theorem is labelled PACKAGING (near-trivial, labelled as such
  per TRANSPARENCY rule 8); P5p7 carries BOTH labels — DERIVED (its proof
  genuinely consumes the stated Axioma I) and PACKAGING (dual label as at
  4p56: the proof is still a bridge instantiation). Every L11 name-vs-conclusion flag is at
  the theorem and its registry row.
-/

import Ethica.Pars5.Definitions

namespace Ethica.Pars5

open Ethica.Pars1 Ethica.Pars2 Ethica.Pars3 Ethica.Pars4
open EthicaWorld Pars2World Pars3World Pars4World Pars5World

universe u

variable {Thing : Type u} [Pars5World Thing]

/-- **Prop. V.1** — as the thoughts and the ideas of things are ordered
    and connected in the mind, so are the affections of the body, or the
    images of things, exactly ordered and connected in the body
    (registry row 5p1).

    LA: *Prout cogitationes rerumque ideæ ordinantur et concatenantur in
    mente, ita corporis affectiones seu rerum imagines ad amussim
    ordinantur et concatenantur in corpore.*
    EN (Elwes): "Even as thoughts and the ideas of things are arranged
    and associated in the mind, so are the modifications of body or the
    images of things precisely in the same way arranged and associated
    in the body."

    Demonstratio (quoted, close): *Ordo et connexio idearum idem est
    (per propositionem 7 partis II) ac ordo et connexio rerum et vice
    versa ordo et connexio rerum idem est (per corollaria propositionum
    6 et 7 partis II) ac ordo et connexio idearum. Quare sicuti ordo et
    connexio idearum in mente fit secundum ordinem et concatenationem
    affectionum corporis (per propositionem 18 partis II) sic vice
    versa (per propositionem 2 partis III) ordo et connexio affectionum
    corporis fit prout cogitationes rerumque ideæ ordinantur et
    concatenantur in mente. Q.E.D.*

    Mechanisation — **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)**: the conclusion is the correspondence
    `ordoEtConnexioIdearumInMente m ↔ ordoEtConnexioAffectionumCorporis b`
    built from the demonstratio's TWO routes, one §5 bridge each:
    `h218` prices 2p18 (body-affection order → idea order) and `h32`
    prices 3p2 (idea order → body-affection order). The proof applies
    each bridge at `(m, b)`; no derived intermediate beyond the two
    instantiations. The demonstratio's opening 2p7 / 2p6c / 2p7c step
    (order of ideas = order of things, both ways) is priced into `h218`
    / `h32` (disclosed). **VOCABULARY (L4)**: two new unary fields,
    reconciled with `prop_27_parallelism`'s order-and-connection
    encoding (`intelligibleThrough`/`Cause`, not fields), with
    `affectioCorporis` and `imagoRei`: distinct, no register statement
    ties them. **Not carried (disclosed)**: the *prout … ita* is read as
    the biconditional the demonstratio proves both ways, not a causal
    operator; *ad amussim* ("exactly") is the exactness of that
    biconditional, no separate predicate. **No CONSUMED claim (L5)**:
    2p7, 2p18, 3p2 are not called (2p7 is mechanised as `prop_27`-family
    but its conclusion is not the needed order-correspondence; 2p18,
    3p2 and the 2p6c/2p7c corollaries are not mechanised). **NAME VS
    CONCLUSION (flagged, L11)**: the name states the order/connection
    correspondence; the conclusion is its biconditional at `(m, b)`.
    No scholium or corollary at P5p1 (verified). Registry row 5p1. -/
theorem prop_501_ordoEtConnexioAdAmussim
    (m b : Thing) (hm : Mens m) (hb : Corpus b)
    (h218 : ∀ (m' b' : Thing), Mens m' → Corpus b' →
      ordoEtConnexioAffectionumCorporis b' → ordoEtConnexioIdearumInMente m')
    (h32 : ∀ (m' b' : Thing), Mens m' → Corpus b' →
      ordoEtConnexioIdearumInMente m' → ordoEtConnexioAffectionumCorporis b') :
    ordoEtConnexioIdearumInMente m ↔ ordoEtConnexioAffectionumCorporis b :=
  ⟨h32 m b hm hb, h218 m b hm hb⟩

/-- **Prop. V.2** — if we remove a commotion of the mind, or an affect,
    from the thought of an external cause and join it to other thoughts,
    then love or hatred towards that external cause, and also the
    vacillations of mind which arise from these affects, are destroyed
    (registry row 5p2).

    LA: *Si animi commotionem seu affectum a causæ externæ cogitatione
    amoveamus et aliis jungamus cogitationibus, tum amor seu odium erga
    causam externam ut et animi fluctuationes quæ ex his affectibus
    oriuntur, destruentur.*
    EN (Elwes): "If we remove a disturbance of the spirit, or emotion,
    from the thought of an external cause, and unite it to other
    thoughts, then will the love or hatred towards that external cause,
    and also the vacillations of spirit which arise from these emotions,
    be destroyed."

    Demonstratio (quoted, close): *Id enim quod formam amoris vel odii
    constituit, est lætitia vel tristitia concomitante idea causæ
    externæ (per definitiones 6 et 7 affectuum); hac igitur sublata,
    amoris vel odii forma simul tollitur adeoque hi affectus et qui ex
    his oriuntur, destruentur. Q.E.D.*

    Mechanisation — **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)**: three §5 bridges, one per conclusion conjunct,
    on the demonstratio's structure (love/hatred = joy/sadness with the
    idea of the external cause; that idea removed, the affect is
    destroyed): `hdestruitAmor` from `Laetitia l` + the removed thought
    (`¬ causaeExternaeCogitatio m c`) + `affectusAliisCogitationibusJunctus l i`
    yields `¬ Amor m c`; `hdestruitOdium` from `Tristitia t` + the same
    removal/joining yields `¬ Odium m c`; `hfluct` from the removal
    yields `¬ animiFluctuatio m`. Following the `prop_348` precedent the
    affect predicates (`Amor`/`Odium`) are NOT premises — the structural
    premises (joy/sadness, the removed thought, the joining) feed the
    destroy bridges. **VOCABULARY (L4/L8)**: `causaeExternaeCogitatio`,
    `affectusAliisCogitationibusJunctus`, `animiFluctuatio` are new and
    reconciled; *animi fluctuatio* is 3p17s's word whose row `3p17n` is
    DEFERRED and no field existed — this field is new, NOT identified
    with the deferred scholium. **Disclosed (L7)**: the removal the text
    performs is the NEGATION `¬ causaeExternaeCogitatio` (its *hac …
    sublata*), not an action field; *seu* *commotionem seu affectum* is
    one subject (the affect), not a disjunction; the *quæ ex his
    affectibus oriuntur* is priced into `hfluct` (no `oriturEx`
    argument); the antecedent is STRENGTHENED to BOTH `Laetitia l` and
    `Tristitia t` present (the Latin's *amor seu odium* is disjunctive, so
    the one-limb case is not stated — stronger antecedent, weaker claim). **No CONSUMED claim (L5)**: affect definitions 6 and 7 are
    not called; they are priced in `hdestruitAmor`/`hdestruitOdium`.
    **NAME VS CONCLUSION (flagged, L11)**: the name states love/hatred
    towards the external cause destroyed; the conclusion also conjoins
    the vacillation's destruction. No scholium or corollary at P5p2
    (verified). Registry row 5p2. -/
theorem prop_502_amorOdiumErgaCausamExternamDestruitur
    (m c l t i : Thing) (hm : Mens m)
    (hlaetitia : Laetitia l) (htristitia : Tristitia t)
    (hremota : ¬ causaeExternaeCogitatio m c)
    (hjunctusL : affectusAliisCogitationibusJunctus l i)
    (hjunctusT : affectusAliisCogitationibusJunctus t i)
    (hdestruitAmor : ∀ (m' l' i' : Thing), Mens m' → Laetitia l' →
      ¬ causaeExternaeCogitatio m' c → affectusAliisCogitationibusJunctus l' i' →
      ¬ Amor m' c)
    (hdestruitOdium : ∀ (m' t' i' : Thing), Mens m' → Tristitia t' →
      ¬ causaeExternaeCogitatio m' c → affectusAliisCogitationibusJunctus t' i' →
      ¬ Odium m' c)
    (hfluct : ∀ (m' : Thing), Mens m' → ¬ causaeExternaeCogitatio m' c →
      ¬ animiFluctuatio m') :
    ¬ Amor m c ∧ ¬ Odium m c ∧ ¬ animiFluctuatio m :=
  ⟨hdestruitAmor m l i hm hlaetitia hremota hjunctusL,
   hdestruitOdium m t i hm htristitia hremota hjunctusT,
   hfluct m hm hremota⟩

/-- **Prop. V.3** — an affect which is a passion ceases to be a passion
    as soon as we form a clear and distinct idea of it (registry row 5p3).

    LA: *Affectus qui passio est, desinit esse passio simulatque ejus
    claram et distinctam formamus ideam.*
    EN (Elwes): "An emotion, which is a passion, ceases to be a passion,
    as soon as we form a clear and distinct idea thereof."

    Demonstratio (quoted, close): *Affectus qui passio est, idea est
    confusa (per generalem affectuum definitionem). Si itaque ipsius
    affectus claram et distinctam formemus ideam, hæc idea ab ipso
    affectu quatenus ad solam mentem refertur, non nisi ratione
    distinguetur (per propositionem 21 partis II cum ejusdem scholio)
    adeoque (per propositionem 3 partis III) affectus desinet esse
    passio. Q.E.D.*

    Mechanisation — **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)**: one §5 bridge `hdesinit` instantiates the
    demonstratio's chain (the general definition: the passion is a
    confused idea; 2p21+s: the clear and distinct idea differs from the
    affect only by reason; 3p3: the affect ceases to be a passion) at
    the given `Passio m a` and `claramDistinctamIdeamFormat m a`.
    **VOCABULARY (L4/L8)**: two new fields — `claramDistinctamIdeamFormat`
    (reconciled with `IdeaAdequata`, `cognitioSecundiGeneris`,
    `intrinsecasVeraeIdeae`, `AffectusGeneralis`; NOT identified with
    `IdeaAdequata`, disclosed) and `desinitEssePassio` (the text's
    transition claim; NOT the negation of Pars III's `Passio`, and no
    register statement ties them — encoding the conclusion as
    `¬ Passio m a` on the premise `Passio m a` would be unsatisfiable).
    **No CONSUMED claim (L5)**: the general affect definition, 2p21+s
    and 3p3 are not called; they are priced in `hdesinit`. **Not
    carried (disclosed)**: the demonstratio's *quatenus ad solam mentem
    refertur* respect; the affect's remaining-an-affect is not stated
    beyond the transition field's name. **NAME VS CONCLUSION (flagged,
    L11)**: the name states the affect ceases to be a passion; the
    conclusion is the transition field `desinitEssePassio m a`. The
    Corollary (5p3c: *Affectus igitur eo magis in nostra potestate est
    et mens ab eo minus patitur quo nobis est notior*) is deferred
    (row 5p3c). Registry row 5p3. -/
theorem prop_503_affectusPassioDesinitEssePassio
    (m a : Thing) (hm : Mens m) (hpass : Passio m a)
    (hformat : claramDistinctamIdeamFormat m a)
    (hdesinit : ∀ (m' a' : Thing), Mens m' → Passio m' a' →
      claramDistinctamIdeamFormat m' a' → desinitEssePassio m' a') :
    desinitEssePassio m a :=
  hdesinit m a hm hpass hformat

/-- **Prop. V.4** — there is no affection of the body of which we cannot
    form some clear and distinct concept (registry row 5p4).

    LA: *Nulla est corporis affectio cujus aliquem clarum et distinctum
    non possumus formare conceptum.*
    EN (Elwes): "There is no modification of the body, whereof we cannot
    form some clear and distinct conception."

    Demonstratio (quoted, close): *Quæ omnibus communia sunt, non
    possunt concipi nisi adæquate (per propositionem 38 partis II)
    adeoque (per propositionem 12 et lemma 2 quod habetur post scholium
    propositionis 13 partis II) nulla est corporis affectio cujus
    aliquem clarum et distinctum non possumus formare conceptum. Q.E.D.*

    Mechanisation — **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)**: one §5 bridge `hconcept` instantiates the
    demonstratio's chain (2p38: what is common to all can only be
    conceived adequately; 2p12 + lemma 2 after 2p13s) at the given
    `affectioCorporis x c` and `Mens m`. **VOCABULARY (L4/L8)**: one
    new field `clarumDistinctumConceptumFormat`, reconciled with (and
    NOT identified with) P5p3's `claramDistinctamIdeamFormat`: the
    Latin's words differ (*conceptum* vs *ideam*) and the fields are
    kept separate. **No CONSUMED claim (L5)**: 2p38, 2p12 and lemma 2
    are not mechanised as calls; they are priced in `hconcept`.
    **Not carried (disclosed)**: the demonstratio's universal *nulla est
    corporis affectio …* is stated instance-wise (the theorem is
    universally quantified over `m x c`); *aliquem* ("some") is the
    existential flavour of the concept-forming, not a separate field.
    **NAME VS CONCLUSION (flagged, L11)**: the name states the universal
    negative ("no body-affection without a concept"); the conclusion is
    the instance `clarumDistinctumConceptumFormat m x` at the given
    affection. The Corollary 5p4c and the long Scholium 5p4n (the
    *affectuum remedia* passage: every affect's clear and distinct
    concept; 1p36, 2p40, 5p2, 4p61, 3p31c, 4p37s1/s2, 4p59, 3p3 and the
    rest) are deferred (rows 5p4c / 5p4n). Registry row 5p4. -/
theorem prop_504_affectioniCorporisConceptumFormat
    (m x c : Thing) (hm : Mens m) (haff : affectioCorporis x c)
    (hconcept : ∀ (m' x' c' : Thing), Mens m' → affectioCorporis x' c' →
      clarumDistinctumConceptumFormat m' x') :
    clarumDistinctumConceptumFormat m x :=
  hconcept m x c hm haff

/-- **Prop. V.5** — an affect towards a thing which we imagine simply,
    and not as necessary, nor as possible, nor as contingent, is, other
    things being equal, the greatest of all affects (registry row 5p5).

    LA: *Affectus erga rem quam simpliciter et non ut necessariam neque
    ut possibilem neque ut contingentem imaginamur, cæteris paribus
    omnium est maximus.*
    EN (Elwes): "An emotion towards a thing, which we conceive simply,
    and not as necessary, or as contingent, or as possible, is, other
    conditions being equal, greater than any other emotion."

    Demonstratio (quoted, close): *Affectus erga rem quam liberam esse
    imaginamur, major est quam erga necessariam (per propositionem 49
    partis III) et consequenter adhuc major quam erga illam quam ut
    possibilem vel contingentem imaginamur (per propositionem 11 partis
    IV). At rem aliquam ut liberam imaginari nihil aliud esse potest
    quam quod rem simpliciter imaginamur dum causas a quibus ipsa ad
    agendum determinata fuit, ignoramus (per illa quæ in scholio
    propositionis 35 partis II ostendimus); ergo affectus erga rem quam
    simpliciter imaginamur, cæteris paribus major est quam erga
    necessariam, possibilem vel contingentem et consequenter maximus.
    Q.E.D.*

    Mechanisation — **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)**: one §5 bridge `hmax` instantiates the
    demonstratio's chain (3p49, 4p11, 2p35s; the imagined-free =
    imagined-simply step) from `Affectus a`, `simpliciterImaginatur m x`
    and `affectusErgaRem m a x` to `maximusAffectus a`. **VOCABULARY
    (L4/L7)**: two new fields — `simpliciterImaginatur` (reconciled with
    `imaginatur` and P4p11's `remUtNecessariamImaginatur`; the three
    negations *non ut necessariam neque ut possibilem neque ut
    contingentem* are FOLDED into the name, disclosed — no possible- or
    contingent-imagining field exists; `Possibile`/`Contingens` are
    ontic Part IV definitions, not attitudes) and `maximusAffectus`
    (reconciled with `intensior` and the Part IV superlatives; no
    order/measure, disclosed). `affectusErgaRem` is the EXISTING P4p10
    field (same three-place shape, no type shift). **No CONSUMED claim
    (L5)**: 3p49, 4p11, 2p35s are not called; they are priced in
    `hmax`. **Not carried (disclosed)**: *cæteris paribus* and the
    universal *omnium* are not quantified (no ordering/measure —
    GAP-47 family). **NAME VS CONCLUSION (flagged, L11)**: the name
    states the affect towards the simply-imagined thing is greatest;
    the conclusion is `maximusAffectus a` at the given affect. No
    scholium or corollary at P5p5 (verified). Registry row 5p5. -/
theorem prop_505_affectusErgaRemSimpliciterImaginatamMaximus
    (m x a : Thing) (ha : Affectus a) (hsimpl : simpliciterImaginatur m x)
    (herga : affectusErgaRem m a x)
    (hmax : ∀ (m' x' a' : Thing), Affectus a' → simpliciterImaginatur m' x' →
      affectusErgaRem m' a' x' → maximusAffectus a') :
    maximusAffectus a :=
  hmax m x a ha hsimpl herga

/-- **Prop. V.6** — in so far as the mind understands all things as
    necessary, it has so much more power over the affects, or is so much
    less passive under them (registry row 5p6).

    LA: *Quatenus mens res omnes ut necessarias intelligit eatenus
    majorem in affectus potentiam habet seu minus ab iisdem patitur.*
    EN (Elwes): "The mind has greater power over the emotions and is
    less subject thereto, in so far as it understands all things as
    necessary."

    Demonstratio (quoted, close): *Mens res omnes necessarias esse
    intelligit (per propositionem 29 partis I) et infinito causarum nexu
    determinari ad existendum et operandum (per propositionem 28 partis
    I) adeoque (per propositionem præcedentem) eatenus efficit ut ab
    affectibus qui ex iis oriuntur, minus patiatur et (per propositionem
    48 partis III) minus erga ipsas afficiatur. Q.E.D.*

    Mechanisation — **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)**: the conclusion conjoins the two fields the
    *seu* pairs (`majoremInAffectusPotentiamHabet m` and
    `minusAbAffectibusPatitur m`), one §5 bridge each (`hpotentia`,
    `hminus`), on `Mens m` and `omnesResUtNecessariasIntelligit m`; the
    demonstratio's chain (1p29, 1p28, the preceding proposition, 3p48)
    is priced in the two bridges. **VOCABULARY (L4/L7)**: three new
    unary fields reconciled; the *seu* is read as ONE claim under two
    descriptions (two conjoined fields), not a disjunction — disclosed;
    `minusAbAffectibusPatitur` is NOT the D2 `Patitur` def and NOT
    `¬ Passio` (no register statement ties them); the comparative
    *majorem* has no measure (GAP-47 family). **No CONSUMED claim (L5,
    disclosed)**: the demonstratio cites *per propositionem præcedentem*
    = P5p5, mechanised as `prop_505`; **it is NOT called** here because
    `prop_505`'s conclusion `maximusAffectus` is not the step the bridge
    prices (the register's shape does not match). **Not carried
    (disclosed)**: the *eatenus … eatenus* scope (the theorem's
    implication), and the demonstration's *infinito causarum nexu* (no
    infinite-chain field — GAP-8a/47 family). **NAME VS CONCLUSION
    (flagged, L11)**: the name states the mind's greater power over
    affects; the conclusion also conjoins that it is less passive. The
    Scholium 5p6n (the *res necessariæ* cognition applied to singular
    things, the dead-child and adult examples) is deferred (row 5p6n).
    Registry row 5p6. -/
theorem prop_506_mensResNecessariasIntelligitPotentiam
    (m : Thing) (hm : Mens m) (hnec : omnesResUtNecessariasIntelligit m)
    (hpotentia : ∀ (m' : Thing), Mens m' → omnesResUtNecessariasIntelligit m' →
      majoremInAffectusPotentiamHabet m')
    (hminus : ∀ (m' : Thing), Mens m' → omnesResUtNecessariasIntelligit m' →
      minusAbAffectibusPatitur m') :
    majoremInAffectusPotentiamHabet m ∧ minusAbAffectibusPatitur m :=
  ⟨hpotentia m hm hnec, hminus m hm hnec⟩

section prop_507
variable [Pars5Axioms Thing]

/-- **Prop. V.7** — affects which spring from or are aroused by reason,
    if we take account of time, are more powerful than those which are
    referred to singular things which we contemplate as absent (registry
    row 5p7).

    LA: *Affectus qui ex ratione oriuntur vel excitantur, si ratio
    temporis habeatur, potentiores sunt iis qui ad res singulares
    referuntur quas ut absentes contemplamur.*
    EN (Elwes): "Emotions which are aroused or spring from reason, if we
    take account of time, are stronger than those, which are
    attributable to particular objects that we regard as absent."

    Demonstratio (quoted, close): *Rem aliquam ut absentem non
    contemplamur ex affectu quo eandem imaginamur sed ex eo quod corpus
    alio afficitur affectu qui ejusdem rei existentiam secludit (per
    propositionem 17 partis II). Quare affectus qui ad rem quam ut
    absentem contemplamur, refertur, ejus naturæ non est ut reliquas
    hominis actiones et potentiam superet (de quibus vide propositionem
    6 partis IV) sed contra ejus naturæ est ut ab iis affectionibus quæ
    existentiam externæ ejus causæ secludunt, coerceri aliquo modo
    possit (per propositionem 9 partis IV). At affectus qui ex ratione
    oritur, refertur necessario ad communes rerum proprietates (vide
    rationis definitionem in II scholio propositionis 40 partis II)
    quas semper ut præsentes contemplamur (nam nihil dari potest quod
    earum præsentem existentiam secludat) et quas semper eodem modo
    imaginamur (per propositionem 38 partis II). Quare talis affectus
    idem semper manet et consequenter (per axioma 1 hujus) affectus qui
    eidem sunt contrarii quique a suis causis externis non foventur,
    eidem magis magisque sese accommodare debebunt donec non amplius
    sint contrarii et eatenus affectus qui ex ratione oritur, est
    potentior. Q.E.D.*

    Mechanisation — **DERIVED, consuming the stated Axioma I (row 5a1)**
    and **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule
    8)** (dual label as at 4p56: the proof indeed consumes the axiom, but
    it is still a bridge instantiation; **L4/L8 reconciliation**: `contrarius a b`
    applies the Pars IV field `contrarius` — whose Pars IV doc says the second
    argument is the person/nature — to two AFFECTS; the role widening is
    disclosed, the affect-contrariety definition D5 `ContrariiAffectus`
    (*diversumTrahunt* ∧ *ejusdemGeneris*) is NOT used and not tied to
    `contrarius`; 5p7's *affectus qui eidem sunt contrarii* supports the use)
    `Pars5Axioms.ax51_duaeContrariaeActionesInEodemSubjecto`: applied to
    the reason-affect `a` and the contrary affect `b` (`actio a`,
    `actio b`, `inEodemSubjecto a b`, `contrarius a b`), the axiom yields
    the cessation `desinuntContrariaeEsse a b`; a second bridge `hadapt`
    then derives `intensior a b` from the cessation together with
    `idemSemperManet a` (the demonstratio's *talis affectus idem semper
    manet*, via `hcommunes` pricing the 2p38/2p40s2 chain) and
    `aCausisExternisNonFovetur b` (the *quique a suis causis externis
    non foventur* clause, via `hnonfov` pricing the 2p17/4p6/4p9 chain).
    The proof genuinely uses the axiom's conclusion (not a
    conclusion-shaped premise); the axiom's *mutatioFieri* disjunct is
    discarded and no change is claimed here (disclosed). **VOCABULARY
    (L4)**: three new fields — `utAbsentemContemplatur` (reconciled
    with `imaginatur`, `remPraeteritamImaginatur`,
    `remUtNecessariamImaginatur`), `idemSemperManet` (vs `inconstans`
    and deferred 3p17n's *animi fluctuatio*; *semper* in the name, not
    a temporal operator), `aCausisExternisNonFovetur` (vs
    `causaExternaAffectus`). **The comparison** *potentiores* is
    carried by the EXISTING Pars IV affect-strength comparative
    `intensior a b` (the 4p9–4p13 homing of *intensior/fortior/
    vehementior*; no new field, disclosed, no type shift — both compare
    affects). `exRationeOritur` (P4p52), `contrarius` (P4p33–35),
    `inEodemSubjecto` (P3p5), `affectusErgaRem` (P4p10) are EXISTING
    fields. **No CONSUMED claim for any proposition (L5)**: the other
    cited steps (2p17, 4p6, 4p9, 4p40s2, 2p38) are priced in the
    bridges. **Not carried (disclosed)**: *si ratio temporis habeatur*
    (no temporal layer — GAP-25 family); *vel excitantur* folded into
    `exRationeOritur` (disclosed); *magis magisque sese accommodare* has
    no degree (GAP-47 family). **NAME VS CONCLUSION (flagged, L11)**:
    the name states that reason-affects are more powerful than
    absent-thing affects; the conclusion is the comparison `intensior a
    b` at the given affects. No scholium or corollary at P5p7
    (verified). Registry row 5p7. -/
theorem prop_507_affectusExRationePotentior
    (m x a b : Thing) (ha : Affectus a) (hb : Affectus b)
    (hora : exRationeOritur a)
    (hcontempl : utAbsentemContemplatur m x)
    (herga : affectusErgaRem m b x)
    (hcon : contrarius a b)
    (hsame : inEodemSubjecto a b)
    (hacta : actio a) (hactb : actio b)
    (hcommunes : ∀ (a' : Thing), Affectus a' → exRationeOritur a' → idemSemperManet a')
    (hnonfov : ∀ (m' x' b' : Thing), Affectus b' → utAbsentemContemplatur m' x' →
      affectusErgaRem m' b' x' → aCausisExternisNonFovetur b')
    (hadapt : ∀ (a' b' : Thing), inEodemSubjecto a' b' → contrarius a' b' →
      idemSemperManet a' → aCausisExternisNonFovetur b' →
      desinuntContrariaeEsse a' b' → intensior a' b') :
    intensior a b := by
  have hmanet : idemSemperManet a := hcommunes a ha hora
  have hnf : aCausisExternisNonFovetur b := hnonfov m x b hb hcontempl herga
  have hdes : desinuntContrariaeEsse a b :=
    (Pars5Axioms.ax51_duaeContrariaeActionesInEodemSubjecto a b hacta hactb
      hsame hcon).2
  exact hadapt a b hsame hcon hmanet hnf hdes

end prop_507

/-- **Prop. V.8** — the more an affect is aroused by several causes
    simultaneously concurring, the greater it is (registry row 5p8).

    LA: *Quo affectus aliquis a pluribus causis simul concurrentibus
    excitatur, eo major est.*
    EN (Elwes): "An emotion is stronger in proportion to the number of
    simultaneous concurrent causes whereby it is aroused."

    Demonstratio (quoted, close): *Plures causæ simul plus possunt quam
    si pauciores essent (per propositionem 7 partis III) adeoque (per
    propositionem 5 partis IV) quo affectus aliquis a pluribus causis
    simul excitatur, eo fortior est. Q.E.D.*

    Mechanisation — **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)**: one §5 bridge `hintensior` instantiates the
    demonstratio's chain (3p7, 4p5; the comparative *fortior*) from the
    two affect-comparison predicates `pluribusCausisSimulConcurrentibusExcitatur a`
    and `paucioribusCausisExcitatur b` to `intensior a b`. **VOCABULARY
    (L4/L8)**: two new unary fields, reconciled with each other and
    with `causaExternaAffectus`/`causaExterna`/`simulAffecta`; neither
    is the other's negation (no register statement ties them); no
    counting (GAP-47 family). The comparison *fortior/major* is the
    EXISTING Pars IV `intensior` (disclosed homing, as at P5p7).
    **No CONSUMED claim (L5)**: 3p7 and 4p5 are not called; they are
    priced in `hintensior`. **Not carried (disclosed)**: the proportional
    *quo … eo* (no degree/measure); the demonstratio's *simul* is
    carried by the name of `pluribusCausisSimulConcurrentibusExcitatur`,
    not by a temporal operator. **NAME VS CONCLUSION (flagged, L11)**:
    the name states that an affect from more simultaneous causes is
    greater; the conclusion is the comparison `intensior a b` against
    the affect from fewer causes. The Scholium 5p8n (*Hæc propositio
    patet etiam ex axiomate 2 hujus partis*) is deferred (row 5p8n).
    Registry row 5p8. -/
theorem prop_508_affectusAPluribusCausisIntensior
    (a b : Thing) (ha : Affectus a) (hb : Affectus b)
    (hpluribus : pluribusCausisSimulConcurrentibusExcitatur a)
    (hpaucioribus : paucioribusCausisExcitatur b)
    (hintensior : ∀ (a' b' : Thing), Affectus a' → Affectus b' →
      pluribusCausisSimulConcurrentibusExcitatur a' → paucioribusCausisExcitatur b' →
      intensior a' b') :
    intensior a b :=
  hintensior a b ha hb hpluribus hpaucioribus

end Ethica.Pars5

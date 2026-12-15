/-
  Spinoza, *Ethica Ordine Geometrico Demonstrata*
  Pars V — De potentia intellectus seu de libertate humana
  Propositions P5p1–P5p18 (the opening of Part V; then the affect
  analysis through P5p9–P5p18: the less harmful affect referred to many
  causes, the power of ordering bodily affections, the frequency and
  mind-occupation of images, images joined to clearly understood things,
  the referral of all affections to the idea of God, the love of God and
  its primacy, God without passions, and no one hating God)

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
    P5p9 — priced (three §5 bridges `hnox`/`hpat`/`haffic`; cites 4p26,
           4p27, 3p7, 2p11, 3p48; six new vocabulary fields).
    P5p10 — DERIVED, consuming `prop_501_ordoEtConnexioAdAmussim` (real
           call, *per propositionem 1 hujus*) plus two §5 bridges
           `hideo`/`hpotestas` (cites 4p30, 4p27, 4p26, 2p40s2, 2p47s);
           DUAL label PACKAGING+CONSUMES. Scholium 5p10n deferred.
    P5p11 — priced (two §5 bridges `hfreq`/`hocc`; cites P5p8 — conclusion
           `intensior` does NOT match *mentem magis occupat*, disclosed —
           four new fields). `causasCumAffectuSimulContemplatur` reused.
    P5p12 — priced (one §5 bridge `hfacilius`; cites P5p11, 2p40s2,
           2p18; two new fields). `imagoRei` existing.
    P5p13 — priced (one §5 bridge `hviget`; cites 2p18; two new fields;
           `frequentiorSeuSaepiusViget` reused from P5p11).
    P5p14 — DERIVED, consuming `prop_504_affectioniCorporisConceptumFormat`
           (real call, *per propositionem 4 hujus*) plus `hrefer` (pricing
           1p15); DUAL label PACKAGING+CONSUMES; one new field.
    P5p15 — priced (two §5 bridges `hamat`/`hmagi`; cites 3p53, P5p14,
           affect def 6; `Amor` existing, one new field).
    P5p16 — priced (one §5 bridge `hocc`; cites P5p14, P5p15, P5p11;
           `Amor` existing, three new fields).
    P5p17 — priced (two §5 bridges `hexp`/`hlaet`; cites 2p32, 2p4,
           general affect def, 1p20c2, affect defs 2/3; two new fields).
           Corollary 5p17c deferred.
    P5p18 — priced (one §5 bridge `hnonodium`; cites 2p46, 2p47, 3p3,
           3p59, affect def 7; `Odium` existing, one new field).
           Corollary 5p18c and Scholium 5p18n deferred.

  Every theorem is labelled PACKAGING (near-trivial, labelled as such
  per TRANSPARENCY rule 8); P5p7 carries BOTH labels — DERIVED (its proof
  genuinely consumes the stated Axioma I) and PACKAGING (dual label as at
  4p56: the proof is still a bridge instantiation); P5p10 and P5p14 carry
  the dual label PACKAGING+CONSUMES because they genuinely call
  `prop_501` and `prop_504` respectively. Every L11 name-vs-conclusion
  flag is at the theorem and its registry row. The P5p9–P5p18 block adds
  24 new `Pars5World` vocabulary fields (all reconciled at the field and
  ont5-* rows) and four deferred rows (`5p10n`, `5p17c`, `5p18c`,
  `5p18n`).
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

/-- **Prop. V.9** — an affect referred to many and diverse causes which
    the mind contemplates together with the affect is less harmful; we
    are less passive through it, and are less affected towards each
    single cause, than through another equally great affect referred to
    one sole or fewer causes (registry row 5p9).

    LA: *Affectus qui ad plures et diversas causas refertur quas mens cum
    ipso affectu simul contemplatur, minus noxius est et minus per ipsum
    patimur et erga unamquamque causam minus afficimur quam alius æque
    magnus affectus qui ad unam solam vel pauciores causas refertur.*
    EN (Elwes): "An emotion, which is attributable to many and diverse
    causes which the mind regards as simultaneous with the emotion
    itself, is less hurtful, and we are less subject thereto and less
    affected towards each of its causes, than if it were a different and
    equally powerful emotion attributable to fewer causes or to a single
    cause."

    Demonstratio (quoted, close): *Affectus eatenus tantum malus seu
    noxius est quatenus mens ab eo impeditur quominus possit cogitare
    (per propositiones 26 et 27 partis IV) … Deinde quia mentis essentia
    hoc est (per propositionem 7 partis III) potentia in sola cogitatione
    consistit (per propositionem 11 partis II) … Denique hic affectus
    (per propositionem 48 partis III) quatenus ad plures causas externas
    refertur, est etiam erga unamquamque minor. Q.E.D.*

    Mechanisation — **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)**: three conclusion comparisons, one §5 bridge
    each (`hnox`, `hpat`, `haffic`), from `Affectus a/b`, the two
    reference predicates and the mind-contemplation clause; the bridges
    price the demonstratio's 4p26/4p27, 3p7/2p11 and 3p48 chain.
    **VOCABULARY (L4)**: six new fields — `adPluresDiversasCausasRefertur`
    (reconciled with `pluribusCausisSimulConcurrentibusExcitatur`,
    `adUnamVelAliquotNecOmnesPartesRefertur`, `causaExternaAffectus`),
    `adUnamSolamVelPaucioresCausasRefertur`, `causasCumAffectuSimulContemplatur`,
    `minusNoxius`, `minusPatiturPerAffectum`, `minusAfficiturErgaUnamquamqueCausam`;
    L7/L8 disclosures: no counting or degree measure, *unamquamque* and
    *æque magnus* carried by the names / dropped (GAP-47 family), the
    mind-contemplation clause is a separate two-place field. Existing
    `Affectus` is used; `Amor`/`imagoRei` not involved here. **No
    CONSUMED claim (L5)**: 4p26, 4p27, 3p7, 2p11, 3p48 are priced in the
    three bridges (none is mechanised as a call). **NAME VS CONCLUSION
    (flagged, L11)**: the name states the affect referred to many causes
    is less harmful; the conclusion conjoins the three comparisons at
    the given affects. No scholium or corollary at P5p9 (verified).
    Registry row 5p9. -/
theorem prop_509_affectusAdPluresDiversasCausasMinusNoxius
    (m a b : Thing) (hm : Mens m) (ha : Affectus a) (hb : Affectus b)
    (hmult : adPluresDiversasCausasRefertur a)
    (hcontempl : causasCumAffectuSimulContemplatur m a)
    (hpauci : adUnamSolamVelPaucioresCausasRefertur b)
    (hnox : ∀ (m' a' b' : Thing), Affectus a' → Affectus b' →
      adPluresDiversasCausasRefertur a' → causasCumAffectuSimulContemplatur m' a' →
      adUnamSolamVelPaucioresCausasRefertur b' → minusNoxius a' b')
    (hpat : ∀ (m' a' b' : Thing), Mens m' → Affectus a' → Affectus b' →
      adPluresDiversasCausasRefertur a' → causasCumAffectuSimulContemplatur m' a' →
      adUnamSolamVelPaucioresCausasRefertur b' → minusPatiturPerAffectum m' a' b')
    (haffic : ∀ (m' a' b' : Thing), Mens m' → Affectus a' → Affectus b' →
      adPluresDiversasCausasRefertur a' → causasCumAffectuSimulContemplatur m' a' →
      adUnamSolamVelPaucioresCausasRefertur b' →
      minusAfficiturErgaUnamquamqueCausam m' a' b') :
    minusNoxius a b ∧ minusPatiturPerAffectum m a b ∧
      minusAfficiturErgaUnamquamqueCausam m a b :=
  ⟨hnox m a b ha hb hmult hcontempl hpauci,
   hpat m a b hm ha hb hmult hcontempl hpauci,
   haffic m a b hm ha hb hmult hcontempl hpauci⟩

/-- **Prop. V.10** — so long as we are not conflicted by affects
    contrary to our nature, we have the power of ordering and
    concatenating the affections of the body according to the order of
    the intellect (registry row 5p10).

    LA: *Quamdiu affectibus qui nostræ naturæ sunt contrarii, non
    conflictamur tamdiu potestatem habemus ordinandi et concatenandi
    corporis affectiones secundum ordinem ad intellectum.*
    EN (Elwes): "So long as we are not assailed by emotions contrary to
    our nature, we have the power of arranging and associating the
    modifications of our body according to the intellectual order."

    Demonstratio (quoted, close): *Affectus qui nostræ naturæ sunt
    contrarii hoc est (per propositionem 30 partis IV) qui mali sunt,
    eatenus mali sunt quatenus impediunt quominus mens intelligat (per
    propositionem 27 partis IV). Quamdiu igitur affectibus qui nostræ
    naturæ contrarii sunt, non conflictamur tamdiu mentis potentia qua
    res intelligere conatur (per propositionem 26 partis IV) non
    impeditur atque adeo tamdiu potestatem habet claras et distinctas
    ideas formandi et alias ex aliis deducendi … et consequenter (per
    propositionem 1 hujus) tamdiu potestatem habemus ordinandi et
    concatenandi affectiones corporis secundum ordinem ad intellectum.
    Q.E.D.*

    Mechanisation — **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)** and **CONSUMES `prop_501_ordoEtConnexioAdAmussim`
    (real call)**: the demonstratio cites *per propositionem 1 hujus*;
    `hideo` prices the non-conflict → order-of-ideas step (4p30, 4p27,
    4p26, 2p40s2, 2p47s), `prop_501` is called on `(m, b)` with its two
    order bridges `h218`/`h32` to yield `ordoEtConnexioAffectionumCorporis b`,
    and `hpotestas` converts that order into the ordered power. **DUAL
    label PACKAGING+CONSUMES** (the 4p56 / P5p7 precedent): the call is
    genuine but the proof is still a bridge instantiation. **VOCABULARY
    (L4/L8)**: two new unary fields `affectibusNaturaeContrariisNonConflictatur`
    (reconciled with P4p33's `affectibusPassionumConflictatur` and
    `contrarius`, role disclosed) and
    `potestatemHabetOrdinandiAffectionesCorporisSecundumIntellectum`
    (reconciled with `ordoEtConnexioAffectionumCorporis`,
    `potestasEfficiendiPerLegesSuaeNaturae`, `majoremInAffectusPotentiamHabet`);
    *quamdiu* has no temporal operator (GAP-25 family). **No other
    CONSUMED claim (L5)**: 4p30, 4p27, 4p26, 2p40s2, 2p47s are priced in
    `hideo`/`hpotestas`. **NAME VS CONCLUSION (flagged, L11)**: the name
    states the power of ordering the body's affections; the conclusion is
    the power field at `m`. The Scholium 5p10n (the *recta vivendi ratio*
    and *dogmata* passage) is deferred (row 5p10n). Registry row 5p10. -/
theorem prop_510_potestasOrdinandiAffectionesCorporis
    (m b : Thing) (hm : Mens m) (hb : Corpus b)
    (hnonconf : affectibusNaturaeContrariisNonConflictatur m)
    (hideo : ∀ (m' : Thing), Mens m' →
      affectibusNaturaeContrariisNonConflictatur m' → ordoEtConnexioIdearumInMente m')
    (h218 : ∀ (m' b' : Thing), Mens m' → Corpus b' →
      ordoEtConnexioAffectionumCorporis b' → ordoEtConnexioIdearumInMente m')
    (h32 : ∀ (m' b' : Thing), Mens m' → Corpus b' →
      ordoEtConnexioIdearumInMente m' → ordoEtConnexioAffectionumCorporis b')
    (hpotestas : ∀ (m' b' : Thing), Mens m' →
      affectibusNaturaeContrariisNonConflictatur m' →
      ordoEtConnexioAffectionumCorporis b' →
      potestatemHabetOrdinandiAffectionesCorporisSecundumIntellectum m') :
    potestatemHabetOrdinandiAffectionesCorporisSecundumIntellectum m := by
  have hideo' : ordoEtConnexioIdearumInMente m := hideo m hm hnonconf
  have hord : ordoEtConnexioAffectionumCorporis b :=
    (prop_501_ordoEtConnexioAdAmussim m b hm hb h218 h32).mp hideo'
  exact hpotestas m b hm hnonconf hord

/-- **Prop. V.11** — the more an image is referred to more things, the
    more frequent it is, or the more often it is vivid, and the more it
    occupies the mind (registry row 5p11).

    LA: *Quo imago aliqua ad plures res refertur, eo frequentior est seu
    sæpius viget et mentem magis occupat.*
    EN (Elwes): "In proportion as a mental image is referred to more
    objects, so is it more frequent, or more often vivid, and occupies
    the mind more."

    Demonstratio (quoted, close): *Quo enim imago seu affectus ad plures
    res refertur, eo plures dantur causæ a quibus excitari et foveri
    potest quas omnes mens (per hypothesin) ex ipso affectu simul
    contemplatur atque adeo affectus eo frequentior est seu sæpius viget
    et (per propositionem 8 hujus) mentem magis occupat. Q.E.D.*

    Mechanisation — **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)**: two §5 bridges (`hfreq`, `hocc`), one per
    conclusion conjunct, from `adPluresResRefertur i`,
    `adPaucioresResRefertur j` and the mind-contemplation clause
    `causasCumAffectuSimulContemplatur m i`. **VOCABULARY (L4/L8)**:
    four new fields — `adPluresResRefertur` (reconciled with `imagoRei`,
    `refertur`, P5p9's cause-reference fields; *plures* in the name, no
    counting), `adPaucioresResRefertur` (the comparison's second relatum,
    disclosed, distinct and not a negation),
    `frequentiorSeuSaepiusViget` (the *seu* synonymy folded into one
    binary predicate; *sæpius* in the name, not a temporal operator) and
    `mentemMagisOccupat` (three-place mind/image comparison). **No
    CONSUMED claim for `prop_508` (L5, disclosed)**: the demonstratio
    cites *per propositionem 8 hujus*, but `prop_508`'s conclusion is
    `intensior a b` (affect strength), NOT the step's predicate *mentem
    magis occupat*; the step is priced in `hocc` and the fields are not
    identifications (L8). The *per hypothesin* premise and the 5p11 step
    are priced in `hocc`; no other cited step is mechanised as a call.
    **Not carried (disclosed)**: the
    proportional *quo … eo* has no degree/frequency measure (GAP-47
    family). **NAME VS CONCLUSION (flagged, L11)**: the name states the
    image's greater frequency; the conclusion conjoins frequency and
    mind-occupation at `(m, i, j)`. No scholium or corollary at P5p11
    (verified). Registry row 5p11. -/
theorem prop_511_imagoAdPluresResFrequentior
    (m i j : Thing) (hm : Mens m)
    (hplures : adPluresResRefertur i)
    (hpauciores : adPaucioresResRefertur j)
    (hcontempl : causasCumAffectuSimulContemplatur m i)
    (hfreq : ∀ (m' i' j' : Thing), adPluresResRefertur i' →
      causasCumAffectuSimulContemplatur m' i' → adPaucioresResRefertur j' →
      frequentiorSeuSaepiusViget i' j')
    (hocc : ∀ (m' i' j' : Thing), Mens m' → adPluresResRefertur i' →
      causasCumAffectuSimulContemplatur m' i' → adPaucioresResRefertur j' →
      mentemMagisOccupat m' i' j') :
    frequentiorSeuSaepiusViget i j ∧ mentemMagisOccupat m i j :=
  ⟨hfreq m i j hplures hcontempl hpauciores,
   hocc m i j hm hplures hcontempl hpauciores⟩

/-- **Prop. V.12** — the images of things are joined more easily to
    images which are referred to things that we clearly and distinctly
    understand than to others (registry row 5p12).

    LA: *Rerum imagines facilius imaginibus quæ ad res referuntur quas
    clare et distincte intelligimus, junguntur quam aliis.*
    EN (Elwes): "The mental images of things are more easily associated
    with the images referred to things which we clearly and distinctly
    understand, than with others."

    Demonstratio (quoted, close): *Res quas clare et distincte
    intelligimus, vel rerum communes proprietates sunt vel quæ ex iis
    deducuntur (vide rationis definitionem in II scholio propositionis
    40 partis II) et consequenter sæpius (per propositionem præcedentem)
    in nobis excitantur adeoque facilius fieri potest ut res alias simul
    cum his quam cum aliis contemplemur et consequenter (per
    propositionem 18 partis II) ut facilius cum his quam cum aliis
    jungantur. Q.E.D.*

    Mechanisation — **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)**: one §5 bridge `hfacilius` from the three
    image-to-thing premises and `clareEtDistincteIntelligit m y` to
    `faciliusImaginiJungitur i j k`; the bridge prices P5p11 (the
    demonstratio's *per propositionem præcedentem*), 2p40s2 and 2p18.
    **VOCABULARY (L4/L8)**: two new fields — `clareEtDistincteIntelligit`
    (two-place mind/thing; reconciled with `intelligit` — distinct, no
    register tie — and with P5p3/P5p4's *ideam/conceptum* fields;
    *clare et distincte* is in the name, and the *se*/*suos affectus* of
    5p15 is described on the field) and `faciliusImaginiJungitur`
    (three-place image/image/image comparison; reconciled with
    `junctaImaginiTemporis`, `affectusAliisCogitationibusJunctus`,
    `imagoRei`, `imaginatur`; no degree measure). `imagoRei` is the
    EXISTING Pars III image-to-thing arrow (no type shift: it is exactly
    the *ad res referuntur* relation). **No CONSUMED claim (L5,
    disclosed)**: `prop_511` is cited by the demonstratio (*per
    propositionem præcedentem*) but its conclusion
    (`frequentiorSeuSaepiusViget`/`mentemMagisOccupat`) is not the step
    priced here; priced in `hfacilius`. **NAME VS CONCLUSION (flagged,
    L11)**: the name states images join more easily to clearly-understood
    images; the conclusion is `faciliusImaginiJungitur i j k` at the
    given images. No scholium or corollary at P5p12 (verified). Registry
    row 5p12. -/
theorem prop_512_imaginesClareCognitisFaciliusJunguntur
    (m i j k x y z : Thing) (hm : Mens m)
    (hi : imagoRei i x) (hj : imagoRei j y) (hk : imagoRei k z)
    (hintel : clareEtDistincteIntelligit m y)
    (hfacilius : ∀ (m' i' j' k' x' y' z' : Thing), Mens m' →
      imagoRei i' x' → imagoRei j' y' → imagoRei k' z' →
      clareEtDistincteIntelligit m' y' → faciliusImaginiJungitur i' j' k') :
    faciliusImaginiJungitur i j k :=
  hfacilius m i j k x y z hm hi hj hk hintel

/-- **Prop. V.13** — the more an image is joined to more other images,
    the more often it is vivid (registry row 5p13).

    LA: *Quo imago aliqua pluribus aliis juncta est, eo sæpius viget.*
    EN (Elwes): "A mental image is more often vivid, in proportion as it
    is associated with a greater number of other images."

    Demonstratio (quoted, close): *Nam quo imago aliqua pluribus aliis
    juncta est, eo (per propositionem 18 partis II) plures causæ dantur a
    quibus excitari potest. Q.E.D.*

    Mechanisation — **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)**: one §5 bridge `hviget` from the two
    joinedness predicates to `frequentiorSeuSaepiusViget i j`; the
    bridge prices 2p18. **VOCABULARY (L4)**: two new unary fields
    `pluribusAliisImaginibusJuncta` (reconciled with
    `junctaImaginiTemporis`, `faciliusImaginiJungitur`, `imagoRei`;
    plurality in the name, no counting) and
    `paucioribusAliisImaginibusJuncta` (the comparison's second relatum,
    disclosed, distinct and not a negation); the conclusion reuses
    `frequentiorSeuSaepiusViget` from P5p11 (disclosed, no field shift:
    the same *sæpius viget* predicate). **No CONSUMED claim (L5)**: 2p18
    is not called; it is priced in `hviget`. **NAME VS CONCLUSION
    (flagged, L11)**: the name states the joined-to-more image is more
    often vivid; the conclusion is `frequentiorSeuSaepiusViget i j` at
    the given images. No scholium or corollary at P5p13 (verified).
    Registry row 5p13. -/
theorem prop_513_imagoPluribusJunctaSaepiusViget
    (i j : Thing)
    (hplures : pluribusAliisImaginibusJuncta i)
    (hpauciores : paucioribusAliisImaginibusJuncta j)
    (hviget : ∀ (i' j' : Thing), pluribusAliisImaginibusJuncta i' →
      paucioribusAliisImaginibusJuncta j' → frequentiorSeuSaepiusViget i' j') :
    frequentiorSeuSaepiusViget i j :=
  hviget i j hplures hpauciores

/-- **Prop. V.14** — the mind can bring it about that all affections of
    the body, or images of things, are referred to the idea of God
    (registry row 5p14).

    LA: *Mens efficere potest ut omnes corporis affectiones seu rerum
    imagines ad Dei ideam referantur.*
    EN (Elwes): "The mind can bring it about, that all bodily
    modifications or images of things may be referred to the idea of
    God."

    Demonstratio (quoted, close): *Nulla est corporis affectio cujus
    aliquem clarum et distinctum non possit mens formare conceptum (per
    propositionem 4 hujus) adeoque efficere potest (per propositionem 15
    partis I) ut omnes ad Dei ideam referuntur. Q.E.D.*

    Mechanisation — **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)** and **CONSUMES `prop_504_affectioniCorporisConceptumFormat`
    (real call)**: the demonstratio cites *per propositionem 4 hujus*;
    `prop_504` is called on `(m, x, c)` with its `hconcept` bridge to
    yield `clarumDistinctumConceptumFormat m x`, and `hrefer` turns that
    into `potestOmnesAffectionesAdDeiIdeamReferre m` (pricing 1p15 and
    the *omnes* clause). **DUAL label PACKAGING+CONSUMES** (the 4p56 /
    P5p7 precedent). **VOCABULARY (L4/L8)**: one new unary field
    `potestOmnesAffectionesAdDeiIdeamReferre` (reconciled with `refertur`,
    P4p66's `adUnamVelAliquotNecOmnesPartesRefertur`, `deiCognitio`,
    `deumCognoscit`; *omnes* and *seu rerum imagines* folded into the
    name, no universal argument, idea of God named not a separate
    element). **No other CONSUMED claim (L5)**: 1p15 is priced in `hrefer`.
    **Not carried (disclosed)**: the *aliquem* ("some") of 5p4 is the
    bridge's licence; the universal *omnes* is carried by the conclusion
    field's name and the proof fires at the given affection (instance-wise,
    as at P5p4). **NAME VS CONCLUSION (flagged, L11)**: the name states
    the mind can refer all affections to the idea of God; the conclusion
    is the field at `m` from one given affection via 5p4. No scholium or
    corollary at P5p14 (verified). Registry row 5p14. -/
theorem prop_514_mensOmnesAffectionesAdDeiIdeamRefert
    (m x c : Thing) (hm : Mens m) (haff : affectioCorporis x c)
    (hconcept : ∀ (m' x' c' : Thing), Mens m' → affectioCorporis x' c' →
      clarumDistinctumConceptumFormat m' x')
    (hrefer : ∀ (m' x' c' : Thing), Mens m' → affectioCorporis x' c' →
      clarumDistinctumConceptumFormat m' x' →
      potestOmnesAffectionesAdDeiIdeamReferre m') :
    potestOmnesAffectionesAdDeiIdeamReferre m :=
  hrefer m x c hm haff
    (prop_504_affectioniCorporisConceptumFormat m x c hm haff hconcept)

/-- **Prop. V.15** — he who clearly and distinctly understands himself
    and his affects loves God, and loves him the more the more he
    understands himself and his affects (registry row 5p15).

    LA: *Qui se suosque affectus clare et distincte intelligit, Deum amat
    et eo magis quo se suosque affectus magis intelligit.*
    EN (Elwes): "He who clearly and distinctly understands himself and
    his emotions loves God, and so much the more in proportion as he more
    understands himself and his emotions."

    Demonstratio (quoted, close): *Qui se suosque affectus clare et
    distincte intelligit, lætatur (per propositionem 53 partis III) idque
    concomitante idea Dei (per propositionem præcedentem) atque adeo (per
    6 affectuum definitionem) Deum amat et (per eandem rationem) eo magis
    quo se suosque affectus magis intelligit. Q.E.D.*

    Mechanisation — **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)**: two §5 bridges (`hamat`, `hmagi`) from
    `clareEtDistincteIntelligit m m` and
    `clareEtDistincteIntelligit m a` (with `Affectus a`) to `Amor m g`
    and the proportional field; the bridges price 3p53, P5p14 (the
    demonstratio's *per propositionem præcedentem*, *concomitante idea
    Dei*) and affect definition 6. **VOCABULARY (L4/L7/L8)**: one new
    field `eoMagisDeumAmatQuoMagisSeSuosqueAffectusIntelligit` (binary
    over mind/God; reconciled with `Amor`, `deumCognoscit`, `intensior`,
    `summaAcquiescentia`; the *eo magis quo* proportion folded in, no
    degree measure — GAP-47 family). `Amor` is the EXISTING Pars III
    relation `Amor m g` with `IsGod g` (no type shift) and
    `clareEtDistincteIntelligit` is the P5p12 field (same word). **No
    CONSUMED claim (L5, disclosed)**: `prop_514` is cited by the
    demonstratio but its conclusion `potestOmnesAffectionesAdDeiIdeamReferre`
    is not the step priced here; priced in `hamat`/`hmagi`. **Not carried
    (disclosed)**: *suosque affectus* is applied instance-wise to one
    affect `a` (no set of affects); *eo magis quo* is in the name, not a
    degree operator. **NAME VS CONCLUSION (flagged, L11)**: the name
    states that the self-and-affects-understander loves God; the
    conclusion conjoins `Amor m g` with the proportional love field at
    `(m, g)`. No scholium or corollary at P5p15 (verified). Registry row
    5p15. -/
theorem prop_515_quiSeEtAffectusIntelligitDeumAmat
    (m g a : Thing) (hm : Mens m) (hg : IsGod g) (ha : Affectus a)
    (hse : clareEtDistincteIntelligit m m)
    (haff : clareEtDistincteIntelligit m a)
    (hamat : ∀ (m' g' a' : Thing), Mens m' → IsGod g' → Affectus a' →
      clareEtDistincteIntelligit m' m' → clareEtDistincteIntelligit m' a' →
      Amor m' g')
    (hmagi : ∀ (m' g' a' : Thing), Mens m' → IsGod g' → Affectus a' →
      clareEtDistincteIntelligit m' m' → clareEtDistincteIntelligit m' a' →
      eoMagisDeumAmatQuoMagisSeSuosqueAffectusIntelligit m' g') :
    Amor m g ∧
      eoMagisDeumAmatQuoMagisSeSuosqueAffectusIntelligit m g :=
  ⟨hamat m g a hm hg ha hse haff,
   hmagi m g a hm hg ha hse haff⟩

/-- **Prop. V.16** — this love towards God must hold the chief place in
    the mind (registry row 5p16).

    LA: *Hic erga Deum amor mentem maxime occupare debet.*
    EN (Elwes): "This love towards God must hold the chief place in the
    mind."

    Demonstratio (quoted, close): *Est enim hic amor junctus omnibus
    corporis affectionibus (per propositionem 14 hujus) quibus omnibus
    fovetur (per propositionem 15 hujus) atque adeo (per propositionem 11
    hujus) mentem maxime occupare debet. Q.E.D.*

    Mechanisation — **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)**: one §5 bridge `hocc` from `Amor m g`, the two
    omnibus-clauses and `IsGod g` to
    `amorErgaDeumMentemMaximeOccupat m g`; the bridge prices P5p14,
    P5p15 and P5p11 (the demonstratio's three *per propositionem* cites).
    **VOCABULARY (L4/L7/L8)**: three new binary (mind, God) fields —
    `amorErgaDeumJunctusOmnibusCorporisAffectionibus`,
    `amorErgaDeumAbOmnibusCorporisAffectionibusFovetur` (reconciled with
    `Amor`, `affectusAliisCogitationibusJunctus`, `junctaImaginiTemporis`,
    `aCausisExternisNonFovetur`; *omnibus* in the name, no universal
    argument, no body element) and
    `amorErgaDeumMentemMaximeOccupat` (reconciled with
    `mentemMagisOccupat` — distinct, no tie; superlative *maxime* in the
    name, no degree measure — GAP-47 family; *debet* is the bridge's
    modal force). `Amor` is the EXISTING Pars III relation. **No CONSUMED
    claim (L5, disclosed)**: `prop_514`, `prop_515`, `prop_511` are cited
    but their conclusions (`potestOmnesAffectionesAdDeiIdeamReferre`,
    `Amor m g ∧ eoMagis…`, `frequentior… ∧ mentemMagisOccupat`) are not
    the maximally-occupies step priced here; priced in `hocc`. **NAME VS
    CONCLUSION (flagged, L11)**: the name states this love must hold the
    chief place in the mind; the conclusion is
    `amorErgaDeumMentemMaximeOccupat m g` at `(m, g)`. No scholium or
    corollary at P5p16 (verified). Registry row 5p16. -/
theorem prop_516_amorDeiMentemMaximeOccupat
    (m g : Thing) (hm : Mens m) (hg : IsGod g)
    (hamor : Amor m g)
    (hjunctus : amorErgaDeumJunctusOmnibusCorporisAffectionibus m g)
    (hfovetur : amorErgaDeumAbOmnibusCorporisAffectionibusFovetur m g)
    (hocc : ∀ (m' g' : Thing), Mens m' → IsGod g' → Amor m' g' →
      amorErgaDeumJunctusOmnibusCorporisAffectionibus m' g' →
      amorErgaDeumAbOmnibusCorporisAffectionibusFovetur m' g' →
      amorErgaDeumMentemMaximeOccupat m' g') :
    amorErgaDeumMentemMaximeOccupat m g :=
  hocc m g hm hg hamor hjunctus hfovetur

/-- **Prop. V.17** — God is without passions, and is affected by no
    affect of joy or sadness (registry row 5p17).

    LA: *Deus expers est passionum nec ullo lætitiæ aut tristitiæ affectu
    afficitur.*
    EN (Elwes): "God is without passions, neither is he affected by any
    emotion of pleasure or pain."

    Demonstratio (quoted, close): *Ideæ omnes quatenus ad Deum referuntur,
    veræ sunt (per propositionem 32 partis II) hoc est (per definitionem 4
    partis II) adæquatæ atque adeo (per affectuum generalem definitionem)
    Deus expers est passionum. Deinde Deus neque ad majorem neque ad
    minorem perfectionem transire potest (per II corollarium propositionis
    20 partis I) adeoque (per 2 et 3 affectuum definitiones) nullo
    lætitiæ neque tristitiæ affectu afficitur. Q.E.D.*

    Mechanisation — **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)**: two §5 bridges (`hexp`, `hlaet`), one per
    conclusion conjunct, on `IsGod g`; `hexp` prices 2p32, 2p4 and the
    general affect definition; `hlaet` prices 1p20c2 and affect
    definitions 2/3. **VOCABULARY (L4/L8)**: two new unary fields —
    `expersPassionum` (reconciled with `Passio`, `Patitur`,
    `affectibusPassionumConflictatur`; NOT defined as `∀ a, ¬ Passio g a`,
    disclosed) and `nulloLaetitiaeAutTristitiaeAffectuAfficitur`
    (reconciled with `Laetitia`/`Tristitia`, `afficiturMente`, the
    transition primitives; the *nullo … aut* negative universal folded
    into the name, predicated of God not a mind). **No CONSUMED claim
    (L5)**: 2p32, 2p4, the general affect def, 1p20c2 and affect defs 2/3
    are priced in the bridges. **NAME VS CONCLUSION (flagged, L11)**: the
    name states God is without passions and joy/sadness; the conclusion
    conjoins the two fields at `g`. The Corollary 5p17c (*Deus proprie
    loquendo neminem amat neque odio habet*) is deferred (row 5p17c).
    Registry row 5p17. -/
theorem prop_517_deusExpersPassionum
    (g : Thing) (hg : IsGod g)
    (hexp : ∀ (g' : Thing), IsGod g' → expersPassionum g')
    (hlaet : ∀ (g' : Thing), IsGod g' →
      nulloLaetitiaeAutTristitiaeAffectuAfficitur g') :
    expersPassionum g ∧ nulloLaetitiaeAutTristitiaeAffectuAfficitur g :=
  ⟨hexp g hg, hlaet g hg⟩

/-- **Prop. V.18** — no one can hate God (registry row 5p18).

    LA: *Nemo potest Deum odio habere.*
    EN (Elwes): "No one can hate God."

    Demonstratio (quoted, close): *Idea Dei quæ in nobis est, est adæquata
    et perfecta (per propositiones 46 et 47 partis II) adeoque quatenus
    Deum contemplamur eatenus agimus (per propositionem 3 partis III) et
    consequenter (per propositionem 59 partis III) nulla potest dari
    tristitia concomitante idea Dei hoc est (per 7 affectuum
    definitionem) nemo Deum odio habere potest. Q.E.D.*

    Mechanisation — **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)**: one §5 bridge `hnonodium` from
    `ideaDeiInNobisAdequata m`, `Mens m` and `IsGod g` to `¬ Odium m g`;
    the bridge prices 2p46, 2p47, 3p3, 3p59 and affect definition 7.
    **VOCABULARY (L4/L8)**: one new unary field
    `ideaDeiInNobisAdequata` (reconciled with `deiCognitio`,
    `deumCognoscit`, `IdeaAdequata`, `Vera`; *in nobis* over the person,
    *perfecta* folded in, the idea not a separate element). The
    conclusion uses the EXISTING Pars III `Odium` with `IsGod g` (no type
    shift: *Deum odio habere* is `Odium m g`). **No CONSUMED claim (L5)**:
    2p46, 2p47, 3p3, 3p59 and affect def 7 are priced in `hnonodium`.
    **NAME VS CONCLUSION (flagged, L11)**: the name states no one can
    hate God; the conclusion is `¬ Odium m g` at the given mind and God.
    The Corollary 5p18c (*Amor erga Deum in odium verti nequit*) and the
    Scholium 5p18n (*At objici potest quod dum Deum omnium rerum causam
    intelligimus …*) are deferred (rows 5p18c, 5p18n). Registry row 5p18.
    -/
theorem prop_518_nemoDeumOdioHabere
    (m g : Thing) (hm : Mens m) (hg : IsGod g)
    (hideo : ideaDeiInNobisAdequata m)
    (hnonodium : ∀ (m' g' : Thing), Mens m' → IsGod g' →
      ideaDeiInNobisAdequata m' → ¬ Odium m' g') :
    ¬ Odium m g :=
  hnonodium m g hm hg hideo

end Ethica.Pars5

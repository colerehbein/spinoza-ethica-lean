/-
  Spinoza, *Ethica Ordine Geometrico Demonstrata*
  Pars IV — De servitute humana

  The opening of Part IV: the PREFATIO (its gist), DEFINITIONES I–VIII,
  and the AXIOMA. Public-domain sources:

    Latin   : texts/ethica4_la.txt (The Latin Library, public domain)
    English : texts/en_part4_elwes.txt (Elwes 1883, public domain)

  The Curley 1985 translation is consulted for interpretive cross-check
  but never copied — references only by section when diverging from
  Elwes is significant.

  -- Preface gist (what *servitus* and *libertas* mean) ------------------
  *Servitus* is human impotence in moderating and checking the affects:
  *"Humanam impotentiam in moderandis et coercendis affectibus
  servitutem voco; homo enim affectibus obnoxius sui juris non est sed
  fortunæ in cujus potestate ita est ut sæpe coactus sit quanquam
  meliora sibi videat, deteriora tamen sequi."* The free man (libertas,
  the other pole of the part) is the one not thus bound; Part IV's
  opening sets up the vocabulary — good, evil, contingent, possible,
  conflicting affects, end, virtue/power — on which the bondage analysis
  runs.

  The Preface's own relativistic reading of *perfectio / imperfectio*
  and *bonum / malum* is what the definitions encode: perfection and
  imperfection are *"revera modi solummodo cogitandi sunt nempe
  notiones quas fingere solemus ex eo quod ejusdem speciei aut generis
  individua ad invicem comparamus"* — not intrinsic deficiencies in
  things. Good and evil likewise *"nihil etiam positivum in rebus in se
  scilicet consideratis indicant nec aliud sunt præter cogitandi modos
  seu notiones quas formamus ex eo quod res ad invicem comparamus"*
  (*"una eademque res potest eodem tempore bona et mala et etiam
  indifferens esse"* — music is good to the melancholic, bad to the
  mourner, neither to the deaf). Yet the terms are retained relative to
  the *exemplar humanæ naturæ*: *"Per bonum itaque in sequentibus
  intelligam id quod certo scimus medium esse ut ad exemplar humanæ
  naturæ quod nobis proponimus, magis magisque accedamus. Per malum
  autem id quod certo scimus impedire quominus idem exemplar
  referamus."* The Preface also insists that a passage from lesser to
  greater perfection is not a change of essence or form but a change in
  the thing's power of acting (*"non quod ex una essentia seu forma in
  aliam mutatur … sed quod ejus agendi potentiam … augeri vel minui
  concipimus"*), and that perfection in general is reality (*"per
  perfectionem in genere realitatem uti dixi intelligam"*), with no
  regard to duration.

  -- Design note (mirrors D18 / the Pars III opening) -------------------
  The Pars IV opening follows the Pars III pattern field-for-field:
  - `Pars4World (Thing) extends Pars3World Thing` carries only
    **vocabulary** fields, each unconstrained, with its exact Latin
    anchor in the doc comment and an `ont4-` registry row;
  - the numbered DEFINITIONES I–VIII are `def`s over that vocabulary
    where the text's own structure suffices (I `Bonum`, II `MalumIV`,
    III `Contingens`, IV `Possibile`, V `ContrariiAffectus`, VII
    `Finis`, VIII `Virtus`), and Definition VI — which is itself a
    cross-reference to 3p18's scholia — is carried by the field
    `affectusErgaRemTemporalem`;
  - every textual tie the development cannot derive travels as a
    **named §5 hypothesis on the consuming theorem**, never as a field
    constraint;
  - the one stated axiom of the part is a `Pars4Axioms` class field
    (the `Pars1Axioms` / `Pars2Axioms` pattern), `ax`-prefixed so the
    coverage gate sees it, with its own registry row `4a1`;
  - definitions carry the registry ids `4d1`–`4d8` (the `3d` opening
    family convention: `3d1`–`3d3` were Pars III's opening definitions,
    `3ad*` the affect definitions that stand after P3p59; Pars IV's
    definitions I–VIII stand at the part's opening, so `4d1`–`4d8`,
    no `a`). Definition VI's cross-reference to 3p18s1/s2 is recorded
    at row `4d6`, pointing at deferred rows `3p18n1` / `3p18n2`.

  The disclosures and L4 reconciliations for every new field are at the
  field doc comments; the gap is GAP-57 and the decision D33.
-/

import Ethica.Pars3.Definitions

namespace Ethica.Pars4

open Ethica.Pars1 Ethica.Pars2 Ethica.Pars3

universe u

/-! ## The Pars IV vocabulary world -/

/-- Vocabulary world for Pars IV: the primitives the opening definitions
    I–VIII and the first propositions P4p1–P4p6 run on. **Every field is
    vocabulary, not an axiom** — no substantive constraint is committed
    on any of them; the only substantive commitment of the part's
    opening is the stated AXIOMA, carried by the separate `Pars4Axioms`
    class (the `Pars1Axioms` / `Pars2Axioms` pattern). Extends
    `Pars3World` (D33, mirroring D18's 2p49 pattern).

    Satisfiability: every field is an unconstrained `→ Prop`, so any
    `Pars3World` instance extends to a `Pars4World` instance by setting
    all fields to `False` — nothing here can make the register
    inconsistent, and no model migration is needed for the Pars III
    witnesses (they instantiate `Pars3World`, unchanged). The shipped
    Pars IV witness `Ethica/Pars4/Models/Witness.lean` inhabits the
    definitional vocabulary non-vacuously. -/
class Pars4World (Thing : Type u) extends Pars3World Thing where
  /-- `certoScimusUtile x` : "we certainly know `x` to be useful to us"
      — Definition I's differentia (*"Per bonum id intelligam quod certo
      scimus nobis esse utile"*; Elwes: "By good I mean that which we
      certainly know to be useful to us"). **Reconciled (L4)**: no
      same-stem field existed; distinct from `Vera` (truth of an idea),
      `intrinsecasVeraeIdeae`, `IdeaAdequata`, `Laetitia`/`Tristitia`
      (affect predicates), `conducitAdLaetitiam`/`conducitAdTristitiam`
      (P3p28's conduciveness) and `benefecit`/`malefecit` (deeds); no
      register statement ties it to any of them. The certainty *certo
      scimus* is carried by the field's name; **disclosed**: the *nobis*
      ("to us") is prose-only — the name `certoScimusUtile` does not
      carry it, and no first-person relation and no exemplar
      (`exemplar humanæ naturæ`) relation is wired in (the register has
      neither operator at this layer). Consumed by `Bonum` (row 4d1).
      Vocabulary, no constraint. Registry row ont4-certoScimusUtile. -/
  certoScimusUtile : Thing → Prop

  /-- `certoScimusImpedireQuominusBonumCompotes x` : "we certainly know
      `x` to hinder (quominus) our being masters (compotes) of good" —
      Definition II's differentia (*"Per malum autem id quod certo
      scimus impedire quominus boni alicujus simus compotes"*; Elwes:
      "By evil I mean that which we certainly know to be a hindrance to
      us in the attainment of any good"). The name carries *certo
      scimus*, *impedire*, *quominus*, *bonum* and *compotes*; it drops
      the *alicujus* ("some/any good") quantification, the *nobis*
      ("to us" — Elwes's "to us") and the subjunctive *simus*.
      **Disclosed**: those three are carried only by this prose gloss —
      no quantification over goods and no first-person or exemplar
      relation is wired in. **Reconciled (L4) with Pars III's `Malum`**
      (row ont3-Malum, affect definition XVIII's unary "is an evil"):
      same English stem, DIFFERENT vocabulary — Pars III's `Malum e` is
      the evil an imagined other suffers (P3 affect def. XVIII), while
      this field is Part IV's certainty-relative definition; no register
      statement ties the two, and Part IV's `MalumIV` is a separate def
      (the existing `Malum` field is NOT redefined or identified with
      it — L8). Also distinct from `Vera` and from `certoScimusUtile`:
      the two D1/D2 fields are kept apart (the text's two definitions;
      no relation committed). Consumed by `MalumIV` (row 4d2).
      Vocabulary, no constraint. Registry row
      ont4-certoScimusImpedireQuominusBonumCompotes. -/
  certoScimusImpedireQuominusBonumCompotes : Thing → Prop

  /-- `necessarioPonitExistentiam y x` : "`y` necessarily posits the
      existence of `x`" — Definition III's clause (*"dum ad earum solam
      essentiam attendimus, nihil invenimus quod earum existentiam
      necessario ponat vel quod ipsam necessario secludat"*; Elwes:
      "while regarding their essence only, we find nothing therein,
      which necessarily asserts their existence or excludes it").
      **Reconciled (L4)** with `ponitExistentiam y x` (P3p19, an image
      posits a thing's existence) and `ponitPotentiam x m` (P3p54): same
      *ponere* stem, distinct fields, no register statement ties them;
      the necessity is carried by the name (no modal operator at this
      layer — GAP-33's family). Consumed by `Contingens` (row 4d3).
      Vocabulary, no constraint. Registry row
      ont4-necessarioPonitExistentiam. -/
  necessarioPonitExistentiam : Thing → Thing → Prop

  /-- `necessarioSecluditExistentiam y x` : "`y` necessarily excludes
      the existence of `x`" — Definition III's other clause (*"vel quod
      ipsam necessario secludat"*). **Reconciled (L4)** with
      `secluditExistentiam i c` (P3p10/P3p13, an idea excludes a thing's
      existence) and `ponitExistentiam` (P3p19): same *secludere* stem,
      distinct field, no register statement ties them; necessity is in
      the name. Consumed by `Contingens` (row 4d3). Vocabulary, no
      constraint. Registry row ont4-necessarioSecluditExistentiam. -/
  necessarioSecluditExistentiam : Thing → Thing → Prop

  /-- `causaDeterminataAdProduci c x` : "`c` is a cause determined to
      produce `x`" — Definition IV's clause (*"dum ad causas ex quibus
      produci debent, attendimus, nescimus an ipsæ determinatæ sint ad
      easdem producendum"*; Elwes: "while regarding the causes whereby
      they must be produced, we know not, whether such causes be
      determined for producing them"). **Reconciled (L4)** with
      `determinat x y` (P3p2's bare determination relation),
      `determinatAdHocPotiusQuamAdIllud m i` (the affect-general-def
      determination of thinking), `CausaAdequata` / `CausaInadaequata`
      (Pars III causal vocabulary): same *determinare* / *causa*
      families, distinct field, no register statement ties any of them;
      the *produci* target is built into the name. This field is the
      ONTIC content *"c is determined to produce x"*; Definition IV's
      *nescimus an* is NOT a negation of it — the ignorance is carried
      by `nescimusAnCausaDeterminata`, which is what `Possibile`
      consumes. (The 1p33s distinction the text itself cross-refers:
      *"In scholio I propositionis 33 partis I inter possibile et
      contingens nullam feci differentiam quia ibi non opus erat hæc
      accurate distinguere"*, recorded at row 4d4 and `1p33s1`.)
      **Not consumed** by `Possibile` directly (the epistemic field is);
      vocabulary for the determination the ignorance is about. Registry
      row ont4-causaDeterminataAdProduci. -/
  causaDeterminataAdProduci : Thing → Thing → Prop

  /-- `nescimusAnCausaDeterminata c x` : "we do not know whether cause
      `c` is determined to produce `x`" — Definition IV's epistemic
      clause (*"quatenus dum ad causas ex quibus produci debent,
      attendimus, nescimus an ipsæ determinatæ sint ad easdem
      producendum"*; Elwes: "while regarding the causes whereby they
      must be produced, we know not, whether such causes be determined
      for producing them"). The *nescimus an* is EPISTEMIC: our
      ignorance, while attending to the causes, whether
      `causaDeterminataAdProduci c x` holds — NOT the ontic denial
      `¬ causaDeterminataAdProduci c x`. Definition IV does not say the
      causes are undetermined; it says we do not know whether they are
      determined. The *dum ad causas ex quibus produci debent, attendimus*
      clause is carried by this field's name and reading (no separate
      "attending to the causes" predicate at this layer).
      **Disclosed**: no epistemic operator or cognition relation exists
      at this layer — the ignorance is a vocabulary predicate over the
      cause and the thing, not a modality over propositions.
      **Reconciled (L4)**: no same-stem field; distinct from
      `determinat`, `determinatAdHocPotiusQuamAdIllud`,
      `CausaAdequata`/`CausaInadaequata` and from
      `causaDeterminataAdProduci` (the determination it is ignorance
      about); no register statement ties them. Consumed by `Possibile`
      (row 4d4). Vocabulary, no constraint. Registry row
      ont4-nescimusAnCausaDeterminata. -/
  nescimusAnCausaDeterminata : Thing → Thing → Prop

  /-- `diversumTrahunt a b` : "affects `a` and `b` draw a man in
      different directions" — Definition V's differentia (*"Per
      contrarios affectus in sequentibus intelligam eos qui hominem
      diversum trahunt quamvis ejusdem sint generis"*; Elwes: "By
      conflicting emotions I mean those which draw a man in different
      directions, though they are of the same kind"). **Reconciled
      (L4)**: no same-stem field; distinct from `aversatur` (shrinking
      from a thing), `Amor`/`Odium` (affect relations), `divisio`/
      `contrarius` (no such fields). The generic *hominem* is carried by
      the name and doc (not quantified). Consumed by `ContrariiAffectus`
      (row 4d5). Vocabulary, no constraint. Registry row
      ont4-diversumTrahunt. -/
  diversumTrahunt : Thing → Thing → Prop

  /-- `ejusdemGeneris a b` : "affects `a` and `b` are of the same
      genus" — Definition V's clause (*"quamvis ejusdem sint generis ut
      luxuries et avaritia quæ amoris sunt species"*; Elwes: "though
      they are of the same kind, such as luxury and avarice, which are
      both species of love"). **Reconciled (L4)** with `eiusdemClassis
      y x` (P3p46's same class/nation): same *classis*/*genus* family of
      same-kind grouping, distinct fields (the text's word here is
      *genus*, P3p46's is *classis vel natio*), no register statement
      ties them. Consumed by `ContrariiAffectus` (row 4d5). Vocabulary,
      no constraint. Registry row ont4-ejusdemGeneris. -/
  ejusdemGeneris : Thing → Thing → Prop

  /-- `affectusErgaRemTemporalem m a x` : "`a` is mind `m`'s affect
      toward thing `x` considered as future, present, or past" — this
      field IS Definition VI: *"Quid per affectum erga rem futuram,
      præsentem et præteritam intelligam, explicui in scholiis I et II
      propositionis 18 partis III, quod vide."* The row `4d6` points at
      this field, and the cross-reference to the Pars III scholia is
      recorded verbatim (deferred rows `3p18n1` / `3p18n2`, which the
      text cites here). **Reconciled (L4)** with `affectusExImagine m a i`
      (P3p18), `junctaImaginiTemporis i`, `imagoReiPraeteritae i`,
      `afficiturMente m a`: the temporal-case affect vocabulary of Pars
      III is distinct; no register statement ties this field to it (the
      definition is a cross-reference, not an abbreviation — it does
      not collapse into `affectusExImagine`, whose image slot is not a
      thing slot). **Placeholder (disclosed)**: this field is a pure
      placeholder — no register statement ties it to 3p18's temporal
      vocabulary and NO theorem consumes it (the cited scholia, rows
      `3p18n1` / `3p18n2`, are deferred). **Disclosed, not encoded**:
      Definition VI's second
      paragraph on the limit of distinct spatial/temporal imagination
      (*"ut loci sic etiam temporis distantiam non nisi usque ad certum
      quendam limitem possumus distincte imaginari … omnia æque longe a
      præsenti distare imaginamur et ad unum quasi temporis momentum
      referimus"*) — the register has no spatial or temporal distance
      ordering (GAP-25 / GAP-47 families), so the limit and the
      collapsing beyond it are quoted and not faked. Vocabulary, no
      constraint. Registry row ont4-affectusErgaRemTemporalem. -/
  affectusErgaRemTemporalem : Thing → Thing → Thing → Prop

  /-- `potestasEfficiendiPerLegesSuaeNaturae x` : "`x` has power to
      effect things that can be understood through the laws of its own
      nature alone" — Definition VIII's differentia (*"per virtutem et
      potentiam idem intelligo hoc est (per propositionem 7 partis III)
      virtus quatenus ad hominem refertur, est ipsa hominis essentia seu
      natura quatenus potestatem habet quædam efficiendi quæ per solas
      ipsius naturæ leges possunt intelligi"*; Elwes: "By virtue and
      power I mean the same thing ; that is (III. vii), virtue, in so
      far as it is referred to man, is a man's nature or essence, in so
      far as it has the power of effecting what can only be understood
      by the laws of that nature"). **Reconciled (L4)** with
      `exprimitPotentiam x` (P3p6's unary "expresses God's power"), 
      `augetPotentiam` / `minuitPotentiam` (an affection increases or
      diminishes a BODY's power, D3), `ponitPotentiam` (P3p54, a content
      posits a mind's power), `exprimit x y` (Pars I relation): same
      *potentia* family, distinct field, no register statement ties any
      of them; the *per solas ipsius naturæ leges* clause is built into
      the name (no law-of-nature relation at this layer). Consumed by
      `Virtus` (row 4d8). Vocabulary, no constraint. Registry row
      ont4-potestasEfficiendiPerLegesSuaeNaturae. -/
  potestasEfficiendiPerLegesSuaeNaturae : Thing → Prop

  /- ## The P4p1–P4p6 proposition vocabulary (rows ont4-*; L4
      reconciliations and Latin anchors at each field). -/

  /-- `ideaFalsa x` : "`x` is a false idea" — P4p1's *"quod idea falsa
      positivum habet"*. **Reconciled (L4)**: distinct from `Vera`
      (2p32 truth), `IdeaAdequata` (D4 adequacy), `ideaConfusa` (the
      affect-general-def confusion predicate); no register statement
      ties any of them — the text's 2p35 makes falsity privation of
      knowledge *"in sola privatione cognitionis quam ideæ inadæquatæ
      involvunt"*, but that identification is priced at P4p1's bridge
      (GAP-57) rather than committed as a def. Vocabulary, no constraint.
      Registry row ont4-ideaFalsa.

      **Reconciled (L4) with Pars II's `Falsa`** (row ont2-Falsa, inherited by `Pars4World`): distinct fields in the register — `Falsa x` is 2p33/2p35's false-idea predicate and `ideaFalsa x` is P4p1's *idea falsa*; no register statement ties them. **Flagged (audit)**: same signature (`Thing → Prop`) and same English gloss ("is a false idea"), differing only in anchor/consumer (2p33/2p35 vs 4p1); recorded as a suspected duplicate in `docs/vocabulary-audit.md` (GAP-69), NOT merged/renamed here. -/
  ideaFalsa : Thing → Prop

  /-- `positivumIdeae i p` : "`p` is something positive that idea `i`
      has" — P4p1's *"Nihil quod idea falsa positivum habet"*. **Reconciled
      (L4)**: no same-stem field; distinct from `intrinsecasVeraeIdeae
      i` (the intrinsic denominations of a true idea), `Vera`,
      `IdeaAdequata`, `ideaConfusa`; no register statement ties them.
      Two places because the proposition is about a positive CONTENT
      of an idea, not a property of the idea alone. Vocabulary, no
      constraint. Registry row ont4-positivumIdeae. -/
  positivumIdeae : Thing → Thing → Prop

  /-- `tolliturPraesentiaVeri p t` : "`p` is removed by the presence of
      true idea `t` insofar as it is true" — P4p1's *"tollitur præsentia
      veri quatenus verum"* (the passive *tollitur* with the presence of
      the true as its agent). **Reconciled (L4)** with `destruit e x`
      (P3p4's destruction of a thing by a cause) and `secluditExistentiam`
      (P3p10/P3p13, an idea excludes a thing's existence): same
      removal/exclusion territory, distinct fields, no register statement
      ties them; `tollere` is the text's own verb in P4p1 and P4p4's
      *tollere* (and *secludere* is kept apart because P4p1 contrasts the
      two in its scholium). The *quatenus verum* clause is carried by the
      field's reading; no respect parameter is available. Vocabulary, no
      constraint. Registry row ont4-tolliturPraesentiaVeri. -/
  tolliturPraesentiaVeri : Thing → Thing → Prop

  /-- `parsNaturae x` : "`x` is a part of Nature" — P4p2's *"Naturæ
      sumus pars"* and P4p4's *"homo non sit Naturæ pars"*. **Reconciled
      (L4)** with `parsCorporis p c` (Pars II's part-of-a-body relation)
      and `inEodemIndividuo` (same individual): a part of Nature is not
      a part of a body and no register statement ties them. Vocabulary,
      no constraint. Registry row ont4-parsNaturae. -/
  parsNaturae : Thing → Prop

  /-- `absqueAliisConcipiNonPotest x` : "`x` cannot be conceived by
      itself apart from other things" — P4p2's *"quæ per se absque aliis
      non potest concipi"*. **Reconciled (L4)** with `perSeConceived x`
      (Pars I Def. III: conceived through itself, a substance property):
      distinct field — `perSeConceived` is the strong substance-side
      predicate, whereas this is the part-of-Nature's dependence on
      others; no register statement ties the two (using `¬ perSeConceived`
      would be a silent type-shift, L8). Vocabulary, no constraint.
      Registry row ont4-absqueAliisConcipiNonPotest. -/
  absqueAliisConcipiNonPotest : Thing → Prop

  /-- `potentior x y` : "`x` is more powerful (and stronger) than `y`"
      — the Part IV AXIOMA's *"qua potentior et fortior non detur alia"*
      and P4p3's *"potentia causarum externarum"* comparison. The *et
      fortior* is folded into the one comparative relation (the text's
      own *et* pairs the two adjectives). **Reconciled (L4)** with
      `exprimitPotentiam x` (P3p6), `augetPotentiam` / `minuitPotentiam`
      (D3), `potestasEfficiendiPerLegesSuaeNaturae` (D8): same *potentia*
      family, distinct comparative field, no register statement ties any
      of them. No order axioms are committed on `potentior` (the AXIOMA
      alone constrains it). Vocabulary, no constraint. Registry row
      ont4-potentior. -/
  potentior : Thing → Thing → Prop

  /-- `limitataPotentia f` : "force/power `f` is limited" — P4p3's
      *"limitata est"*. **Reconciled (L4)** with `limitedBy x y` (Pars I
      Def. II: `x` is limited by `y`): this is a one-place predicate on
      the force/power rather than the relation to a limiter, because
      P4p3's axiom supplies the limiter existentially and the
      proposition's own claim is the limitation of the man's force; no
      register statement ties the two. Also distinct from `conatus` (the
      persistence force itself, P3p6–P3p8). Vocabulary, no constraint.
      Registry row ont4-limitataPotentia. -/
  limitataPotentia : Thing → Prop

  /-- `infiniteSuperaturPotentiaExternorum f` : "force/power `f` is
      infinitely surpassed by the power of external causes" — P4p3's
      *"a potentia causarum externarum infinite superatur"*. **Reconciled
      (L4)** with `potentior` (the comparative the AXIOMA states),
      `potentia`-family fields: this field carries the *infinite* ascent
      of the demonstration (*"dato A datur B ipso A potentius et hoc in
      infinitum"*) as one unary predicate, since the register has no
      sequence/limit operator (no counting or infinity machinery at this
      layer — GAP-8a / GAP-47 family); disclosed. Vocabulary, no
      constraint. Registry row ont4-infiniteSuperaturPotentiaExternorum.
      -/
  infiniteSuperaturPotentiaExternorum : Thing → Prop

  /-- `mutationemPatitur h c` : "`h` undergoes change `c`" — P4p4's
      *"ut nullas possit pati mutationes nisi quæ per solam suam naturam
      possint intelligi"*. **Reconciled (L4)** with `Patitur h` (D2 Pars
      III's unary "h is partial cause of something"), `affectioCorporis f
      c` (D3's body-affection), `afficitur c f` (Pars II body affected
      by f): a change undergone is not the same as being a partial cause
      or a bodily affection; no register statement ties them. Vocabulary,
      no constraint. Registry row ont4-mutationemPatitur. -/
  mutationemPatitur : Thing → Thing → Prop

  /-- `intelligiturPerSolamNaturam c h` : "change `c` can be understood
      through `h`'s nature alone" — P4p4's *"quæ per solam suam naturam
      possint intelligi"*. **Reconciled (L4)** with `intelligibleThrough
      e c` (Pars I A4's causal intelligibility, on `CausalWorld`, not on
      this class chain), `concipitur`/`perSeConceived`: these are
      different layers and readings, no register statement ties them.
      Vocabulary, no constraint. Registry row
      ont4-intelligiturPerSolamNaturam. -/
  intelligiturPerSolamNaturam : Thing → Thing → Prop

  /-- `definiturPotentiaNostra p f` : "passion `p`'s power (force and
      increase) is defined by our power/conatus `f`" — P4p5's *"non
      definitur potentia qua nos in existendo perseverare conamur"*.
      **Reconciled (L4)** with `definiturPotentiaCausaeExternae p x`
      (the paired field below), `conatus f m` (the conatus as our
      persistence power, P3p6–P3p7), `potentior`: the text's paired
      definitional relation is kept as two fields because the *sed*
      contrasts two definers; no register statement ties them.
      Vocabulary, no constraint. Registry row
      ont4-definiturPotentiaNostra. -/
  definiturPotentiaNostra : Thing → Thing → Prop

  /-- `definiturPotentiaCausaeExternae p x` : "passion `p`'s power is
      defined by the power of external cause `x` compared with our own"
      — P4p5's *"sed causæ externæ potentia cum nostra comparata"*.
      The *cum nostra comparata* comparison is carried by the field's
      name (no comparison/measure operator at this layer — GAP-46/47
      family, disclosed). **Reconciled (L4)** with `causaExternaAffectus
      x p` (P3 affect defs / P3p22: the external cause of an affect) and
      `causaExterna c x` (P3p4/P3p5: external to a THING): distinct
      fields; no register statement ties them. Also distinct from
      `definiturPotentiaNostra` (the contrasted definer). Vocabulary, no
      constraint. Registry row ont4-definiturPotentiaCausaeExternae. -/
  definiturPotentiaCausaeExternae : Thing → Thing → Prop

  /-- `superatReliquasActiones p m` : "the force of affect/passion `p`
      overcomes the rest of man `m`'s actions or power" — P4p6's *"Vis
      alicujus passionis seu affectus reliquas hominis actiones seu
      potentiam superare potest"*. The *potest* (can) and the *seu*
      pairing of *actiones*/*potentiam* are carried by the field's name
      (no modal operator at this layer; GAP-33 family, disclosed).
      **Reconciled (L4)** with `potentior` (the comparative of things),
      `infiniteSuperaturPotentiaExternorum` (P4p3, the same *superare*
      stem applied to the man's force): distinct fields, no register
      statement ties them. Vocabulary, no constraint. Registry row
      ont4-superatReliquasActiones. -/
  superatReliquasActiones : Thing → Thing → Prop

  /-- `adhaeretPertinaciter p m` : "affect `p` adheres pertinaciously to
      man `m`" — P4p6's *"ita ut affectus pertinaciter homini
      adhæreat"*. **Reconciled (L4)**: no same-stem field; distinct from
      `afficiturMente m a` (mind affected by affect, P3p14),
      `simulAffecta` (affected by two affects at once), `superatReliquas
      Actiones` (the antecedent limb): no register statement ties them.
      Vocabulary, no constraint. Registry row
      ont4-adhaeretPertinaciter. -/
  adhaeretPertinaciter : Thing → Thing → Prop

  /- ## The P4p7–P4p15 proposition vocabulary (rows ont4-*; L4
      reconciliations and Latin anchors at each field). -/

  /-- `coerceturPer a b` : "affect `a` is restrained (coerced) by `b`" —
      P4p7's *"affectus nec coerceri nec tolli potest nisi per affectum
      contrarium et fortiorem"* and P4p14's *"nullum affectum coercere
      potest"*. **Reconciled (L4)**: distinct from `tolliturPer` (the
      paired verb below), from `superatReliquasActiones` (P4p6 — an
      affect's force overcoming the rest of a man's power, not one affect
      restraining another), from `tolliturPraesentiaVeri` (P4p1 — a positive
      content removed by the presence of the true) and from `destruit`
      (P3p4 — a thing destroyed by a cause); no register statement ties
      them. **Disclosed**: the agent `b` is not typed as an affect —
      P4p7's coercer is an affect, P4p14's is the true cognition of good
      and evil (which P4p8 says IS an affect insofar as it is conscious);
      the relation is `Thing → Thing → Prop`. Vocabulary, no constraint.
      Registry row ont4-coerceturPer. -/
  coerceturPer : Thing → Thing → Prop

  /-- `tolliturPer a b` : "affect `a` is removed by `b`" — P4p7's *"nec
      … tolli potest nisi per affectum contrarium et fortiorem"*. Passive
      *tollitur* with `per` + agent, as in P4p1's
      `tolliturPraesentiaVeri`; a separate field because the subject is an
      AFFECT removed by another affect, not a positive content removed by
      the presence of the true, and because the Latin names the two verbs
      separately (L10: the name carries only *tolli per*). **Reconciled
      (L4)** with `tolliturPraesentiaVeri`, `destruit`, `coerceturPer`; no
      register statement ties them. Vocabulary, no constraint. Registry
      row ont4-tolliturPer. -/
  tolliturPer : Thing → Thing → Prop

  /-- `cognitioBoniEtMali c` : "`c` is a knowledge of good and evil" —
      P4p8's *"Cognitio boni et mali nihil aliud est quam lætitiæ vel
      tristitiæ affectus quatenus ejus sumus conscii"*, and P4p14/P4p15's
      *"vera boni et mali cognitio"*. **EPISTEMIC (L9)**: the field is the
      cognition predicate — *cognitio* is retained in the name and is not
      flattened into an ontic claim about good and evil; `Vera` (Pars II,
      the truth of an idea) supplies "true", and `Bonum` / `MalumIV`
      (D1/D2, rows 4d1/4d2) are the good and the evil known.
      **Reconciled (L4)**: distinct from the three kinds of cognition
      (`cognitioPrimiGeneris` / `cognitioSecundiGeneris` /
      `cognitioTertiiGeneris`, P2p40 — a different technical division),
      from `certoScimusUtile` / `certoScimusImpedireQuominusBonumCompotes`
      (D1/D2's primitive differentiae), from `Vera` and from `conscius`
      (P3p9's consciousness field); no register statement ties them.
      **Disclosed**: *boni et mali* is carried by the name — no good or
      evil argument, because the proposition's identity is a single
      predicate on the cognition. Vocabulary, no constraint. Registry row
      ont4-cognitioBoniEtMali. -/
  cognitioBoniEtMali : Thing → Prop

  /-- `intensior a b` : "affect `a` is more intense (stronger) than
      affect `b`" — the comparative of P4p9–P4p13 (*intensior*,
      *intensius*, *fortior*, *vehementior*; P4p9's own *"intensior seu
      fortior"* pairs the two words). **New field, textually forced
      (L4)**: P4p9–P4p13 are comparative/intensive claims, and without an
      ordering field the statements would be bare assertions. **The
      comparison IS carried by the field**; **disclosed**: (i) the
      *cæteris paribus* of P4p10–P4p13 is NOT carried by the name — no
      ceteris-paribus operator exists (prose-only); (ii) the converse
      *remissior* (P4p13) is stated by the opposite orientation
      `intensior b a`; (iii) no order axioms (irreflexivity, transitivity,
      totality) are committed on `intensior`; (iv) the degree of intensity
      is not measured. **Reconciled (L4/L8) with `potentior`**: P4p9's
      *seu fortior* links the affect-intensity comparative to a *fortior*,
      while `potentior` carries the AXIOMA's *potentior et fortior* of
      singular things (row ont4-potentior); the register keeps the two
      fields DISTINCT — no register statement ties them and neither is
      identified with the other (L8). Also distinct from `augetPotentiam` /
      `minuitPotentiam` (a body's power change, D3) and from
      `Laetitia`/`Tristitia`. Vocabulary, no constraint. Registry row
      ont4-intensior. -/
  intensior : Thing → Thing → Prop

  /-- `causamInPraesentiAdesseImaginatur m x` : "mind `m` imagines the
      cause `x` to be present to it" — P4p9's *"affectus cujus causam in
      præsenti nobis adesse imaginamur"*. **EPISTEMIC / IMAGINATIONAL
      (L9)**: the clause is `imaginamur` — an imagining, NOT the ontic
      claim that the cause is present; the *imaginatur* is retained in the
      name. **Disclosed**: the *nobis* ("to us") is prose-only; no
      cognition operator and no time predicate exist at this layer (the
      name carries *in praesenti* and *adesse*). **Reconciled (L4)** with
      `imaginatur` (P3p19: m imagines an image/content) and
      `imaginaturAlterumAffectum` (P3p21): this is the cause-directed,
      presence-marked imagining; distinct fields, no register statement
      ties them. Vocabulary, no constraint. Registry row
      ont4-causamInPraesentiAdesseImaginatur. -/
  causamInPraesentiAdesseImaginatur : Thing → Thing → Prop

  /-- `causamNonAdesseImaginatur m x` : "mind `m` imagines the cause `x`
      not to be present" — P4p9's *"quam si eandem non adesse
      imaginaremur"*. Kept as its own field, NOT as the negation of
      `causamInPraesentiAdesseImaginatur`: the Latin says we imagine it
      *not to be present* (another imagining), and L9's caution cuts both
      ways — "not imagining present" is not what the text says. The name
      carries *non adesse* and *imaginari*; **disclosed**: the
      counterfactual mood (*imaginaremur*, "would imagine") is prose-only
      (no counterfactual operator at this layer). **Reconciled (L4)** with
      the paired field and with `imaginatur`; no register statement ties
      them. Vocabulary, no constraint. Registry row
      ont4-causamNonAdesseImaginatur. -/
  causamNonAdesseImaginatur : Thing → Thing → Prop

  /-- `remCitoAffuturamImaginatur m x` : "mind `m` imagines `x` as soon
      to be present" — P4p10's *"rem futuram quam cito affuturam
      imaginamur"*. **EPISTEMIC / IMAGINATIONAL (L9)**: an imagining, not
      the ontic claim that x will soon exist. **Disclosed**: *cito*
      (soon) is carried by the name; no temporal distance ordering or
      clock exists at this layer (GAP-25 / GAP-47 families), so the
      comparison's gradability is prose-only. **Reconciled (L4)** with
      `imaginatur`, `junctaImaginiTemporis` and its three P4p10 siblings
      below; no register statement ties them. Vocabulary, no constraint.
      Registry row ont4-remCitoAffuturamImaginatur. -/
  remCitoAffuturamImaginatur : Thing → Thing → Prop

  /-- `remLongeFuturamImaginatur m x` : "mind `m` imagines `x` as far off
      in the future" — P4p10's comparison case *"si ejus existendi tempus
      longius a præsenti distare imaginaremur"*. The paired imagining to
      `remCitoAffuturamImaginatur`; *longius a præsenti distare* is carried
      by the name, with the same disclosures (imagining, not existence;
      no distance measure; counterfactual mood prose-only). **Reconciled
      (L4)** with `imaginatur` and the three sibling fields. Vocabulary,
      no constraint. Registry row ont4-remLongeFuturamImaginatur. -/
  remLongeFuturamImaginatur : Thing → Thing → Prop

  /-- `remNonDiuPraeteritamImaginatur m x` : "mind `m` imagines `x` as
      not long past" — P4p10's *"memoria rei quam non diu præteriisse
      imaginamur"*. **Reconciled (L4)** with `imagoReiPraeteritae`
      (P3 affect defs XVI/XVII, a past-specific IMAGE predicate) and with
      `remDiuPraeteritamImaginatur` (its paired case): the mind's imagining
      is not the image's property, so the field is separate; no register
      statement ties them. **Disclosed**: *non diu* (not long) is carried
      by the name; no temporal measure. Vocabulary, no constraint. Registry
      row ont4-remNonDiuPraeteritamImaginatur. -/
  remNonDiuPraeteritamImaginatur : Thing → Thing → Prop

  /-- `remDiuPraeteritamImaginatur m x` : "mind `m` imagines `x` as long
      past" — P4p10's comparison case *"si eandem diu præteriisse
      imaginaremur"*. Same disclosures and reconciliation as
      `remNonDiuPraeteritamImaginatur`; vocabulary, no constraint. Registry
      row ont4-remDiuPraeteritamImaginatur. -/
  remDiuPraeteritamImaginatur : Thing → Thing → Prop

  /-- `remUtNecessariamImaginatur m x` : "mind `m` imagines `x` as
      necessary" — P4p11's *"affectus erga rem quam ut necessariam
      imaginamur"*, invoking 1p33s1's *necessarium*. **EPISTEMIC /
      IMAGINATIONAL (L9)**: an imagining, not the ontic claim that x is
      necessary. **Disclosed**: the *ut necessariam* is carried by the
      name; what necessity is (1p33s1: existence follows from essence or
      from a given efficient cause) is not encoded — the name says only
      that the thing is imagined as necessary. **Reconciled (L4/L8)** with
      `necessarioPonitExistentiam` (D3's essence-positor, row
      ont4-necessarioPonitExistentiam), with `necessarioContemplatur` (P2p44, rational
      contemplation of a thing as necessary — a DIFFERENT cognitive status
      and a different verb: imagining vs contemplating; not identified),
      and with `imaginatur`; no register statement ties them. The
      non-necessary side of P4p11 is the D3/D4 definitions `Contingens` /
      `Possibile`. Vocabulary, no constraint. Registry row
      ont4-remUtNecessariamImaginatur. -/
  remUtNecessariamImaginatur : Thing → Thing → Prop

  /-- `scimusInPraesentiNonExistere x` : "we know `x` not to exist at
      present" — P4p12's *"rem quam scimus in præsenti non existere"* and
      P4p13's *"rem contingentem quam scimus in præsenti non existere"*.
      **EPISTEMIC WRAPPER + ONTIC CONTENT (L9)**: the Latin says we KNOW the
      thing does not exist at present — the knowledge is ours and the
      non-existence is the ontic content known. The field name carries
      BOTH (`scimus` and `in praesenti non existere`), so the epistemic
      status is not dropped and the ontic denial is not asserted outside
      the knowing; the name is a compound because the register has no
      epistemic modality over propositions (the `nescimusAnCausaDeterminata`
      route: ignorance of whether; here knowledge of not). **Disclosed**:
      the first-person "we" is carried by the name, not by a mind argument;
      no time predicate exists. **Reconciled (L4)** with
      `nescimusAnCausaDeterminata`, `certoScimusUtile`, `Vera`,
      `secluditExistentiam` (P3p13, an idea excluding a thing's existence);
      no register statement ties them. Vocabulary, no constraint. Registry
      row ont4-scimusInPraesentiNonExistere. -/
  scimusInPraesentiNonExistere : Thing → Prop

  /-- `remPraeteritamImaginatur m x` : "mind `m` imagines `x` with
      relation to past time" — P4p13's *"quatenus eandem cum relatione ad
      tempus præteritum imaginamur"*. **Reconciled (L4)** with
      `imagoReiPraeteritae` (P3 affect defs XVI/XVII, a past-specific image
      predicate), `junctaImaginiTemporis` (P3p18's past-OR-future junction
      — it cannot say *past* specifically, and P4p13 needs past against
      the contingent-absent, so this separate field is forced),
      `recordatur` (P3p13, recall) and `imaginatur`; no register statement
      ties them. **Disclosed**: *cum relatione ad tempus* is carried by the
      name; no time ordering. Vocabulary, no constraint. Registry row
      ont4-remPraeteritamImaginatur. -/
  remPraeteritamImaginatur : Thing → Thing → Prop

  /-- `affectusErgaRem m a x` : "affect `a` of mind `m` is toward (erga)
      thing `x`" — the subject of P4p10–P4p13 (*"affectus erga rem
      futuram…"*, *"erga rem quam scimus in præsenti non existere…"*).
      **Reconciled (L4)**: distinct from `causaExternaAffectus x a` (P3
      affect defs VI/VII: the affect's external CAUSE — P4p9 uses that
      field because its text says *cujus causam*), from `affectusExImagine
      m a i` (P3p18: the affect ARISES from an image), from `Amor` / `Odium`
      (two specific object-directed affects) and from
      `affectusErgaRemTemporalem` (D6, the placeholder for 3p18's temporal
      affect vocabulary); no register statement ties any of them.
      **Disclosed**: *erga* (directedness) is carried by the name only —
      there is no separate object relation; the arguments are (mind,
      affect, thing). Vocabulary, no constraint. Registry row
      ont4-affectusErgaRem. -/
  affectusErgaRem : Thing → Thing → Thing → Prop

  /-- `restinguiturPer a b` : "desire/affect `a` is extinguished by `b`"
      — P4p15's *"cupiditas … multis aliis cupiditatibus … restingui vel
      coerceri potest"*. Kept apart from `tolliturPer` (P4p7's *tollere*)
      and from `coerceturPer` (the *vel*-paired verb of P4p15): the text
      names distinct verbs of removal, and folding them would make P4p15's
      *restingui vel coerceri* true by abbreviation (L10). The `vel` is the
      Latin's own pair (L7). **Reconciled (L4)** with `coerceturPer`,
      `tolliturPer`, `destruit`; no register statement ties them.
      Vocabulary, no constraint. Registry row ont4-restinguiturPer. -/
  restinguiturPer : Thing → Thing → Prop

  /- ## The P4p16–P4p25 proposition vocabulary (rows ont4-*; L4
      reconciliations and Latin anchors at each field). -/

  /-- `respicitFuturum i` : "cognition `i` regards the future" — P4p16's
      *"Cupiditas quæ ex cognitione boni et mali quatenus hæc cognitio
      futurum respicit, oritur"*. **EPISTEMIC (L9)**: a property of the
      cognition `i`, not of any thing imagined; the future is the
      cognition's respect, not an ontic tense. **Reconciled (L4)** with
      `remCitoAffuturamImaginatur` / `remLongeFuturamImaginatur`
      (P4p10's imagining predicates on a mind and a thing),
      `affectusErgaRemTemporalem` (D6's placeholder for 3p18's temporal
      affect vocabulary) and `cognitioBoniEtMali` (the cognition's
      content): this is the cognition-side future-respect, a different
      layer and a different argument (no mind, no thing); no register
      statement ties them. **Disclosed**: no temporal ordering or future
      operator exists at this layer (GAP-25 / GAP-47 family) — the field
      names the respect and nothing more. Consumed by
      `prop_416_cupiditasFuturaFaciliusCoercetur`. Vocabulary, no
      constraint. Registry row ont4-respicitFuturum. -/
  respicitFuturum : Thing → Prop

  /-- `cupiditasPraesentiumSuavium d` : "`d` is a desire for things that
      are pleasant at present" — P4p16's *"rerum cupiditate quæ in
      præsentia suaves sunt"*. **Reconciled (L4)** with `Cupiditas d`
      (affect def. I, the genus: the desire-state), `cupit m x` (P3
      affect def. XXXIII, the mind's desiring of a thing),
      `cupiditasPraesentium` (P4p17's *rerum quæ præsentes sunt* — kept
      separate: the Latin predicates differ and no register statement
      ties them) and `suumUtileQuaerit` (P4p20): distinct fields. The
      *præsentia* and *suaves* are carried by the name; no time predicate
      and no pleasantness relation exist at this layer (disclosed).
      Consumed by `prop_416_cupiditasFuturaFaciliusCoercetur`.
      Vocabulary, no constraint. Registry row
      ont4-cupiditasPraesentiumSuavium. -/
  cupiditasPraesentiumSuavium : Thing → Prop

  /-- `faciliusCoercetur c d` : "desire `c` is more easily restrained
      (coerced) than desire `d`" — P4p16's *"facilius … coerceri vel
      restingui potest"* and P4p17's *"multo adhuc facilius coerceri
      potest"*. **New field, textually forced (L4)**: the propositions'
      differentia is the comparative ease of coercion, and without a
      comparative field the statement would be a bare assertion. **The
      comparison IS carried by the field**. **Reconciled (L4/L8)** with
      `coerceturPer a b` (P4p7 — the OCCURRENCE of coercion, not the
      comparative), its paired `faciliusRestinguitur`, `intensior` /
      `potentior` (different comparisons — affect intensity and power;
      not tied), `limitataPotentia`: distinct, no register statement ties
      them. **Disclosed**: (i) the comparatum `d` (the present-case
      desire the demonstration's *per propositionem præcedentem* /
      *ex corollario propositionis 12* supplies) is an explicit argument
      here; the Latin's *cupiditate rerum quæ in præsentia suaves sunt*
      / *cupiditate rerum quæ præsentes sunt* is an explicit ABLATIVE
      making the present desire the coercing agent ('by'), and the
      register shifts that ablative of agent into a 'than' comparison
      (`d` as comparatum, following Elwes); (ii) the
      *multo* of P4p17 and any degree are prose-only; (iii) no order
      axioms are committed. Consumed by
      `prop_416_cupiditasFuturaFaciliusCoercetur` and
      `prop_417_cupiditasContingentiaFaciliusCoercetur`. Vocabulary, no
      constraint. Registry row ont4-faciliusCoercetur. -/
  faciliusCoercetur : Thing → Thing → Prop

  /-- `faciliusRestinguitur c d` : "desire `c` is more easily
      extinguished than desire `d`" — P4p16's *"facilius
      … restingui"*. Kept apart from `faciliusCoercetur` because the
      Latin names the two verbs separately (L7's *vel*, L10's name carries
      only *restingui*); **reconciled (L4)** with `restinguiturPer a b`
      (P4p15 — the OCCURRENCE) and its paired `faciliusCoercetur`;
      distinct, no register statement ties them. Same disclosures as
      `faciliusCoercetur` (*multo* / degrees prose-only). Consumed by
      `prop_416_cupiditasFuturaFaciliusCoercetur`. Vocabulary, no
      constraint. Registry row ont4-faciliusRestinguitur. -/
  faciliusRestinguitur : Thing → Thing → Prop

  /-- `versaturCirca i x` : "cognition `i` is concerned with thing `x`" —
      P4p17's *"quatenus hæc circa res contingentes versatur"*.
      **EPISTEMIC (L9)**: the cognition's concern, not a property of `x`.
      **Reconciled (L4)** with `affectusErgaRem m a x` (P4p10–P4p13, an
      AFFECT's directedness, not a cognition's), `respicitFuturum i` (the
      future-respect, unary) and `ideaOf i x` (Pars II's idea-of
      relation, a different owner): distinct fields, no register statement
      ties them. **Disclosed**: *circa* is carried by the name only;
      there is no separate object relation. Consumed by
      `prop_417_cupiditasContingentiaFaciliusCoercetur`. Vocabulary, no
      constraint. Registry row ont4-versaturCirca. -/
  versaturCirca : Thing → Thing → Prop

  /-- `cupiditasPraesentium d` : "`d` is a desire for things that are
      present" — P4p17's *"cupiditate rerum quæ præsentes sunt"*.
      **Reconciled (L4)** with `cupiditasPraesentiumSuavium` (P4p16's
      *in præsentia suaves*, a different predication) and `Cupiditas d`:
      distinct fields, no register statement ties them. Consumed by
      `prop_417_cupiditasContingentiaFaciliusCoercetur`. Vocabulary, no
      constraint. Registry row ont4-cupiditasPraesentium. -/
  cupiditasPraesentium : Thing → Prop

  /-- `judicatBonum m x` : "`m` judges thing `x` to be good" — P4p19's
      *"quod bonum vel malum esse judicat"*. **EPISTEMIC (L9)**: the
      JUDGMENT is the field — *judicat*, not "x is good"; `Bonum` (D1,
      row 4d1) is the good so judged and the field is NOT a `def` over it
      (identifying judgment with D1's certainty-of-usefulness would
      assert an unmechanised claim). **Reconciled (L4)** with `Bonum`
      (D1), `MalumIV` (D2), `cognitioBoniEtMali` (P4p8's cognition
      predicate — a cognition, not a judgment of a thing),
      `remUtNecessariamImaginatur` (imagining, a different attitude) and
      `certoScimusUtile`: distinct fields, no register statement ties
      them. **Disclosed**: no judgment operator or true/false value for
      the judgment exists at this layer. Consumed by
      `prop_419_quodBonumJudicatAppetitQuodMalumAversatur`. Vocabulary, no
      constraint. Registry row ont4-judicatBonum. -/
  judicatBonum : Thing → Thing → Prop

  /-- `judicatMalum m x` : "`m` judges thing `x` to be bad" — P4p19's
      *"vel malum esse judicat"*. **EPISTEMIC (L9)**: the judgment, not
      an ontic badness. Kept apart from `judicatBonum` (the Latin's *vel*
      pairs the two judgments) and from `MalumIV` (D2) — **reconciled
      (L4/L8)** with both, no register statement ties them. Consumed by
      `prop_419_quodBonumJudicatAppetitQuodMalumAversatur`. Vocabulary, no
      constraint. Registry row ont4-judicatMalum. -/
  judicatMalum : Thing → Thing → Prop

  /-- `suumUtileQuaerit m` : "`m` seeks what is useful to himself" —
      P4p20's *"suum utile quærere"*. **Reconciled (L4)** with
      `Cupiditas` (affect def. I: the desire-state, no object/act slot),
      `cupit m x` (P3 affect def. XXXIII: a mind's desiring of a thing),
      `conatus f m` (P3p6's persistence force — the text's own gloss
      *"hoc est suum esse conservare conatur et potest"*; the field is
      kept separate because the gloss adds *potest* and because no
      register statement ties them), `potitur` (possessing) and
      `neglegitSuumUtile` (its contrasted partner below, NOT its
      negation): distinct, no tie. **Disclosed**: *potest* ("and is
      able") is prose-only (no modal operator at this layer, GAP-33
      family); *suum* is carried by the name. Consumed by
      `prop_420_suumUtileQuaerensVirtutePraeditus`. Vocabulary, no
      constraint. Registry row ont4-suumUtileQuaerit. -/
  suumUtileQuaerit : Thing → Prop

  /-- `neglegitSuumUtile m` : "`m` neglects what is useful to himself" —
      P4p20's *"suum utile hoc est suum esse conservare negligit"*. Kept
      as its own field, NOT as the negation of `suumUtileQuaerit`: the
      Latin uses a different verb (*neglegit*) and pairs the two with
      *et contra* (the `causamNonAdesseImaginatur` precedent — a distinct
      state, not the absence of the other). **Reconciled (L4)** with
      `suumUtileQuaerit`, `Cupiditas`, `aversatur`; distinct, no register
      statement ties them. Consumed by
      `prop_420_suumUtileQuaerensVirtutePraeditus`. Vocabulary, no
      constraint. Registry row ont4-neglegitSuumUtile. -/
  neglegitSuumUtile : Thing → Prop

  /-- `impotens m` : "`m` is impotent, wanting in power" — P4p20's
      *"eatenus est impotens"*. **Reconciled (L4/L8)** with
      `limitataPotentia f` (P4p3, a unary predicate on the force, not on
      the man), `infiniteSuperaturPotentiaExternorum f`,
      `potentior x y`, and `Virtus m` (D8, the contrary pole): distinct
      fields; the register does NOT define `impotens m` as `¬ Virtus m`
      (no silent equation, L8) and no register statement ties them. The
      Preface's *impotentia in moderandis affectibus* (`servitus`) is a
      different, affect-specific sense — disclosed, not conflated.
      Consumed by `prop_420_suumUtileQuaerensVirtutePraeditus`.
      Vocabulary, no constraint. Registry row ont4-impotens. -/
  impotens : Thing → Prop

  /-- `cupitBeateVivere m` : "`m` desires to be blessed, to act well, and
      to live well" — P4p21's *"cupere beatum esse, bene agere et bene
      vivere"*. **Reconciled (L4)** with `Cupiditas` (affect def. I, the
      desire-state), `cupit m x` (the mind's desiring of a thing — no
      thing is named here) and `Finis` (D7): distinct fields; no register
      statement ties them. **Disclosed**: the three infinitives
      (*beatum esse, bene agere, bene vivere*) are folded into the one
      unary field (the text states them as one object of *cupere*); the
      degree words *bene*/*beate* are carried by the name; no modal
      operator for *potest* (GAP-33 family). Consumed by
      `prop_421_cupitBeatumEsseCupitExistere`. Vocabulary, no constraint.
      Registry row ont4-cupitBeateVivere. -/
  cupitBeateVivere : Thing → Prop

  /-- `cupitExistere m` : "`m` desires to be, to act, and to live — i.e.
      actually to exist" — P4p21's *"cupere esse, agere et vivere hoc est
      actu existere"*. **Reconciled (L4)** with `cupitBeateVivere` (the
      paired field), `Cupiditas` and `existit`-family / `actu`-vocabulary
      (none exists at this layer — GAP family disclosed): distinct, no
      register statement ties them. **Disclosed**: *esse, agere, vivere*
      are folded into the one field (the proposition's own *hoc est actu
      existere* gives the common content); *actu* (actually) is carried
      by the name, no actuality operator exists. Consumed by
      `prop_421_cupitBeatumEsseCupitExistere`. Vocabulary, no constraint.
      Registry row ont4-cupitExistere. -/
  cupitExistere : Thing → Prop

  /-- `priusConcipiPotest x y` : "`x` can be conceived prior to `y`" —
      P4p22's *"Nulla virtus potest prior hac (nempe conatu sese
      conservandi) concipi"*. **New field, textually forced (L4)**: the
      proposition is an ORDERING claim (no virtue is prior to this
      conatus) and the register had no priority notion; without the field
      the *prior* would be silently dropped (L10). The *potest … concipi*
      is in the name (the `absqueAliisConcipiNonPotest` precedent).
      **Reconciled (L4)** with `perSeConceived` (Pars I Def. III, the
      strong substance-side predicate), `absqueAliisConcipiNonPotest`
      (P4p2 — inability to be conceived apart from others, not an
      ordering), `limitedBy` (Pars I Def. II) and `potentior` (P4p3's
      power comparison): distinct fields, no register statement ties
      them. **Disclosed**: no order axioms (irreflexivity, transitivity,
      asymmetry) are committed on `priusConcipiPotest`. Consumed by
      `prop_422_nullaVirtusPriorConatu`. Vocabulary, no constraint.
      Registry row ont4-priusConcipiPotest. -/
  priusConcipiPotest : Thing → Thing → Prop

  /-- `determinaturExIdeisInadaequatis m` : "`m` is determined to act
      from the fact that he has inadequate ideas" — P4p23's *"quatenus ad
      aliquid agendum determinatur ex eo quod ideas habet inadæquatas"*.
      **Reconciled (L4)** with `determinat x y` (P3p2's bare
      determination, two-place), `determinatAdHocPotiusQuamAdIllud`
      (the affect-general-def determination of thinking),
      `essentiaDeterminataAdAgendum x h` (3ad1's essence-so-determined)
      and `determinaturExEoQuodIntelligit` (the contrasted field):
      distinct, no register statement ties them. **Disclosed**: the
      adequate/inadequate IDEA machinery (2p40s's partition) is not
      re-derived here — the field carries the determination in its name.
      Consumed by `prop_423_exIdeisInadaequatisNonExVirtute`. Vocabulary,
      no constraint. Registry row ont4-determinaturExIdeisInadaequatis.
      -/
  determinaturExIdeisInadaequatis : Thing → Prop

  /-- `determinaturExEoQuodIntelligit m` : "`m` is determined to act from
      the fact that he understands" — P4p23's *"quatenus determinatur ex
      eo quod intelligit"*. **EPISTEMIC (L9)**: the determination is
      stated as arising from understanding, not from an ontic
      mechanism. **Reconciled (L4)** with `determinaturExIdeisInadaequatis`
      (its paired field), `intelligiturPerSolamNaturam c h` (P4p4's
      intelligibility of a change) and `IdeaAdequata`: distinct fields, no
      register statement ties them. **Disclosed**: *intelligit* has no
      verb field at this layer; the field carries it. Consumed by
      `prop_423_exIdeisInadaequatisNonExVirtute`. Vocabulary, no
      constraint. Registry row ont4-determinaturExEoQuodIntelligit. -/
  determinaturExEoQuodIntelligit : Thing → Prop

  /-- `exVirtuteAgit m` : "`m` acts from virtue" — P4p23's *"non potest
      absolute dici ex virtute agere"*. **Reconciled (L4)** with `Agit m`
      (P3 def. D2: `∃ e, CausaAdequata m e`, acting at all), `Virtus m`
      (D8 of this Part, the virtue), `potestasEfficiendiPerLegesSuaeNaturae`
      and `exVirtuteAbsoluteAgit` (P4p24's *ex virtute absolute agere* —
      kept separate: the Latin adds *absolute*, and P4p24 is the
      modal-qualified claim; no register statement ties them): distinct
      fields, no tie. **Disclosed**: the demonstration's *"quod ex ipsius
      virtute adæquate sequitur"* (adequate following from virtue) is
      priced in the bridge, not encoded as a relation. Consumed by
      `prop_423_exIdeisInadaequatisNonExVirtute`. Vocabulary, no
      constraint. Registry row ont4-exVirtuteAgit. -/
  exVirtuteAgit : Thing → Prop

  /-- `exVirtuteAbsoluteAgit m` : "`m` acts absolutely from virtue" —
      P4p24's *"Ex virtute absolute agere"*. **Reconciled (L4)** with
      `exVirtuteAgit` (P4p23, no *absolute*), `Virtus m` (D8) and
      `exDuctuRationisAgit` (the equation's right side): distinct, no
      register statement ties them. **Disclosed**: *absolute* is carried
      by the name; no absolute/simpliciter qualification exists at this
      layer. Consumed by `prop_424_exVirtuteAbsoluteExDuctuRationis`.
      Vocabulary, no constraint. Registry row ont4-exVirtuteAbsoluteAgit.
      -/
  exVirtuteAbsoluteAgit : Thing → Prop

  /-- `exDuctuRationisAgit m` : "`m` acts under the guidance (ductus) of
      reason" — P4p24's *"ex ductu rationis agere, vivere, suum esse
      conservare (hæc tria idem significant)"*. **Reconciled (L4)** with
      `exVirtuteAbsoluteAgit` (the equation's left side), `exVirtuteAgit`
      (P4p23), `ratio`-vocabulary (none exists as a predicate at this
      layer — *ratio* is carried by the name) and `intelligere`-fields
      (`determinaturExEoQuodIntelligit`): distinct, no register statement
      ties them. **Disclosed**: the three verbs *agere, vivere, suum esse
      conservare* are folded into the one field on the text's own
      authority (*hæc tria idem significant*); no *ratio* or *ductus*
      relation exists as a separate term. Consumed by
      `prop_424_exVirtuteAbsoluteExDuctuRationis`. Vocabulary, no
      constraint. Registry row ont4-exDuctuRationisAgit. -/
  exDuctuRationisAgit : Thing → Prop

  /-- `exFundamentoSuumUtileQuaerendi m` : "`m` acts on the foundation of
      seeking what is useful to himself" — P4p24's *"idque ex fundamento
      proprium utile quærendi"*. **Reconciled (L4)** with
      `suumUtileQuaerit` (P4p20 — the seeking itself), `exDuctuRationisAgit`
      (the field it qualifies) and `suumEsseConservare`-vocabulary
      (`conatus f m`): distinct, no register statement ties them.
      **Disclosed**: *fundamentum* is carried by the name; the
      demonstration's *per corollarium propositionis 22* (4p22c) is
      deferred (row 4p22c) and priced in the bridge. Consumed by
      `prop_424_exVirtuteAbsoluteExDuctuRationis`. Vocabulary, no
      constraint. Registry row ont4-exFundamentoSuumUtileQuaerendi. -/
  exFundamentoSuumUtileQuaerendi : Thing → Prop

  /-- `alteriusReiCausaConservareConatur m x` : "`m` strives to preserve
      his being for the sake of another thing `x`" — P4p25's *"Nemo suum
      esse alterius rei causa conservare conatur"*. **Reconciled (L4)**
      with `conatus f m` (P3p6–P3p7: the striving to persist itself — the
      field is the STRIVING-FOR-ANOTHER'S-SAKE, which has an extra
      *causa* argument the conatus relation lacks), `suumUtileQuaerit`
      (P4p20), `aversatur`/`cupit` and `alterius`-vocabulary (none):
      distinct, no register statement ties them. **Disclosed**: the
      *causa* ("for the sake of") slot is the second argument; no
      teleology or *finis* operator exists at this layer (`Finis` is D7's
      def of *finis*, not a for-the-sake-of relation). Consumed by
      `prop_425_nemoSuumEsseAlteriusReiCausaConservat`. Vocabulary, no
      constraint. Registry row ont4-alteriusReiCausaConservareConatur. -/
  alteriusReiCausaConservareConatur : Thing → Thing → Prop

  /-- `exRationeConatur x m` : "mind/m `m` strives for `x` from reason" —
      P4p26's *"Quicquid ex ratione conamur"* (Elwes: "Whatsoever we
      endeavour in obedience to reason"). **Reconciled (L4)** with
      `conatus f m` (P3p6–P3p7: the bare striving), `exDuctuRationisAgit`
      (P4p24: acting/living under reason), `suumUtileQuaerit` (P4p20) and
      `cupit`: distinct, no register statement ties them. The *ex ratione*
      source is built into the field name (no separate *ratio* argument);
      the end `x` is the first argument. Vocabulary, no constraint.
      Registry row ont4-exRationeConatur. -/
  exRationeConatur : Thing → Thing → Prop

  /-- `intelligit m x` : "mind `m` understands `x`" — P4p26's *"nihil
      aliud est quam intelligere"* and P4p28's *"intelligere"*. **Reconciled
      (L4)** with `determinaturExEoQuodIntelligit` (P4p23), `intelligiturPerSolamNaturam`
      (P4p4, passive "is understood through nature alone"), `cognitioSecundiGeneris` /
      `cognitioTertiiGeneris` and `involvitEssentiamDei`: distinct; no
      register statement ties them. The Latin *intelligere* is an activity
      without an object slot in P4p26's surface form; the relation supplies
      the object place and is disclosed here (L8). Vocabulary, no
      constraint. Registry row ont4-intelligit. -/
  intelligit : Thing → Thing → Prop

  /-- `adIntelligendumConducit x` : "`x` conduces to understanding" —
      P4p26's *"ad intelligendum conducit"* (Elwes: "conducive to
      understanding"). **Reconciled (L4)** with `conducitAdLaetitiam` /
      `conducitAdTristitiam` (P3p28's joy/sadness conduciveness) and
      `certoScimusUtile`: distinct, no register statement ties them.
      Vocabulary, no constraint. Registry row ont4-adIntelligendumConducit. -/
  adIntelligendumConducit : Thing → Prop

  /-- `judicatUtileSibi m x` : "`m` judges `x` useful to itself" — P4p26's
      *"aliud sibi utile esse judicat"* (Elwes: "judge anything to be useful
      to it"). **Reconciled (L4)** with `judicatBonum` / `judicatMalum`
      (P4p19's value judgments), `suumUtileQuaerit` (P4p20) and D1
      `Bonum`/`certoScimusUtile`: distinct; no register statement ties
      them. The *sibi* (to itself) is built into the field name; no separate
      reflexive argument. Vocabulary, no constraint. Registry row
      ont4-judicatUtileSibi. -/
  judicatUtileSibi : Thing → Thing → Prop

  /-- `rationeUtitur m` : "mind `m` makes use of reason" — P4p26's *"mens
      quatenus ratione utitur"* (Elwes: "the mind, in so far as it makes use
      of reason"). **Reconciled (L4)** with `exDuctuRationisAgit` (P4p24:
      living/acting under the guidance of reason), `exRationeConatur` and
      `exVirtuteAbsoluteAgit`: same *ratio* family, distinct predicate (the
      mind's use of reason, not the man's act); no register statement ties
      them. Vocabulary, no constraint. Registry row ont4-rationeUtitur. -/
  rationeUtitur : Thing → Prop

  /-- `certoScimusBonumAutMalum x` : "we certainly know `x` to be good or
      evil" — P4p27's *"Nihil certo scimus bonum aut malum esse"* (Elwes:
      "We know nothing to be certainly good or evil"). **EPISTEMIC (L9)**:
      the certainty wrapper *certo scimus* is in the name, and this is a
      knowledge claim about a value predicate, not the value predicate
      itself. **Reconciled (L4)** with D1 `Bonum`/`certoScimusUtile`, D2
      `MalumIV`/`certoScimusImpedireQuominusBonumCompotes`, `Vera`/`ideaFalsa`:
      distinct; no register statement ties them. The *nobis* is the
      first-person prose gloss only. Vocabulary, no constraint. Registry row
      ont4-certoScimusBonumAutMalum. -/
  certoScimusBonumAutMalum : Thing → Prop

  /-- `reveraConducitAdIntelligendum x` : "`x` really conduces to
      understanding" — P4p27's *"ad intelligendum revera conducit"* (Elwes:
      "really conduce to understanding"). **Reconciled (L4)** with
      `adIntelligendumConducit` (P4p26's same *conducere* without *revera*):
      separate fields, no register statement ties them; the emphasis *revera*
      is carried by this field's name so it is not silently dropped (L7).
      Vocabulary, no constraint. Registry row
      ont4-reveraConducitAdIntelligendum. -/
  reveraConducitAdIntelligendum : Thing → Prop

  /-- `impeditIntelligere x` : "`x` can impede our understanding" — P4p27's
      *"quod impedire potest quominus intelligamus"* (Elwes: "such as are
      able to hinder us from understanding"). **Reconciled (L4)** with
      `certoScimusImpedireQuominusBonumCompotes` (D2's *impedire* with the
      good as object) and `intelligiturPerSolamNaturam`: distinct; no
      register statement ties them. The modal *potest* is carried by the
      field's name/reading, not a separate modality operator. Vocabulary,
      no constraint. Registry row ont4-impeditIntelligere. -/
  impeditIntelligere : Thing → Prop

  /-- `summumMentisBonum b` : "`b` is the highest good of the mind" —
      P4p28's *"Summum mentis bonum"* (Elwes: "The mind's highest good").
      **Reconciled (L4)** with D1 `Bonum` (the thin good), `certoScimusUtile`
      and `cupitBeateVivere`: distinct, no register statement ties them.
      **Disclosed**: the superlative *summum* is retained in the field name
      (not weakened to "a good", L7/L11); no uniqueness operator or definite
      description is encoded — the field is a predication over `b`, and the
      theorem's biconditional is the predication-level form. Vocabulary, no
      constraint. Registry row ont4-summumMentisBonum. -/
  summumMentisBonum : Thing → Prop

  /-- `deiCognitio c` : "`c` is the cognition/knowledge of God" — P4p28's
      *"Dei cognitio"* (Elwes: "the knowledge of God"). **Reconciled (L4)**
      with Pars II `cognitioEssentiaeDei` (2p46: cognition of God's essence
      specifically), `cognitioSecundiGeneris`, `cognitioTertiiGeneris`,
      `involvitEssentiamDei` and P4p27's `certoScimusBonumAutMalum`: distinct;
      no register statement ties them. Vocabulary, no constraint. Registry
      row ont4-deiCognitio.

      **Reconciled (L4) also with Pars V's `ideaDeiInNobisAdequata`** (row ont5-ideaDeiInNobisAdequata): distinct — P4p28's cognition of God vs 5p18's mind-indexed adequate idea; no register tie. -/
  deiCognitio : Thing → Prop

  /-- `summaMentisVirtus m` : "`m` has the mind's highest virtue" — P4p28's
      *"summa mentis virtus"* (Elwes: "the mind's highest virtue").
      **Reconciled (L4)** with D8 `Virtus` (the thin virtue/power),
      `exVirtuteAbsoluteAgit` and `exDuctuRationisAgit`: distinct; no
      register statement ties them. **Disclosed**: the superlative *summa* is
      retained in the name; the field is a predication over the mind `m`
      (not a uniqueness/definite-description operator), and the relation to
      *to know God* is the P4p28 biconditional, not a definitional equation
      (L8). Vocabulary, no constraint. Registry row ont4-summaMentisVirtus. -/
  summaMentisVirtus : Thing → Prop

  /-- `deumCognoscit m` : "`m` knows God" — P4p28's *"Deum cognoscere"*
      (Elwes: "to know God"). **Reconciled (L4)** with `intelligit` (P4p26's
      understanding), `cognitioBoniEtMali`, `conatus`: distinct; the
      demonstration's *"Deum intelligere seu cognoscere"* is recorded as the
      text's own pairing, not a field equation (L8). No God constant or
      divine-name layer is used at this field; the object is built into the
      name. Vocabulary, no constraint. Registry row ont4-deumCognoscit.

      **Reconciled (L4) also with Pars V's `ideaDeiInNobisAdequata`** (row ont5-ideaDeiInNobisAdequata): distinct — P4p28's *m* knows God predicate vs 5p18's mind-indexed adequate idea; no register tie. -/
  deumCognoscit : Thing → Prop

  /-- `naturaDiversa x m` : "`x`'s nature is wholly different from `m`'s
      nature" — P4p29's *"cujus natura a nostra prorsus est diversa"*
      (Elwes: "which is entirely different from our own nature").
      **Reconciled (L4)** with `sameNature` (Pars I: substances sharing an
      attribute), `similis` (P3p16 partial resemblance), `eiusdemClassis`,
      `communeHabetCumNatura` and P4p33's `naturaDiscrepat`: distinct; no
      register statement ties them. The *prorsus* ("wholly") is in this
      field's name/reading, and the second argument is *our* nature
      (the first-person *nostra* read as a generic `m`). Vocabulary, no
      constraint. Registry row ont4-naturaDiversa. -/
  naturaDiversa : Thing → Thing → Prop

  /-- `juvatAgendiPotentiam x m` : "`x` helps/aids `m`'s power of acting"
      — P4p29's *"nostram agendi potentiam … juvare"* (Elwes: "help …
      our power of activity"). **Reconciled (L4)** with `augetPotentiam`
      (P3 D3's body-affection increase, whose doc folds *juvatur* into the
      same field), `limitataPotentia`, `definiturPotentiaNostra`: distinct
      relation (a thing's aid to a person's power, not a body-affection);
      no register statement ties them. Vocabulary, no constraint. Registry
      row ont4-juvatAgendiPotentiam. -/
  juvatAgendiPotentiam : Thing → Thing → Prop

  /-- `coercetAgendiPotentiam x m` : "`x` checks/coerces `m`'s power of
      acting" — P4p29's *"nostram agendi potentiam … coercere"* (Elwes:
      "check our power of activity"). **Reconciled (L4)** with
      `minuitPotentiam` (P3 D3's body-affection decrease, folding
      *coercetur*), `coerceturPer` (P4p7's affect coercion) and
      `coercetTimorePericuli...`: distinct relation on our power; no
      register statement ties them. Vocabulary, no constraint. Registry row
      ont4-coercetAgendiPotentiam. -/
  coercetAgendiPotentiam : Thing → Thing → Prop

  /-- `communeHabetCumNatura x m` : "`x` has something in common with
      `m`'s nature" — P4p29's *"nisi commune aliquid nobiscum habeat"*
      (Elwes: "unless it has something in common with our nature") and
      P4p30's *"cum nostra natura commune habet"*. **Reconciled (L4)** with
      Pars II `communeOmnibusPartiToti` / `communeHumanoExterno` (common
      notions / external bodies), `sameNature` (attribute-sharing substance
      relation), `similis`, `eiusdemClassis` and P4p31's `naturaConvenit`:
      distinct; no register statement ties them. The *natura* slot is built
      into the name, the second argument is *our* nature (generic `m`).
      Vocabulary, no constraint. Registry row ont4-communeHabetCumNatura. -/
  communeHabetCumNatura : Thing → Thing → Prop

  /-- `malumPerCommune x m` : "`x` is evil to `m` through that which it has
      in common with `m`'s nature" — P4p30's *"per id quod cum nostra natura
      commune habet, potest esse mala"* (Elwes: "A thing cannot be bad for
      us through the quality which it has in common with our nature").
      **Reconciled (L4)** with `MalumIV` (D2's thin evil), `communeHabetCumNatura`
      (the commonality itself) and `naturaConvenit`: distinct; no register
      statement ties them. **Disclosed**: the *per id quod* respect is
      reified in this predicate because the register has no *per*-operator.
      Vocabulary, no constraint. Registry row ont4-malumPerCommune. -/
  malumPerCommune : Thing → Thing → Prop

  /-- `contrarius x m` : "`x` is contrary to `m`" — P4p30's *"nobis est
      contraria"* (Elwes: "contrary to our nature") and P4p34's *"invicem
      esse contrarii"* (Elwes: "contrary one to another"). **Reconciled
      (L4)** with `opponitur` (P3p6: is opposed to what can take away its
      existence), D5 `ContrariiAffectus` (affects drawing in different
      directions) and `aversatur`: distinct; no register statement ties
      them. The second argument is the person/nature `m`; the relation is
      not assumed symmetric or irreflexive. Vocabulary, no constraint.
      Registry row ont4-contrarius. -/
  contrarius : Thing → Thing → Prop

  /-- `naturaConvenit x m` : "`x` and `m` agree in nature" — P4p31's *"cum
      nostra natura convenit"* (Elwes: "in harmony with our nature"),
      P4p32's *"natura conveniant"* and P4p35's *"natura … conveniunt"*
      (Elwes: "agree in nature"). **DISTINCT FROM THE A6 `convenire`**
      (recorded at `docs/relation-inventory.md`: the idea–ideate agreement
      homed to `objContinetur`/`ideaOf`, which is a different relation and
      is NOT this field) and **reconciled (L4)** with Pars I `sameNature`
      (substance attribute-sharing), `similis` (P3p16 partial likeness),
      `eiusdemClassis`, `communeHabetCumNatura` and P4p33's `naturaDiscrepat`:
      no register statement ties any of these. Subject-first: `naturaConvenit
      x m` reads "`x` agrees in nature with `m`". Vocabulary, no constraint.
      Registry row ont4-naturaConvenit. -/
  naturaConvenit : Thing → Thing → Prop

  /-- `passionibusObnoxius m` : "`m` is subject to passions" — P4p32's
      *"homines passionibus sunt obnoxii"* (Elwes: "men are a prey to
      passion"). **Reconciled (L4)** with P3 `Passio` (an affect of which the
      mind is the inadequate cause — a different, affect-level predicate),
      `Patitur` and `inconstans`: distinct; no register statement ties them.
      The *obnoxius* ("subject/liable to") is carried by the field's name;
      it is a person-level predicate, not an existential over affects.
      Vocabulary, no constraint. Registry row ont4-passionibusObnoxius. -/
  passionibusObnoxius : Thing → Prop

  /-- `naturaDiscrepat x m` : "`x` and `m` differ in nature" — P4p33's
      *"Homines natura discrepare possunt"* (Elwes: "Men can differ in
      nature"). **Reconciled (L4)** with `naturaDiversa` (P4p29's *prorsus
      diversa*, wholly different nature), `naturaConvenit` (P4p31–35) and
      `similis`: distinct; no register statement ties them (in particular,
      `naturaDiscrepat` is NOT defined as `¬ naturaConvenit`). The *possunt*
      ("can") is carried by the theorem's reading/bridge, not a modality
      operator. Vocabulary, no constraint. Registry row
      ont4-naturaDiscrepat. -/
  naturaDiscrepat : Thing → Thing → Prop

  /-- `affectibusPassionumConflictatur m` : "`m` is conflicted by affects
      which are passions" — P4p33's *"affectibus qui passiones sunt,
      conflictantur"* (Elwes: "assailed by those emotions, which are
      passions"), P4p34 and P4p35. **Reconciled (L4)** with P3 `Passio`,
      `contrarius`, `opponitur` and the deferred 3p17n *animi fluctuatio*
      (no vacillation field exists; the text's *fluctuatio* row 3p17n is
      deferred, not identified): distinct; no register statement ties them.
      The plural *conflictantur* is rendered as a unary person-level
      predicate; the reciprocal/passive shape is in the name and reading.
      Vocabulary, no constraint. Registry row ont4-affectibusPassionumConflictatur. -/
  affectibusPassionumConflictatur : Thing → Prop

  /-- `homoVarius m` : "man `m` is variable" — P4p33's *"unus idemque homo
      varius est"* (Elwes: "one and the same man is variable").
      **Reconciled (L4)** with the P3 affect-predicate `inconstans` (which
      applies to an affect `a`, not a man — a different subject), `Patitur`,
      `affectibusPassionumConflictatur` and `mutationemPatitur`: distinct; no
      register statement ties them. The *unus idemque* is the theorem's
      same-subject form, not a separate identity operator. Vocabulary, no
      constraint. Registry row ont4-homoVarius. -/
  homoVarius : Thing → Prop

  /-- `homoInconstans m` : "man `m` is inconstant" — P4p33's *"unus idemque
      homo varius est et inconstans"* (Elwes: "variable and inconstant").
      **Reconciled (L4)** with the P3 affect-predicate `inconstans`
      (affect definitions XII–XIII: an affect is inconstant; different
      subject), `homoVarius` and `affectibusPassionumConflictatur`: distinct;
      no register statement ties them. The separate name avoids a silent
      type-shift from affect to man (L8). Vocabulary, no constraint. Registry
      row ont4-homoInconstans. -/
  homoInconstans : Thing → Prop

  /- ## The P4p36–P4p45 proposition vocabulary (rows ont4-*; L4
      reconciliations and Latin anchors at each field). -/

  /-- `summumBonumVirtutemSectantium b` : "`b` is the highest good of
      those who pursue virtue" — P4p36's *"Summum bonum eorum qui
      virtutem sectantur, omnibus commune est"* (Elwes: "The highest
      good of those who follow virtue is common to all"). **Reconciled
      (L4/L8) with `summumMentisBonum`** (P4p28's *summum mentis
      bonum*): a DISTINCT field — the Latin predication differs
      (*summum bonum eorum qui virtutem sectantur* against *summum
      mentis bonum*) and no register statement ties the two; the
      demonstration's *per propositionem 28* step (that highest good is
      knowing God) is priced in the theorem's bridge, NOT committed as
      a field equation (disclosed). Distinct also from `Bonum` (D1),
      `deiCognitio` (P4p28) and `cupitBeateVivere` (P4p21); no
      register statement ties them. **Disclosed**: the *eorum qui
      virtutem sectantur* restriction is carried by the field name —
      there is no separate virtue-pursuer predicate at this layer
      (P4p37's `sectaturVirtutem` is a separate field and no register
      statement ties it to this one). Vocabulary, no constraint.
      Registry row ont4-summumBonumVirtutemSectantium. -/
  summumBonumVirtutemSectantium : Thing → Prop

  /-- `aequeGaudetDeSummoBono m b` : "mind `m` can equally rejoice in
      the highest good `b`" — P4p36's *"eoque omnes æque gaudere
      possunt"* (Elwes: "and therefore all can equally rejoice
      therein"). **Reconciled (L4)** with `Laetitia` (P3 affect def. II,
      the joy-transition of a TRANSITION, not an action of rejoicing),
      the Pars III reaction fields (`gaudetExAlteriusBono`,
      `gaudetExAlteriusMalo`, `gaudetExAlteriusFelicitate` — rejoicing
      AT another's good/evil, a different object), `aspicitCumLaetitia`
      and `cupit`; distinct fields, no register statement ties them.
      **Disclosed**: (i) *æque* ("equally") is carried by the name — no
      comparison across persons and no degree operator exists at this
      layer (GAP-47 family); (ii) *possunt* ("can") is the field's
      capability reading (the `movetPotest` precedent), no modality
      operator; (iii) the *de* + ablative ("rejoice in it") is carried
      by the second argument. Vocabulary, no constraint. Registry row
      ont4-aequeGaudetDeSummoBono. -/
  aequeGaudetDeSummoBono : Thing → Thing → Prop

  /-- `sectaturVirtutem m` : "`m` pursues virtue" — P4p36/P4p37's *"qui
      virtutem sectantur"* (Elwes: "those who follow virtue"), *"qui
      sectatur virtutem"*. **Reconciled (L4)** with `exVirtuteAgit`
      (P4p23), `exVirtuteAbsoluteAgit` (P4p24), `exDuctuRationisAgit`
      (P4p24) and `Virtus` (D8): a person-level PURSUIT predicate, not
      the acting-from-virtue predicates; distinct fields, no register
      statement ties them. **Disclosed**: the demonstration's *"qui ex
      rationis dictamine vivit hoc est (per propositionem 24 hujus) qui
      virtutem sectatur"* equates it with living by the dictate of
      reason (`exDuctuRationisAgit`); that equation is the
      demonstration's own *hoc est* and is priced in the theorem's
      bridge, NOT committed as a `def` or field equation (L8).
      Vocabulary, no constraint. Registry row ont4-sectaturVirtutem. -/
  sectaturVirtutem : Thing → Prop

  /-- `cupitBonumAlteri m b n` : "`m` desires good `b` for another man
      `n`" — P4p37's *"Bonum quod unusquisque qui sectatur virtutem,
      sibi appetit, reliquis hominibus etiam cupiet"* (Elwes: "The good
      which every man, who follows after virtue, desires for himself he
      will also desire for other men"). **Reconciled (L4/L8)** with
      `cupit m x` (P3 affect def. XXXIII, the mind's desiring of a
      thing for itself — P4p19's homing of *appetere*, 3p9s): this
      field has a THIRD place (the beneficiary `n`), the *alteri*; it
      is NOT `cupit m b` (the second argument is *for whom*, not *what*)
      and it is not a conjunction of two `cupit`s. Distinct from
      `cupitBeateVivere`/`cupitExistere` (P4p21) and `suumUtileQuaerit`
      (P4p20); no register statement ties any of them. **Disclosed**:
      the *reliquis hominibus* ("the remaining men") restriction is
      carried by the field name's *alteri* — there is no `n ≠ m`
      premise at this layer; *appetit*/*cupiet* are the one *cupere*
      verb. Vocabulary, no constraint. Registry row
      ont4-cupitBonumAlteri. -/
  cupitBonumAlteri : Thing → Thing → Thing → Prop

  /-- `disponitCorpusHumanumPluribusModisAffici x` : "`x` disposes the
      human body so that it can be affected in many ways" — P4p38's
      *"Id quod corpus humanum ita disponit ut pluribus modis possit
      affici"* (Elwes: "Whatsoever disposes the human body, so as to
      render it capable of being affected in an increased number of
      ways"). **Reconciled (L4)** with Pars II's `disponitPotest c y`
      (post. 6: "`c` can arrange `y`" — a capability relation with a
      thing object, not this unary disposition of the human body) and
      with `afficitur` (Pars II D3's body-affection); distinct fields,
      no register statement ties them. **Disclosed**: the *corpus
      humanum* is built into the name (no `CorpusHumanum` conjunct is
      required at this layer); *possit* is the capability reading.
      Vocabulary, no constraint. Registry row
      ont4-disponitCorpusHumanumPluribusModisAffici. -/
  disponitCorpusHumanumPluribusModisAffici : Thing → Prop

  /-- `aptumRedditCorpusAdCorporaExternaPluribusModisAfficienda x` :
      "`x` renders the human body apt for affecting external bodies in
      many ways" — P4p38's second subject clause *"vel quod idem aptum
      reddit ad corpora externa pluribus modis afficiendum"* (Elwes:
      "or of affecting external bodies in an increased number of
      ways"). **Reconciled (L4)** with the paired
      `disponitCorpusHumanumPluribusModisAffici` (the *vel* of P4p38
      pairs the two descriptions; kept apart because the Latin names
      them separately, L7/L10), with `afficitur` and
      `communeHumanoExterno` (Pars II); distinct fields, no register
      statement ties them. **Disclosed**: *corpora externa* is built
      into the name (no Pars II external-corpus argument); the gerund
      *afficiendum* is read as the body's affecting external bodies.
      Vocabulary, no constraint. Registry row
      ont4-aptumRedditCorpusAdCorporaExternaPluribusModisAfficienda. -/
  aptumRedditCorpusAdCorporaExternaPluribusModisAfficienda : Thing → Prop

  /-- `corpusMinusAptumReddit y` : "`y` renders the human body less apt
      for these things" — P4p38's *"id noxium est quod corpus ad hæc
      minus aptum reddit"* (Elwes: "whatsoever renders the body less
      capable in this respect"). Kept as its own field, NOT as the
      negation of `disponitCorpusHumanumPluribusModisAffici` /
      `aptumRedditCorpusAdCorporaExternaPluribusModisAfficienda`: the
      Latin uses a different verb phrase (*minus aptum reddit*) and
      pairs the cases with *et contra* (the `neglegitSuumUtile`
      precedent). **Reconciled (L4)** with those two fields, `destruit`
      and `MalumIV`; distinct, no register statement ties them.
      **Disclosed**: *minus* ("less") is carried by the name — no
      degree or ordering operator exists at this layer (GAP-47 family).
      Vocabulary, no constraint. Registry row
      ont4-corpusMinusAptumReddit. -/
  corpusMinusAptumReddit : Thing → Prop

  /-- `utileHomini x` : "`x` is useful to man" — P4p38's *"homini est
      utile"* (Elwes: "is useful to man") and P4p40's *"utilia sunt"*
      (Elwes: "is useful"). **Reconciled (L4)** with `Bonum` (D1,
      certainty-of-usefulness — a `def` over the epistemic field, not
      this predication), `certoScimusUtile`, `suumUtileQuaerit` (P4p20,
      a man's seeking his own utility), `juvatAgendiPotentiam` (P4p29)
      and `adIntelligendumConducit` (P4p26); distinct fields, no
      register statement ties any of them. **Disclosed**: the *homini*
      ("to man") is built into the name (no `Homo` argument);
      P4p40's bare *utilia* is read through this field (the *homini*
      carried from P4p38), and the demonstration's *bona sunt* step is
      priced in the bridge, not equated with `Bonum` (L8). Vocabulary,
      no constraint. Registry row ont4-utileHomini.

      **Reconciled (L4) with `noxiumHomini`** (P4p38's opposite limb; row ont4-noxiumHomini): distinct predicate, NOT defined as the negation of `noxiumHomini`; no register tie. Also distinct from `MalumIV`/`Bonum`. -/
  utileHomini : Thing → Prop

  /-- `noxiumHomini y` : "`y` is harmful to man" — P4p38's *"id noxium
      est"* (Elwes: "is hurtful to man"). **Reconciled (L4/L8)** with
      `MalumIV` (D2's *malum*, the *def* used at P4p39/P4p40/P4p42 for
      the Latin *mala*): a DISTINCT predicate — the Latin's word here is
      *noxium* and the register does NOT define `noxiumHomini` as
      `MalumIV` (no silent equation); distinct also from `noxium`-
      family — none other exists — from `coercetAgendiPotentiam`
      (P4p29) and `corpusMinusAptumReddit`; no register statement ties
      them. **Disclosed**: the *homini* is built into the name.
      Vocabulary, no constraint. Registry row ont4-noxiumHomini.

      **Reconciled (L4) with Pars V's `minusNoxius`** (row ont5-minusNoxius) and with the paired `utileHomini` (P4p38's other limb): distinct — this is a unary predicate of a thing harmful to man (P4p38), `minusNoxius` is a binary comparative over affects (P5p9), `utileHomini` is the paired useful predicate (not its negation); no register tie. -/
  noxiumHomini : Thing → Prop

  /-- `conservatMotusQuietisRationem x` : "`x` brings it about that the
      ratio of motion and rest which the parts of the human body have
      among themselves is preserved" — P4p39's *"Quæ efficiunt ut motus
      et quietis ratio quam corporis humani partes ad invicem habent,
      conservetur"* (Elwes: "Whatsoever brings about the preservation
      of the proportion of motion and rest, which the parts of the
      human body mutually possess"). **Reconciled (L4)** with Pars II's
      `parsCorporis` (the part-of-a-body relation), `inEodemIndividuo`
      (same individual) and `CorpusHumanum`; no field carried the
      *motus et quietis ratio* before (Pars II's body-mechanics fields
      are `movetPotest`/`disponitPotest`, postulates 1–6's capabilities)
      — distinct field, no register statement ties them. **Disclosed**:
      the *partes corporis humani ad invicem* clause is built into the
      name (no parts argument and no `parsCorporis` conjunct at this
      layer); no measure of the ratio is encoded. Vocabulary, no
      constraint. Registry row ont4-conservatMotusQuietisRationem. -/
  conservatMotusQuietisRationem : Thing → Prop

  /-- `aliamMotusQuietisRationemInducit x` : "`x` brings it about that
      the parts of the human body have another ratio of motion and rest
      among themselves" — P4p39's *"ea contra mala quæ efficiunt ut
      corporis humani partes aliam ad invicem motus et quietis habeant
      rationem"* (Elwes: "whatsoever causes a change in such proportion
      is bad"). The paired field to `conservatMotusQuietisRationem`,
      NOT its negation (the Latin's *aliam … rationem habere* is a
      positive different-ratio claim, and the two are paired by *et ea
      contra*). **Reconciled (L4)** with `conservatMotusQuietisRationem`,
      `mutationemPatitur` (P4p4) and `destruit`; distinct, no register
      statement ties them. **Disclosed**: *aliam* ("another") is carried
      by the name; the parts clause is built in; no measure.
      Vocabulary, no constraint. Registry row
      ont4-aliamMotusQuietisRationemInducit. -/
  aliamMotusQuietisRationemInducit : Thing → Prop

  /-- `conducitAdCommunemSocietatem x` : "`x` conduces to the common
      society of men" — P4p40's *"Quæ ad hominum communem societatem
      conducunt"* (Elwes: "Whatsoever conduces to man's social life").
      **Reconciled (L4)** with `adIntelligendumConducit` (P4p26's
      *conducere ad* with understanding as end — a different end),
      `conducitAdLaetitiam`/`conducitAdTristitiam` (P3p28) and
      `efficitUtHominesConcorditerVivant` (the *sive*-paired field
      below); distinct, no register statement ties them. **Disclosed**:
      the *hominum communis societas* is built into the name (no
      society/commonwealth vocabulary at this layer — *civitas* is
      carried only by `inducitDiscordiamInCivitatem`). Vocabulary, no
      constraint. Registry row ont4-conducitAdCommunemSocietatem. -/
  conducitAdCommunemSocietatem : Thing → Prop

  /-- `efficitUtHominesConcorditerVivant x` : "`x` brings it about that
      men live concordantly" — P4p40's *"sive quæ efficiunt ut homines
      concorditer vivant"* (Elwes: "or causes men to live together in
      harmony"). **Reconciled (L4)** with `conducitAdCommunemSocietatem`
      (the *sive*-paired description; kept apart because the Latin
      names the two — L7/L10) and with `exDuctuRationisAgit` (P4p24's
      living under reason — the demonstration's *per propositionem 35*
      step equates concordant living with it; priced in the bridge, not
      a field equation); distinct, no register statement ties them.
      **Disclosed**: *homines* is built into the name. Vocabulary, no
      constraint. Registry row ont4-efficitUtHominesConcorditerVivant. -/
  efficitUtHominesConcorditerVivant : Thing → Prop

  /-- `inducitDiscordiamInCivitatem x` : "`x` introduces discord into
      the commonwealth" — P4p40's *"quæ discordiam in civitatem
      inducunt"* (Elwes: "whatsoever brings discord into a State").
      **Reconciled (L4)** with `efficitUtHominesConcorditerVivant` (its
      opposite case, NOT its negation — the Latin pairs them by *illa
      contra*), `naturaDiscrepat` (P4p33) and `contrarius` (P4p30);
      distinct, no register statement ties them. **Disclosed**:
      *civitas* (the commonwealth/State) is built into the name; the
      demonstration's *discordias concitant* is the same field's reading.
      Vocabulary, no constraint. Registry row
      ont4-inducitDiscordiamInCivitatem. -/
  inducitDiscordiamInCivitatem : Thing → Prop

  /-- `directeBona a` : "`a` is directly good" — P4p41's *"Lætitia
      directe mala non est sed bona"* with the demonstration's *"lætitia
      directe bona est"* (Elwes: "Pleasure in itself is not bad but
      good"). **Reconciled (L4/L8)** with `Bonum` (D1's certainty-of-
      usefulness): a DISTINCT field — the *directe* qualification is
      kept in the name (L7/L10) and the register does NOT identify
      `directeBona` with `Bonum` (no silent equation); distinct also
      from `directeMala` (its paired field) and `utileHomini` (P4p38);
      no register statement ties them. **Disclosed**: *directe*
      ("directly") is the text's own qualification (Elwes renders it
      "in itself"); the register has no "considered in itself alone"
      operator and no definition of directness — the word travels in
      the field name only. Vocabulary, no constraint. Registry row
      ont4-directeBona. -/
  directeBona : Thing → Prop

  /-- `directeMala a` : "`a` is directly bad" — P4p41's *"Lætitia directe
      mala non est"* and *"tristitia autem contra directe est mala"*
      (Elwes: "Pleasure in itself is not bad … pain in itself is bad").
      **Reconciled (L4/L8)** with `MalumIV` (D2) and `directeBona`:
      a DISTINCT field, NOT `MalumIV` and NOT the negation of
      `directeBona`; no register statement ties them. **Disclosed**:
      *directe* is carried by the name only (no directness operator).
      Vocabulary, no constraint. Registry row ont4-directeMala. -/
  directeMala : Thing → Prop

  /-- `Hilaritas a` : "`a` is cheerfulness (mirth)" — P4p42's
      *"Hilaritas excessum habere nequit sed semper bona est"* (Elwes:
      "Mirth cannot be excessive, but is always good") and the
      demonstration's *"Hilaritas … est lætitia quæ quatenus ad corpus
      refertur, in hoc consistit quod corporis omnes partes pariter sint
      affectæ"* (3p11s's definition, cited there). **Reconciled (L4)**
      with `Laetitia` (P3 affect def. II: hilaritas is called a
      *lætitia* in the text, but the register does NOT define
      `Hilaritas` as `Laetitia` and no register statement ties them —
      the text's genus claim is priced in the theorem's bridge, L8),
      with `Titillatio` (P4p43's other joy-species, kept apart) and
      with `excessumHabet`; distinct fields. **Disclosed**: the 3p11s
      definition's differentia (*omnes partes pariter affectæ*) is
      carried by the name and doc only — no body-parts machinery at
      this layer (the 3p11s definitions are not mechanised, row 3p11n
      family). Vocabulary, no constraint. Registry row ont4-Hilaritas. -/
  Hilaritas : Thing → Prop

  /-- `Melancholia a` : "`a` is melancholy" — P4p42's *"contra
      melancholia semper mala"* (Elwes: "contrariwise, Melancholy is
      always bad") and the demonstration's *"melancholia … est
      tristitia quæ quatenus ad corpus refertur, in hoc solo consistit
      quod corporis agendi potentia absolute minuitur vel coercetur"*
      (3p11s). **Reconciled (L4)** with `Tristitia` (P3 affect def. III
      — not defined as `Tristitia`, no register statement ties them,
      L8), `Hilaritas` (the paired field) and `excessumHabet`; distinct.
      **Disclosed**: the 3p11s definition's differentia (*absolute
      minuitur*) is carried by the name/doc only. Vocabulary, no
      constraint. Registry row ont4-Melancholia. -/
  Melancholia : Thing → Prop

  /-- `excessumHabet a` : "affect `a` admits of excess" — P4p42's
      *"Hilaritas excessum habere nequit"* (Elwes: "Mirth cannot be
      excessive"), P4p43's *"Titillatio excessum habere potest"* and
      P4p44's *"Amor et cupiditas excessum habere possunt"*. **Reconciled
      (L4)** with the Pars III affect vocabulary (`Laetitia`,
      `Tristitia`, `inconstans`) and with `excessumHabetAmor` (P4p44's
      love-side field, kept apart — see there): a bare predicate over an
      affect, no register statement ties it to any other field.
      **DISCLOSED (degree, GAP-47 family)**: *excessus* is a degree/limit
      notion ("going too far") and the register has NO degree, limit or
      measure operator at this layer — the field is a bare predicate on
      the affect; *nequit*/*potest*/*possunt* are the modal words carried
      by the theorem's bridge and the fields' names (no modality
      operator, GAP-33 family). Vocabulary, no constraint. Registry row
      ont4-excessumHabet. -/
  excessumHabet : Thing → Prop

  /-- `Titillatio a` : "`a` is titillation (localized pleasure)" —
      P4p43's *"Titillatio excessum habere potest et mala esse"*
      (Elwes: "Stimulation may be excessive and bad") and the
      demonstration's *"Titillatio est lætitia quæ quatenus ad corpus
      refertur, in hoc consistit quod una vel aliquot ejus partes præ
      reliquis afficiuntur"* (3p11s). **Reconciled (L4)** with
      `Laetitia` (not defined as it, no register tie — L8), `Hilaritas`
      (the other joy-species, kept apart), `Dolor` (its paired
      sadness-species) and `excessumHabet`; distinct fields. **Disclosed**:
      the 3p11s differentia (*una vel aliquot partes præ reliquis
      afficiuntur*) is carried by the name/doc only. Vocabulary, no
      constraint. Registry row ont4-Titillatio. -/
  Titillatio : Thing → Prop

  /-- `Dolor a` : "`a` is pain (grief)" — P4p43's *"dolor autem eatenus
      potest esse bonus quatenus titillatio seu lætitia est mala"*
      (Elwes: "on the other hand, grief may be good, in so far as
      stimulation or pleasure is bad"), where the text calls it
      *tristitia* (*"dolor qui contra tristitia est"*). **Reconciled
      (L4)** with `Tristitia` (P3 affect def. III — not identified, no
      register tie, L8), `Titillatio` (the paired field), `Tristitia`'s
      `transitioAdMinoremPerfectionem` and `MalumIV`; distinct.
      **Disclosed**: the *seu lætitia* ("that is to say, joy") pairing
      of the sentence is recorded at the theorem, not committed as a
      field equation; the demonstration's *in se solo consideratus* is
      priced in the bridge. Vocabulary, no constraint. Registry row
      ont4-Dolor. -/
  Dolor : Thing → Prop

  /-- `excessumHabetAmor m x` : "the love `m` has for `x` admits of
      excess" — P4p44's *"Amor et cupiditas excessum habere possunt"*
      (Elwes: "Love and desire may be excessive"). Kept as a TWO-PLACE
      field because Pars III's `Amor m x` is a relation (`m` loves `x`),
      not an affect-element predicate (L8 — no silent type-shift from
      the relation to a unary element); **reconciled (L4)** with
      `excessumHabet` (P4p42/P4p43's unary field over affect
      elements — the register does NOT tie the two), with `Amor`
      (P3 affect def. VI), `Odium` (def. VII) and `Cupiditas`
      (def. I); distinct, no register statement ties them.
      **Disclosed**: *excessum habere possunt* is a degree claim
      (GAP-47 family) — no degree/measure, the field is a bare
      predicate; *possunt* is the capability reading. Vocabulary, no
      constraint. Registry row ont4-excessumHabetAmor. -/
  excessumHabetAmor : Thing → Thing → Prop

  /-- `bonumEstOdium m x` : "the hatred `m` bears `x` is good" —
      P4p45's *"Odium nunquam potest esse bonum"* (Elwes: "Hatred can
      never be good"). **Reconciled (L4/L8)** with `Bonum` (D1's *def*
      over certainty-of-usefulness, predicated of things — the register
      does NOT identify `bonumEstOdium` with `Bonum`, no silent
      equation), `MalumIV` (D2), `Odium` (P3 affect def. VII, the
      relation whose goodness this field is about) and `Amor`; distinct,
      no register statement ties them. **Disclosed**: *nunquam*
      ("never") is the negation the theorem states, not temporal
      operator; *potest* is the bridge's licence. Vocabulary, no
      constraint. Registry row ont4-bonumEstOdium. -/
  bonumEstOdium : Thing → Thing → Prop

  /-- `conaturDestruere m x` : "`m` endeavours to destroy `x`" — P4p45's
      *"Hominem quem odimus destruere conamur"* (Elwes: "When we hate a
      man, we endeavour to destroy him", citing 3p39). **Reconciled
      (L4)** with `conatus f m` (P3p6's striving relation, which has no
      object slot), `destruit e x` (P3p4's destruction by a cause),
      `conatusAdMalumInferendum` (P3 affect def. XXXI's desire directed
      at inflicting evil, which has a desire-element first argument) and
      `Odium`; distinct fields, no register statement ties them.
      **Disclosed**: the object `x` is the person hated (P4p45's own
      *hominem*; no `Homo` conjunct is required at this layer).
      Vocabulary, no constraint. Registry row ont4-conaturDestruere. -/
  conaturDestruere : Thing → Thing → Prop

  /- ## The P4p46–P4p55 proposition vocabulary (rows ont4-*; L4
      reconciliations and Latin anchors at each field). -/

  /-- `compensatOdiumAmore m x` : "mind `m` compensates the hatred of `x`
      toward him with love" — P4p46's *"alterius in ipsum odium, iram,
      contemptum etc. amore contra sive generositate compensare"* (Elwes:
      "to render back love, or kindness, for other men's hatred, anger,
      contempt, &c., towards him"). Two places (`m` the compensator, `x`
      the hater) because the field reads the EXISTING `Odium x m` (P3
      affect def. VII's relation, the *alterius in ipsum odium*) as its
      antecedent. **Reconciled (L4)** with `Odium` / `Amor` (the text's
      own *odium* / *amore contra*), `Gratia` (3ad34, *gratitudo*: a
      desire to benefit one who benefited us — a different affect, no
      tie), `Vindicta` (3ad37), `Ira` (3ad36) and `Contemptus` (3a4):
      distinct field, no register statement ties them. **Disclosed**:
      *iram, contemptum etc.* of the sentence are prose-only (only
      *odium* is carried by the field's reading; the register's `Ira`
      and `Contemptus` are affect definitions, not folded in); the
      sentence's *hoc est generositate* (its own 3p59s cross-reference)
      is priced in the bridge, NOT encoded as a synonym — `generositas`
      has no field here; *quantum potest* and the *sive* pairing are
      prose-only. Vocabulary, no constraint. Registry row
      ont4-compensatOdiumAmore. -/
  compensatOdiumAmore : Thing → Thing → Prop

  /-- `perSeBonus a` : "affect `a` is good in itself (*per se* good)" —
      P4p47's *"Spei et metus affectus non possunt esse per se boni"*
      (Elwes: "Emotions of hope and fear cannot be in themselves good").
      **Reconciled (L4/L8)** with `Bonum` (D1's certainty-of-usefulness
      def, predicated of things — the register does NOT identify the
      two), `directeBona` / `directeMala` (P4p41's *directe*, a DIFFERENT
      Latin word: no register statement ties *per se* to *directe*, so
      the two pairs are kept apart and the demonstration's *per
      propositionem 41 hujus* step is priced in the bridge), and with
      `perSeMala` (P4p50 — a separate field, NOT its negation, L8).
      **Disclosed**: *per se* is the text's own qualification and
      travels in the field name (no "considered in itself" operator);
      *non possunt* is the bridge's modality licence (no modal operator,
      GAP-33 family). Vocabulary, no constraint. Registry row
      ont4-perSeBonus. -/
  perSeBonus : Thing → Prop

  /-- `perSeMala a` : "affect `a` is bad in itself (*per se* bad)" —
      P4p50's *"Commiseratio … per se mala et inutilis est"*. Kept apart
      from `perSeBonus` (NOT its negation — a distinct field, the
      `bonumEstOdium` / `noxiumHomini` pattern, L8) and from
      `directeMala` (P4p41's *directe*, a different word, no register
      tie); distinct from `MalumIV` (D2). **Disclosed**: *per se* in the
      name only. Vocabulary, no constraint. Registry row
      ont4-perSeMala. -/
  perSeMala : Thing → Prop

  /-- `malumEstExistimatio m x` : "the partiality of `m` toward `x` is
      bad" — P4p48's *"Affectus existimationis et despectus semper mali
      sunt"* (Elwes: "The emotions of over-esteem and disparagement are
      always bad"). TWO-PLACE because `Existimatio m x` (3ad21's def) is
      the person-relation; a unary element predicate would be a silent
      type-shift (L8). **Reconciled (L4/L8)** with `Existimatio` (the
      def whose badness this is), `bonumEstOdium` (P4p45's two-place
      goodness-of-an-affect field — a different field, no tie),
      `MalumIV` (D2 — NOT identified: the badness of a relation is not
      the certainty-def over things), `malumEstDespectus` (the twin;
      kept separate, NOT its negation). **Disclosed**: *semper* is the
      unconditional predication, not a temporal operator (the P4p42 /
      P4p45 precedent). Vocabulary, no constraint. Registry row
      ont4-malumEstExistimatio. -/
  malumEstExistimatio : Thing → Thing → Prop

  /-- `malumEstDespectus m x` : "the disparagement of `m` toward `x` is
      bad" — P4p48's *"Affectus existimationis et despectus semper mali
      sunt"*. Same shape and anchor as `malumEstExistimatio`, over
      `Despectus m x` (3ad22's def: `Odium m x ∧ minusJustoSentit m x`);
      **reconciled (L4/L8)** with `Despectus`, `malumEstExistimatio`
      (distinct, no tie) and `MalumIV` (not identified); *semper* as at
      the twin. Vocabulary, no constraint. Registry row
      ont4-malumEstDespectus. -/
  malumEstDespectus : Thing → Thing → Prop

  /-- `favorRationiRepugnat m x` : "`m`'s approval of `x` is repugnant to
      reason" — P4p51's *"Favor rationi non repugnat"* (Elwes: "Approval
      is not repugnant to reason"). TWO-PLACE because `Favor m x` (3ad19:
      `Amor m x ∧ ∃ y, benefecit x y`) is a relation. **Reconciled
      (L4/L8)** with `Favor` (the def whose repugnance this is),
      `favorCumRationeConvenit` and `favorExRationeOritur` (distinct
      fields, no register statement ties the three), `naturaDiscrepat`
      (P4p33, a different relation) and `exDuctuRationisAgit` (a
      predicate of a man, not of an approval). **Disclosed**: `ratio`
      has no element in the register (no `ratio` thing and no
      "x repugns reason" relation exists), so the respect travels in
      the field name; the sentence's negation is the theorem's
      `¬ favorRationiRepugnat`. Vocabulary, no constraint. Registry row
      ont4-favorRationiRepugnat. -/
  favorRationiRepugnat : Thing → Thing → Prop

  /-- `favorCumRationeConvenit m x` : "`m`'s approval of `x` agrees with
      reason" — P4p51's *"cum eadem convenire"* (demonstratio: *"cum
      ratione convenit"*). Distinct from `favorRationiRepugnat` (NOT its
      negation, L8), from `favorExRationeOritur`, and from
      `naturaConvenit` (P4p31–35's *natura convenire*, a different
      relation with no register tie) and `communeHabetCumNatura`;
      reconciled (L4) with `exDuctuRationisAgit` (P4p24's predicate of a
      man). **Disclosed**: the Latin's *potest* ("can agree") is the
      bridge's capability licence (no modal operator, GAP-33 family);
      *ratio* travels in the name only. Vocabulary, no constraint.
      Registry row ont4-favorCumRationeConvenit. -/
  favorCumRationeConvenit : Thing → Thing → Prop

  /-- `favorExRationeOritur m x` : "`m`'s approval of `x` arises from
      reason" — P4p51's *"ab eadem oriri potest"* (Elwes: "can … arise
      therefrom"). Distinct from `favorCumRationeConvenit`, from
      `favorRationiRepugnat` and from the unary `exRationeOritur`
      (P4p52–P4p54's field over affect ELEMENTS — `Favor m x` is a
      relation, L8; no register statement ties the two); reconciled (L4)
      with `oriturEx k i` (P3p3/P3p18's dependence relation, whose
      source slot is a Thing and not a `ratio`) and `exRationeConatur`
      (P4p26). **Disclosed**: *potest* as at the twin; the demonstration's
      ALITER (P4p37 route) is priced in the bridge. Vocabulary, no
      constraint. Registry row ont4-favorExRationeOritur. -/
  favorExRationeOritur : Thing → Thing → Prop

  /-- `exRationeOritur a` : "affect `a` arises from reason" — P4p52's
      *"acquiescentia in se ipso ex ratione oriri potest"*, P4p53's and
      P4p54's *"sive ex ratione non oritur"*. UNARY over affect
      elements, because the three subjects (`AcquiescentiaInSeIpso a`,
      `Humilitas a`, `Poenitentia a`) are affect-element definitions.
      **Reconciled (L4)** with `oriturEx k i` (P3p3/P3p18: the source
      slot would need a `ratio` element and the register has none, so
      the relation is restated as a unary predicate and the `ratio`
      respect travels in the name), `exRationeConatur` (P4p26, "strives
      from reason", a field of a thing/man, distinct),
      `exDuctuRationisAgit` (P4p24, a predicate of a man) and
      `favorExRationeOritur` (P4p51, the two-place approval twin: no
      register statement ties them). **Disclosed**: *potest* (P4p52) is
      the bridge's capability licence; the word *ratio* itself has no
      element. Vocabulary, no constraint. Registry row ont4-exRationeOritur. -/
  exRationeOritur : Thing → Prop

  /-- `summaAcquiescentia a` : "`a` is the greatest self-approval that
      can be given" — P4p52's *"ea sola acquiescentia quæ ex ratione
      oritur, summa est quæ potest dari"* (Elwes: "that which arises
      from reason is the highest possible"). **Reconciled (L4)** with
      `AcquiescentiaInSeIpso` (3ad25, the def it grades) and with the
      register's other superlative fields `summaMentisVirtus` /
      `summumMentisBonum` (P4p28) and `summumBonumVirtutemSectantium`
      (P4p36): distinct fields, no register statement ties them.
      **Disclosed (L7/L11)**: the superlative is kept in the name, but
      there is NO degree measure and NO uniqueness/exclusivity operator
      — the sentence's *ea sola* ("that one alone") and *quæ potest dari*
      are prose-only; the theorem asserts the predication of the
      reason-arising self-approval, not a uniqueness claim (GAP-47
      family). Vocabulary, no constraint. Registry row
      ont4-summaAcquiescentia. -/
  summaAcquiescentia : Thing → Prop

  /-- `virtusEst a` : "affect `a` is a virtue" — P4p53's *"Humilitas
      virtus non est"*, P4p54's *"Pœnitentia virtus non est"* (Elwes:
      "Humility is not a virtue"; "Repentance is not a virtue").
      **Reconciled (L4/L8)** with D8's `Virtus h` (the man's essence/power
      def, predicated of a man) — DISTINCT and deliberately a new field:
      the sentence predicates "is a virtue" of an AFFECT, and applying
      D8's `Virtus` to an affect element would be a silent type-shift
      (L8); also distinct from `exVirtuteAgit` / `exVirtuteAbsoluteAgit`
      (P4p23/P4p24). **Disclosed**: the noun's indeclinable Latin
      *virtus non est* is carried by the field name; no register
      statement ties `virtusEst` to `Virtus`. Vocabulary, no constraint.
      Registry row ont4-virtusEst. -/
  virtusEst : Thing → Prop

  /-- `inutilis a` : "affect `a` is useless" — P4p50's *"per se mala et
      inutilis est"* (Elwes: "is in itself bad and useless").
      **Reconciled (L4/L8)** with `utileHomini` (P4p38's usefulness
      predication — the register does NOT tie `inutilis` to
      `¬ utileHomini`: the text's word is *inutilis*, a field of its own,
      the `noxiumHomini` pattern), `noxiumHomini` (P4p38's *noxium*, a
      different word), `MalumIV` (D2) and `perSeMala` (the same
      sentence's other limb, a separate field). **Disclosed**: no object
      slot (the Latin's *inutilis* is absolute; the demonstration's
      "the good that follows is done only from reason's dictate" is
      priced in the bridge). Vocabulary, no constraint. Registry row
      ont4-inutilis. -/
  inutilis : Thing → Prop

  /-- `maximaSuiIgnorantia m` : "`m` has the greatest ignorance of
      himself" — P4p55's *"Maxima superbia vel abjectio est maxima sui
      ignorantia"* (Elwes: "Extreme pride or dejection indicates extreme
      ignorance of self"). **Reconciled (L4)** with `intelligit m x`
      (P4p26's understanding relation — distinct, no tie; the ignorance
      is not its negation as a field, L8) and with `nescimusAnCausaDeterminata`
      (D4's epistemic field): distinct; the EPISTEMIC word *ignorantia*
      is carried by the name (L9). **Disclosed**: the superlative *maxima*
      is kept in the name but there is no degree measure (GAP-47 family);
      *sui* (of himself) is built into the name (no reflexive argument).
      Vocabulary, no constraint. Registry row ont4-maximaSuiIgnorantia. -/
  maximaSuiIgnorantia : Thing → Prop

  /- ## The P4p56–P4p65 proposition vocabulary (rows ont4-*; L4
      reconciliations and Latin anchors at each field). -/

  /-- `maximamAnimiImpotentiamIndicat m` : "`m`'s greatest pride or
      abjection indicates the greatest impotence of mind" — P4p56's
      *"Maxima superbia vel abjectio maximam animi impotentiam indicat"*
      (Elwes: "Extreme pride or dejection indicates extreme infirmity of
      spirit"). **Reconciled (L4)** with `impotens m` (P4p20's field: the
      man is impotent — distinct, not identified; the sentence is about
      the greatest *animi impotentia* and the verb *indicat*), `Superbia`
      and `Abjectio` (3ad28/3ad29, the disjunctive subject), and
      `maximaSuiIgnorantia` (P4p55's field — a different predicate, no
      register statement ties them; the demonstration's *per
      propositionem præcedentem* is a real call to `prop_455`, whose
      conclusion is `maximaSuiIgnorantia`, and this field is its
      consequent via the bridge). **Disclosed (L7/L11)**: the superlative
      *maxima* in *maximam animi impotentiam* has no degree measure
      (GAP-47 family); *animi* (of mind) is built into the name; the
      *indicat* ("indicates") is kept in the name, not a synonymy with
      `impotens`. Vocabulary, no constraint. Registry row
      ont4-maximamAnimiImpotentiamIndicat. -/
  maximamAnimiImpotentiamIndicat : Thing → Prop

  /-- `parasitorumSeuAdulatorumPraesentiamAmat m` : "the proud man `m`
      loves the presence (company) of parasites or flatterers" — P4p57's
      *"Superbus parasitorum seu adulatorum præsentiam amat"* (Elwes:
      "The proud man delights in the company of flatterers and parasites").
      **Reconciled (L4)** with `Amor m x` (P3 affect def. VI/VII's
      relation over individual things — here the object is the *presence*
      of a class, not an individual; distinct, no register tie), `Superbia`
      (3ad28, the sentence's subject), and `parasitorum`/`adulatorum`
      (the text declines both; no `Parasitus`/`Adulator` field exists, the
      demonstration itself omits their definitions *quia nimis noti sunt*).
      **Disclosed (L7)**: the *seu* joining *parasitorum* and *adulatorum*
      is read as explanatory synonymy (one class under two names, both kept
      in the field name), NOT as a disjunction of two classes and NOT as a
      conjunction; *præsentia* ("presence/company") has no field of its
      own and is carried in the name. Vocabulary, no constraint. Registry
      row ont4-parasitorumSeuAdulatorumPraesentiamAmat. -/
  parasitorumSeuAdulatorumPraesentiamAmat : Thing → Prop

  /-- `generosorumPraesentiamOdit m` : "the proud man `m` hates the
      presence (company) of the generous" — P4p57's *"generosorum autem
      odit"* (the *præsentiam* of the first clause is supplied by the
      Latin's ellipsis). **Reconciled (L4)** with `Odium m x` (P3 affect
      def. VII's relation over individuals — distinct, here a class's
      presence; no tie), `Superbia`, and `generositas` (the 3p59s
      definition of generosity, priced in the demonstration's
      cross-reference, no field). **Disclosed (L7)**: *autem* is the
      contrastive conjunction pairing this limb with the *amat* limb —
      both are asserted (∧); *præsentia* is supplied by ellipsis and
      carried in the name; *generosi* is not a defined class in the
      register. Distinct from
      `parasitorumSeuAdulatorumPraesentiamAmat` (neither is the other's
      negation, L8). Vocabulary, no constraint. Registry row
      ont4-generosorumPraesentiamOdit. -/
  generosorumPraesentiamOdit : Thing → Prop

  /-- `gloriaRationiRepugnat a` : "the honour (`Gloria`) `a` is repugnant
      to reason" — P4p58's *"Gloria rationi non repugnat sed ab ea oriri
      potest"* (Elwes: "Honour (gloria) is not repugnant to reason, but
      may arise therefrom"). UNARY over affect elements because the subject
      is the affect `Gloria a` (3ad30). **Reconciled (L4/L8)** with
      `Gloria` (the Pars III affect def graded here), `favorRationiRepugnat
      m x` (P4p51's TWO-PLACE field over the `Favor` relation — a different
      subject and arity, no register statement ties them; deliberately not
      reused: `Gloria a` is an affect element, not a `Favor` relation) and
      `exRationeOritur` (the second limb's existing unary field). **Disclosed**:
      *ratio* has no element in the register (as at P4p51), so the respect
      travels in the name; the sentence's negation is the theorem's
      `¬ gloriaRationiRepugnat`. Vocabulary, no constraint. Registry row
      ont4-gloriaRationiRepugnat. -/
  gloriaRationiRepugnat : Thing → Prop

  /-- `cupiditasExRatione c` : "`c` is a desire arising from reason" —
      P4p61's *"Cupiditas quæ ex ratione oritur"* (Elwes: "Desire which
      springs from reason"). UNARY over the desire element. **Reconciled
      (L4/L8)** with `Cupiditas c` (3ad1's desire def) and `exRationeOritur
      c` (P4p52's unary "arises from reason") — the field is the text's
      COMPOUND subject; it is NOT defined as their conjunction and NO
      register statement ties the three (disclosed). Also distinct from
      `exRationeConatur` (P4p26) and `exDuctuRationisAgit` (P4p24). **Disclosed**:
      the qualification *quæ ex ratione oritur* travels in the name (no
      `ratio` element exists); the witness keeps a separate desire element
      so that P4p44's "desire can have excess" and P4p61's "desire from
      reason cannot" are not conflated on one `Cupiditas` predicate (see
      the witness header). Vocabulary, no constraint. Registry row
      ont4-cupiditasExRatione. -/
  cupiditasExRatione : Thing → Prop

  /-- `exAffectuPassionisDeterminatur m a` : "man `m` is determined to the
      action `a` by an affect that is a passion" — P4p59's *"ad quas ex
      affectu qui passio est, determinamur"*. TWO-PLACE (`m`, the action
      `a`) because the determination is to a particular doing. **Reconciled
      (L4)** with `Passio m p` (3d3 EXPLICATIO's relation: `Passio m p`
      says the affect `p` is a passion of `m`; here the *source* affect is
      folded into the name and the target action is the second slot),
      `determinat x y` (P3p2's bare determination relation), and
      `determinaturExIdeisInadaequatis` (P4p23's unary predicate of the man
      — distinct, no tie). **Disclosed**: *affectu qui passio est* is the
      text's own qualification and is carried in the name (no separate
      `Passio` conjunct is required at this layer); *actiones* here is the
      wide "doings", NOT the technical `Actio m x` (which is an affect of
      which the man is adequate cause — a deed done from a passion is not
      an action in that sense), disclosed. Vocabulary, no constraint.
      Registry row ont4-exAffectuPassionisDeterminatur. -/
  exAffectuPassionisDeterminatur : Thing → Thing → Prop

  /-- `rationeDeterminariPotest m a` : "man `m` can be determined to the
      action `a` by reason (without the passion-affect)" — P4p59's
      *"possumus absque eo a ratione determinari"*. TWO-PLACE matching
      `exAffectuPassionisDeterminatur`. **Reconciled (L4)** with
      `exDuctuRationisAgit m` (P4p24's man-level predicate — distinct; here
      the determination is to a particular action `a`), `exRationeConatur
      m x` (P4p26), and `determinat` (P3p2). **Disclosed (L7)**: *potest*
      ("can") is carried in the name and is the bridge's capability licence
      (no modal operator, GAP-33 family); *absque eo* ("without it", the
      passion-affect) is folded into the name (no negation over a `Passio`
      argument). Distinct from `exAffectuPassionisDeterminatur` (neither is
      the other's negation, L8). Vocabulary, no constraint. Registry row
      ont4-rationeDeterminariPotest. -/
  rationeDeterminariPotest : Thing → Thing → Prop

  /-- `adUnamVelAliquotNecOmnesPartesRefertur a` : "affect `a` is referred
      to one or some parts of the body, but not to all" — P4p60's *"quæ
      ad unam vel ad aliquot, non autem ad omnes corporis partes
      refertur"*. UNARY over the affect element (the joy/sadness the desire
      arises from). **Reconciled (L4)** with `affectioCorporis x c` (Pars
      III's body-affection relation — distinct, no tie), `parsCorporis`
      (Pars II, a relation between a part and a body), and `parsNaturae`
      (P4p2); the text's *partes corporis* has no individual part term in
      the argument, so the qualification travels in the name. **Disclosed
      (L7)**: the *non autem ad omnes* (not-all) clause is part of the
      text's qualification and is folded into the name (the field is NOT
      a bare "referred to some parts" that would drop it); *unam vel
      aliquot* is folded as one disjunctive qualification, not two limbs.
      Vocabulary, no constraint. Registry row
      ont4-adUnamVelAliquotNecOmnesPartesRefertur. -/
  adUnamVelAliquotNecOmnesPartesRefertur : Thing → Prop

  /-- `rationemUtilitatisTotiusHominisHabet a` : "affect/desire `a` has
      regard to the utility of the whole man" — P4p60's *"rationem
      utilitatis totius hominis non habet"* (the theorem asserts its
      negation). **Reconciled (L4/L8)** with `utileHomini x` (P4p38's
      usefulness predication — distinct, no register tie), `suumUtileQuaerit
      m` and `neglegitSuumUtile m` (P4p20/P4p21's man-level fields — distinct),
      and `exRationeOritur` / `exDuctuRationisAgit` — **DISCLOSED (L4/L8)**:
      *ratio* here is "regard/account", NOT the rational faculty (*ratio*
      of P4p51–54); the register has no *ratio* element, so the respect
      travels in the name and NO register statement ties this field to the
      reason-fields. **Disclosed**: *totius hominis* ("of the whole man")
      is built into the name; `utilitas` is the text's word and is not
      identified with D1 `Bonum`. Vocabulary, no constraint. Registry row
      ont4-rationemUtilitatisTotiusHominisHabet. -/
  rationemUtilitatisTotiusHominisHabet : Thing → Prop

  /-- `exRationisDictamineConcipit m x` : "mind `m` conceives thing `x`
      from the dictate of reason" — P4p62's *"Quatenus mens ex rationis
      dictamine res concipit"* (Elwes: "In so far as the mind conceives a
      thing under the dictates of reason"). TWO-PLACE (`m`, `x`) because
      the sentence is about what the mind conceives. **Reconciled (L4/L8)**
      with `intelligit m x` (P4p26's understanding relation — distinct, no
      register tie; *concipit* is the text's word here), `exDuctuRationisAgit
      m` (P4p24's man-level predicate — `m` here is a *mind*, disclosed),
      `exRationeConatur` (P4p26) and `cognitioSecundiGeneris` (Pars II);
      distinct. **Disclosed**: *mens* and *dictamen rationis* are carried in
      the name; no `ratio` element exists. Vocabulary, no constraint.
      Registry row ont4-exRationisDictamineConcipit. -/
  exRationisDictamineConcipit : Thing → Thing → Prop

  /-- `aequeAfficiturDeReFuturaPraeteritaPraesenti m x` : "mind `m` is
      affected equally concerning thing `x`, whether the idea be of a future,
      past, or present thing" — P4p62's *"æque afficitur sive idea sit rei
      futuræ vel præteritæ sive præsentis"* (Elwes: "it is affected equally,
      whether the idea be of a thing future, past, or present"). TWO-PLACE
      (`m`, `x`). **Reconciled (L4)** with `afficiturMente m a` (P3p9's
      relation tying an affect element to a mind — distinct; here the second
      slot is the thing conceived, not an affect), `respicitFuturum` (P4p16's
      temporal-cognition field — distinct) and `affectusErgaRemTemporalem`
      (D6's placeholder — NOT tied, no register statement); the register
      has no temporal layer (GAP-25 family), so the three temporal
      alternatives are folded into the name. **Disclosed (L7/L11)**: the
      *sive … sive* of the sentence is the equal-affection claim across
      three alternative cases (future/past vs present), NOT three conjoined
      limbs and NOT a disjunction to be distributed to the conclusion — the
      field states the equal-affection result; *æque* ("equally") has no
      degree/measure operator (GAP-47 family) and travels in the name.
      Vocabulary, no constraint. Registry row
      ont4-aequeAfficiturDeReFuturaPraeteritaPraesenti. -/
  aequeAfficiturDeReFuturaPraeteritaPraesenti : Thing → Thing → Prop

  /-- `metuDucitur m` : "man `m` is led by fear" — P4p63's *"Qui metu
      ducitur"* (Elwes: "He who is led by fear"). **Reconciled (L4)** with
      `Metus a` (3ad13's affect def) and `Timor a` (3ad40's affect def —
      the sentence's word is *metus*, not *timor*; distinct, no tie),
      `coerceturTimorePericuliQuodAequalesAudent` (3ad...'s field — distinct),
      and `exDuctuRationisAgit m` (P4p24, the reason-side predicate the
      conclusion negates). **Disclosed**: the affect element is not an
      argument (the field is a predicate of the led man, the text's own
      subject); *duci* ("be led") is carried in the name. Vocabulary, no
      constraint. Registry row ont4-metuDucitur. -/
  metuDucitur : Thing → Prop

  /-- `bonumTimoreMaliAgit m` : "man `m` does good by fleeing evil out of
      fear of evil" — P4p63's *"et bonum ut malum vitet, agit"*
      (demonstratio: *"qui metu ducitur et bonum timore mali agit"*).
      **Reconciled (L4)** with `conatusAdVitandumMalum` (3ad...'s desire
      relation — distinct, no tie), `conatusAdFaciendum` (3ad...), `actio`
      vocabulary (`Actio m a`) and `exDuctuRationisAgit` (the reason
      predicate negated in the conclusion); the act's object is folded into
      the name. **Disclosed**: *ut malum vitet* ("in order to avoid evil")
      and *timore mali* ("from fear of evil") are folded into the name; no
      intentional/final-cause operator exists (GAP-33 family); the word
      `bonum` in the name is the text's *bonum* and is NOT tied to D1
      `Bonum`. Vocabulary, no constraint. Registry row
      ont4-bonumTimoreMaliAgit. -/
  bonumTimoreMaliAgit : Thing → Prop

  /-- `cognitioMali c` : "`c` is a knowledge of evil" — P4p64's *"Cognitio
      mali"* (Elwes: "The knowledge of evil"). **Reconciled (L4/L9)** with
      `cognitioBoniEtMali i` (P4p8's field — knowledge of good AND evil;
      DISTINCT: the sentence names only evil, and the register does not tie
      the two; *cognitio mali* is the sadness-side knowledge, priced in the
      bridge), `MalumIV` (D2) and `Malum` (P3 affect def. ...); the EPISTEMIC
      word *cognitio* is in the name (L9). **Disclosed**: *mali* is built
      into the name (no `Malum` argument). Vocabulary, no constraint.
      Registry row ont4-cognitioMali. -/
  cognitioMali : Thing → Prop

  /-- `inadaequataCognitio c` : "`c` is an inadequate knowledge" — P4p64's
      *"cognitio est inadæquata"* (Elwes: "is an inadequate knowledge").
      **Reconciled (L4/L8/L9)** with `IdeaAdequata` (Pars II D4's def of an
      adequate idea — NOT its negation as a field, L8; the register has no
      adequacy predicate over cognitions before this field), and
      `determinaturExIdeisInadaequatis` (P4p23's unary predicate of the man
      — distinct, no tie). **Disclosed**: the EPISTEMIC word *cognitio* is
      in the name (L9); *inadæquata* is kept negated in the name (no general
      `adeq` operator). Vocabulary, no constraint. Registry row
      ont4-inadaequataCognitio. -/
  inadaequataCognitio : Thing → Prop

  /-- `majusBonum x y` : "`x` is the greater good of two goods" — P4p65's
      *"De duobus bonis majus"* (Elwes: "the greater of two goods").
      TWO-PLACE comparison (first argument the greater, second the lesser).
      **Reconciled (L4/L8)** with `potentior x y` (the AXIOMA's strength
      comparison — a different ordering, no register tie), `intensior a b`
      (P4p7–P4p13's affect-intensity comparison — distinct) and `Bonum`
      (D1, the good predicated of each comparatum; the comparison does NOT
      identify a `Bonum` element); no order axioms on `majusBonum` are
      posited (disclosed, like `potentior`/`intensior`). **Disclosed (L7)**:
      *de duobus* is carried by the two-place arity; no degree measure
      (GAP-47 family); orientation (first slot = greater) is in the name.
      Vocabulary, no constraint. Registry row ont4-majusBonum. -/
  majusBonum : Thing → Thing → Prop

  /-- `minusMalum x y` : "`x` is the lesser evil of two evils" — P4p65's
      *"de duobus malis minus"* (Elwes: "the lesser of two evils").
      TWO-PLACE comparison matching `majusBonum` (first slot = lesser).
      **Reconciled (L4/L8)** with `MalumIV` (D2, the evil predicated of each
      comparatum — not identified with the comparison), `Malum` (Pars III's
      affect-level evil — distinct) and `majusBonum` (distinct field, NOT
      its converse or negation); no order axioms (disclosed). **Disclosed**:
      orientation in the name; no degree measure (GAP-47 family).
      Vocabulary, no constraint. Registry row ont4-minusMalum. -/
  minusMalum : Thing → Thing → Prop

  /-- `exRationisDuctuSequitur m x` : "man `m` pursues `x` from the
      guidance of reason" — P4p65's *"ex rationis ductu … sequemur"*
      (demonstratio: *"ex rationis ductu bonum tantum majus et malum minus
      appetemus seu sequemur"*). TWO-PLACE (`m`, `x`). **Reconciled (L4/L8)**
      with `cupit m x` (the register's `appetere` homing at P4p19 — the
      demonstration's own *appetemus seu sequemur* pairs *appetere* and
      *sequi*; here the text's word is *sequi* and `cupit` is a different
      field, no register statement ties them, disclosed), `exDuctuRationisAgit
      m` (P4p24's man-level predicate; here the object `x` is pursued),
      `exRationeConatur` (P4p26) and `sectaturVirtutem` (P4p37 — distinct).
      **Disclosed**: *ductus rationis* travels in the name (no `ratio`
      element); *sequi* is kept as its own word rather than silently homed
      to `cupit` (the text's *appetere seu sequere* is disclosed, not used
      to identify the fields, L8). Vocabulary, no constraint. Registry row
      ont4-exRationisDuctuSequitur. -/
  exRationisDuctuSequitur : Thing → Thing → Prop

  /- ## The P4p66–P4p73 proposition vocabulary (the free-man block; rows
      ont4-*; L4 reconciliations and Latin anchors at each field). -/

  /-- `bonumFuturumMajusQuamPraesens x y` : "`x` is a future good greater
      than the present good `y`" — P4p66's *"Bonum majus futurum præ
      minore præsenti"* (Elwes: "a greater good in the future in
      preference to a lesser good in the present"). TWO-PLACE comparison
      (first slot = future greater good, second = present lesser good).
      **Reconciled (L4/L8)** with `majusBonum x y` (P4p65's comparison
      without a temporal qualification — distinct, no register tie; the
      *futurum/præsenti* qualification is folded into the name), `Bonum`
      (D1, predicated of each comparatum) and `exRationisDuctuSequitur`
      (the pursuit predicated in the conclusion). No order axioms on the
      comparison are posited (disclosed, like `majusBonum`/`intensior`).
      **Disclosed (L7)**: no degree measure (GAP-47 family); the register
      has no temporal layer, so *futurum*/*præsenti* travel in the name
      (GAP-25 family); the Latin *præ* (in preference to) is the
      orientation of the two-place relation. Vocabulary, no constraint.
      Registry row ont4-bonumFuturumMajusQuamPraesens. -/
  bonumFuturumMajusQuamPraesens : Thing → Thing → Prop

  /-- `malumPraesensMinusQuamFuturum x y` : "`x` is a present evil lesser
      than the future evil `y`" — P4p66's *"malum præsens minus præ
      majore futuro"* (Elwes: "a lesser evil in the present in
      preference to a greater evil in the future"). TWO-PLACE comparison
      (first slot = present lesser evil, second = future greater evil),
      matching `bonumFuturumMajusQuamPraesens`. **Reconciled (L4/L8)**
      with `minusMalum x y` (P4p65's timeless comparison — distinct, no
      register tie), `MalumIV` (D2, predicated of each comparatum) and
      `Malum` (Pars III affect-level evil — distinct). **Disclosed
      (L7)**: no order axioms; no degree measure (GAP-47 family);
      *præsens*/*futuro* folded into the name (no temporal layer,
      GAP-25 family); the *præ* orientation is in the argument order.
      Distinct from `bonumFuturumMajusQuamPraesens` (neither is the
      other's negation, L8). Vocabulary, no constraint. Registry row
      ont4-malumPraesensMinusQuamFuturum. -/
  malumPraesensMinusQuamFuturum : Thing → Thing → Prop

  /-- `deNullaReMinusQuamDeMorteCogitat m` : "`m` thinks of nothing less
      than of death" — P4p67's *"Homo liber de nulla re minus quam de
      morte cogitat"* (Elwes: "A free man thinks of death least of all
      things"). UNARY (a cognition predicate of the man, L9).
      **Reconciled (L4/L9)** with `metuDucitur m` (P4p63's fear-led
      predicate — distinct, no tie), `Metus` (3ad13) and `Timor`
      (3ad39, the *timor* family — distinct; the free man is not
      fear-led, and this field is about thinking, not fearing), and the
      P3 contemplation predicates (`contemplaturSeSuamquePotentiam`,
      `contemplaturSuamImpotentiam` — distinct). No `Mors` element
      exists; *de morte* is folded into the name. **Disclosed (L7/L9)**:
      the comparative *minus quam* has no degree measure (GAP-47
      family); `cogitat` is carried as a vocabulary predicate, not a
      separate cognition relation. Vocabulary, no constraint. Registry
      row ont4-deNullaReMinusQuamDeMorteCogitat. -/
  deNullaReMinusQuamDeMorteCogitat : Thing → Prop

  /-- `sapientiaNonMortisSedVitaeMeditatioEst m` : "`m`'s wisdom is a
      meditation not of death but of life" — P4p67's *"ejus sapientia
      non mortis sed vitae meditatio est"* (Elwes: "his wisdom is a
      meditation not of death but of life"). UNARY. **Reconciled
      (L4/L7)** with `deNullaReMinusQuamDeMorteCogitat m` (the other
      limb of P4p67 — distinct, neither is the other's negation, no
      register tie) and `contemplaturSeSuamquePotentiam`/`sapientia`
      (no `Sapientia`/`Vita`/`Mors` element exists; the text's
      *non mortis sed vitae* is folded into the name with its contrast
      preserved — not a bare life-meditation that would drop the
      negation). **Disclosed**: no degree measure; no cognition relation
      wired in. Vocabulary, no constraint. Registry row
      ont4-sapientiaNonMortisSedVitaeMeditatioEst. -/
  sapientiaNonMortisSedVitaeMeditatioEst : Thing → Prop

  /-- `liberNascitur m` : "`m` is born free" — P4p68's *"Si homines
      liberi nascerentur"* (Elwes: "If men were born free").
      **Reconciled (L4/L8)** with `Homo m` and `exDuctuRationisAgit m`
      (the register's homing of *homo liber*: 4p68's demonstration
      defines *liber* as *qui sola ducitur ratione*, and 4p67's as *qui
      ex solo rationis dictamine vivit* — the free man is represented by
      `Homo m` + `exDuctuRationisAgit m`, no separate `liber` predicate
      is introduced; see the witness header and GAP-64). Birth is not
      encoded by that homing, so this new field carries the counterfactual
      birth hypothesis. **Disclosed (L7/L9)**: the Latin's *si ...
      nascerentur* is the theorem's implication, not a counterfactual
      or modal operator (no such operator exists, GAP-33 family); the
      *liber* qualification is the free-man homing (the condition that
      he remains free is `exDuctuRationisAgit m`, disclosed in the
      theorem doc). Vocabulary, no constraint. Registry row
      ont4-liberNascitur. -/
  liberNascitur : Thing → Prop

  /-- `nullumBoniEtMaliConceptumFormat m` : "`m` forms no concept of good
      and evil" — P4p68's *"nullum boni et mali formarent conceptum"*
      (Elwes: "form no conception of good and evil"). UNARY; the
      EPISTEMIC word *conceptum formare* is carried in the name (L9).
      **Reconciled (L4/L9)** with `cognitioBoniEtMali` (P4p8's field —
      distinct, no register tie), `cognitioMali` and `inadaequataCognitio`
      (P4p64 — distinct), `Bonum` (D1) and `MalumIV` (D2) (the text's
      *boni et mali* is a coordinated pair both folded into the name,
      not identified with the D1/D2 predicates). **Disclosed**: the
      negation *nullum* is in the name; no separate concept-formation
      relation exists. Vocabulary, no constraint. Registry row
      ont4-nullumBoniEtMaliConceptumFormat. -/
  nullumBoniEtMaliConceptumFormat : Thing → Prop

  /-- `aequeMagnaVirtusInDeclinandisSuperandisPericulis m` : "`m`'s
      virtue is seen to be equally great in declining as in overcoming
      dangers" — P4p69's *"Hominis liberi virtus æque magna cernitur in
      declinandis quam in superandis periculis"* (Elwes: "The virtue of
      a free man is seen to be as great, when it declines dangers, as
      when it overcomes them"). UNARY. **Reconciled (L4/L8)** with
      `Virtus h` (D8's definition of a man's virtue — distinct predicate
      of equal greatness in two modes, no register tie), `metuDucitur m`
      and `deNullaReMinusQuamDeMorteCogitat m` (distinct), and the P3
      affect definitions `Audacia` (3ad40) and `Pusillanimitas` (3ad41)
      (priced in the bridge; no register tie). No `fortitudo`,
      `animositas`, `generositas` or `victoria sui` field exists (3p59s
      is priced), disclosed. **Disclosed (L7)**: *æque magna* ("equally
      great") has no degree measure (GAP-47 family); *declinandis* /
      *superandis periculis* are folded into the name; no `Periculum`
      element exists. Vocabulary, no constraint. Registry row
      ont4-aequeMagnaVirtusInDeclinandisSuperandisPericulis. -/
  aequeMagnaVirtusInDeclinandisSuperandisPericulis : Thing → Prop

  /-- `vivitInterIgnaros m` : "`m` lives among the ignorant" — P4p70's
      *"Homo liber qui inter ignaros vivit"* (Elwes: "The free man, who
      lives among the ignorant"). UNARY. **Reconciled (L4)** with
      `Homo m` and `exDuctuRationisAgit m` (the free-man homing, kept
      apart from this situational predicate) and `affectibusPassionumConflictatur`
      / `homoVarius` (distinct). No `Ignarus` element exists; the class
      is folded into the name. **Disclosed**: no social-location relation
      exists. Vocabulary, no constraint. Registry row
      ont4-vivitInterIgnaros. -/
  vivitInterIgnaros : Thing → Prop

  /-- `beneficiaIgnarorumDeclinareStudet m` : "`m` strives to avoid the
      favours of the ignorant" — P4p70's *"eorum ... beneficia declinare
      studet"* (Elwes: "strives ... to avoid receiving favours from
      them"). UNARY. **Reconciled (L4)** with `benefecit` and
      `conatusAdBenefaciendum` (P3 relations over a benefactor and a
      beneficiary — distinct; here no individual benefactor or
      beneficiary is an argument), `conatusAdFaciendum` /
      `conatusAdOmittendum` (P3 conatus fields — distinct), and
      `exRationisDuctuSequitur m x` / `cupit m x` (distinct; the object
      is a class's favours folded into the name). **Disclosed (L7/L11)**:
      *studet* ("strives") is in the name; *quantum potest* ("as far as
      he can") is the bridge's capability licence (no modal operator,
      GAP-33 family; cf. P4p57's disclosure), NOT a field; *eorum*
      refers to the *ignari* of the subject clause. Vocabulary, no
      constraint. Registry row ont4-beneficiaIgnarorumDeclinareStudet. -/
  beneficiaIgnarorumDeclinareStudet : Thing → Prop

  /-- `gratissimusErgaInvicem m n` : "`m` is thoroughly grateful to `n`"
      — P4p71's *"Soli homines liberi erga invicem gratissimi sunt"*
      (Elwes: "Only free men are thoroughly grateful one to another").
      TWO-PLACE (grateful man, person thanked). **Reconciled (L4/L8)**
      with `Gratia` (3ad34's affect definition — the desire to do good
      to one from whom we have received a like benefit; distinct from
      this person-level relational predicate, no register tie),
      `benefecit` (P3 relation — distinct) and
      `beneficiaIgnarorumDeclinareStudet m` (P4p70 — distinct). **Disclosed
      (L7/L11)**: *soli* ("only") is the subject restriction (free men
      are the grateful ones); the theorem asserts the sufficiency for
      free men and does not encode an exclusivity claim over non-free
      men — disclosed at the theorem; *erga invicem* is the mutual
      two-place relation; *gratissimi* superlative has no degree measure
      (GAP-47 family). Vocabulary, no constraint. Registry row
      ont4-gratissimusErgaInvicem. -/
  gratissimusErgaInvicem : Thing → Thing → Prop

  /-- `doloMaloAgit m` : "`m` acts with deceit (*dolo malo*)" — P4p72's
      *"Homo liber nunquam dolo malo ... agit"* (Elwes: "The free man
      never acts fraudulently"). UNARY. **Reconciled (L4/L7)** with
      `cumFideAgit m` (the other limb of P4p72 — distinct, neither is
      the other's negation, no register tie), `bonumTimoreMaliAgit m`
      (P4p63 — distinct), `creditFecisseLiberoDecreto` (P3 relation —
      distinct) and `Homo m`/`exDuctuRationisAgit m` (the free-man
      homing). No `Dolus` element exists; *dolo malo* is folded into the
      name. **Disclosed (L7)**: *nunquam* is the theorem's negation
      `¬ doloMaloAgit m`, NOT a temporal operator; no modality (GAP-33
      family). Vocabulary, no constraint. Registry row ont4-doloMaloAgit.
      -/
  doloMaloAgit : Thing → Prop

  /-- `cumFideAgit m` : "`m` acts in good faith (*cum fide*)" — P4p72's
      *"sed semper cum fide agit"* (Elwes: "but always in good faith").
      UNARY. **Reconciled (L4/L7)** with `doloMaloAgit m` (the other limb
      of P4p72 — distinct field, NOT its negation, L8; the theorem
      asserts both `¬ doloMaloAgit m` and `cumFideAgit m`) and
      `bonumTimoreMaliAgit m` (distinct). No `Fides` element exists;
      *cum fide* is folded into the name. **Disclosed (L7)**: *semper*
      is asserted as the field, NOT a temporal operator (cf. P4p42's
      disclosure). Vocabulary, no constraint. Registry row
      ont4-cumFideAgit. -/
  cumFideAgit : Thing → Prop

  /-- `magisLiberInCivitateQuamInSolitudine m` : "`m` is more free in a
      state (where he lives by common decree) than in solitude (where he
      obeys himself alone)" — P4p73's *"Homo qui ratione ducitur magis
      in civitate ubi ex communi decreto vivit quam in solitudine ubi
      sibi soli obtemperat, liber est"* (Elwes: "The man, who is guided
      by reason, is more free in a State, where he lives under a general
      system of law, than in solitude, where he is independent").
      UNARY. **Reconciled (L4/L8)** with `Homo m` and
      `exDuctuRationisAgit m` (the free-man homing of the subject
      *Homo qui ratione ducitur* — the conclusion's comparative freedom
      is a SEPARATE predicate, NOT identified with `exDuctuRationisAgit`),
      `Virtus h` (D8 — distinct) and `naturaConvenit`/`communeHabetCumNatura`
      (distinct; no `Civitas`/`Solitudo` element exists). **Disclosed
      (L7/L11)**: the two *ubi* clauses (living by common decree / obeying
      oneself alone) are the descriptions of the two relata and are
      folded into the doc/name (the field carries the comparative
      freedom); *magis* has no degree measure (GAP-47 family); no
      political-community relation exists. Vocabulary, no constraint.
      Registry row ont4-magisLiberInCivitateQuamInSolitudine. -/
  magisLiberInCivitateQuamInSolitudine : Thing → Prop

open EthicaWorld Pars2World Pars3World Pars4World

variable {Thing : Type u} [Pars4World Thing]

/-! ## Pars IV, Definitiones I–VIII -/

/-- **Pars IV, Definition I — *Bonum* (good).** *"Per bonum id
    intelligam quod certo scimus nobis esse utile."* (Elwes: "By good I
    mean that which we certainly know to be useful to us").

    Thin def over the field `certoScimusUtile` (the `Admiratio` /
    `Laetitia` precedent: the definition's whole differentia is the
    primitive's reading; the Preface's relative-exemplar reading is
    quoted in the header and at the field). No `Perfectio` conjunct is
    added: the Preface's *"homo perfectiores aut imperfectiores dicemus
    quatenus ad hoc idem exemplar magis aut minus accedunt"* is its own
    complement and is not part of Definition I's sentence. Registry row
    4d1. -/
def Bonum (x : Thing) : Prop :=
  certoScimusUtile x

/-- **Pars IV, Definition II — *Malum* (evil).** *"Per malum autem id
    quod certo scimus impedire quominus boni alicujus simus compotes."*
    (Elwes: "By evil I mean that which we certainly know to be a
    hindrance to us in the attainment of any good"). The text's own
    note *"De his præcedentem vide præfationem sub finem"* points back
    to the Preface's good/evil relativity (quoted in the header).

    `MalumIV` is a separate def over the field
    `certoScimusImpedireQuominusBonumCompotes`; **not** identified with
    Pars III's `Malum` (affect def. XVIII) — L4/L8 reconciliation at
    that field and row 4d2. **Disclosed**: the *boni alicujus*
    ("some good") quantification, the *nobis* ("to us") and the
    subjunctive *simus* are carried only by the prose gloss — no
    quantification over goods and no first-person or exemplar
    (`exemplar humanæ naturæ`) relation is wired in. Registry row 4d2. -/
def MalumIV (x : Thing) : Prop :=
  certoScimusImpedireQuominusBonumCompotes x

/-- **Pars IV, Definition III — *Contingens* (contingent).** *"Res
    singulares voco contingentes quatenus dum ad earum solam essentiam
    attendimus, nihil invenimus quod earum existentiam necessario ponat
    vel quod ipsam necessario secludat."* (Elwes: "Particular things I
    call contingent in so far as, while regarding their essence only,
    we find nothing therein, which necessarily asserts their existence
    or excludes it").

    The definition's structure: `ResSingularis x` (the genus) and, for
    nothing belonging to `x`'s essence (`pertinetEssentiae y x`, Pars II
    D2), does it necessarily posit or necessarily exclude `x`'s
    existence. The Latin's *vel* is the disjunction inside the negation
    — "nothing that posits OR excludes" → the two negated existentials
    (L7). The *dum ad earum solam essentiam attendimus* clause is
    carried by the `pertinetEssentiae` restriction (the register has no
    separate "attending to essence" predicate). **Disclosed (epistemic)**:
    the *invenimus* ("we find") is Definition III's own epistemic
    qualification — *quatenus dum ad earum solam essentiam attendimus,
    nihil invenimus* is what WE find while attending to the essence
    alone, not a claim that nothing in the thing could posit or exclude
    its existence; the clause is carried by the `pertinetEssentiae`
    restriction and the field names, with no finding/cognition relation
    wired in (the modal *necessario* loss is disclosed at the field,
    GAP-33 family). The text's cross-ref in Definition IV to 1p33s is
    recorded at row 4d4. Registry row 4d3.

    **Reconciled (L4) with the modal `Contingens`** (`Ethica.Pars1.Modal.Contingens`, row ont-Contingens): same Latin term, distinct layers and namespaces — this is P4 Definition III's essential non-necessity predicate over `Pars4World`; the modal predicate quantifies over worlds; no register statement ties them. Registry row 4d3. -/
def Contingens (x : Thing) : Prop :=
  ResSingularis x ∧
    ¬ (∃ y : Thing, pertinetEssentiae y x ∧ necessarioPonitExistentiam y x) ∧
    ¬ (∃ z : Thing, pertinetEssentiae z x ∧ necessarioSecluditExistentiam z x)

/-- **Pars IV, Definition IV — *Possibile* (possible).** *"Easdem res
    singulares voco possibiles quatenus dum ad causas ex quibus produci
    debent, attendimus, nescimus an ipsæ determinatæ sint ad easdem
    producendum."* (Elwes: "Particular things I call possible in so far
    as, while regarding the causes whereby they must be produced, we
    know not, whether such causes be determined for producing them").
    The definition's own note cross-refers the earlier part: *"In
    scholio I propositionis 33 partis I inter possibile et contingens
    nullam feci differentiam quia ibi non opus erat hæc accurate
    distinguere."* — recorded at row 4d4 (the cross-reference is the
    the text's, and `1p33s1` is the earlier scholium's row).

    The definition's structure: `ResSingularis x`, and for every cause
    `c`, we do not know whether `c` is determined to produce `x`
    (`nescimusAnCausaDeterminata c x`). The negation is **EPISTEMIC**,
    as in the Latin: *nescimus an ipsæ determinatæ sint* — "we do NOT
    KNOW whether the causes are determined", not "the causes are NOT
    determined"; a `¬ ∃ c, causaDeterminataAdProduci c x` reading would
    turn our ignorance into an ontic non-determination. The *dum ad
    causas ex quibus produci debent, attendimus* clause is carried by
    the epistemic field's name and reading (see
    `nescimusAnCausaDeterminata`); the ontic content the ignorance is
    about is `causaDeterminataAdProduci`. **Disclosed**: no epistemic
    operator or cognition relation exists at this layer — the ignorance
    is a vocabulary predicate, not a modality over propositions. The
    *easdem res singulares* ties it to Definition III's `ResSingularis`;
    the two defs are kept distinct (no register statement relates
    `Contingens` and `Possibile`, because 1p33s draws no distinction
    there). Registry row 4d4. -/
def Possibile (x : Thing) : Prop :=
  ResSingularis x ∧ ∀ c : Thing, nescimusAnCausaDeterminata c x

/-- **Pars IV, Definition V — *Contrarii affectus* (conflicting
    emotions).** *"Per contrarios affectus in sequentibus intelligam
    eos qui hominem diversum trahunt quamvis ejusdem sint generis ut
    luxuries et avaritia quæ amoris sunt species nec natura sed per
    accidens sunt contrarii."* (Elwes: "By conflicting emotions I mean
    those which draw a man in different directions, though they are of
    the same kind, such as luxury and avarice, which are both species
    of love, and are contraries, not by nature, but by accident").

    A genus-and-differentia def over existing `Affectus` (Pars II A3''
    vocabulary) plus the two new fields `diversumTrahunt` and
    `ejusdemGeneris`: both are affects, they draw in different
    directions, and they are of the same genus. **Disclosed, not
    encoded**: *"nec natura sed per accidens sunt contrarii"* — the
    register has no nature-contrariety vs accidental-contrariety
    distinction, and the examples (*luxuries et avaritia*, both species
    of love — Pars III's `Luxuria` / `Avaritia` defs, rows 3ad45/3ad47)
    are quoted, not turned into conjuncts; no `¬ natura` conjunct is
    added (L7: the Latin *nec natura sed per accidens* is a contrast
    about the contrariety's status, not a negation of an existing
    field). Registry row 4d5. -/
def ContrariiAffectus (a b : Thing) : Prop :=
  Affectus a ∧ Affectus b ∧ diversumTrahunt a b ∧ ejusdemGeneris a b

/-- **Pars IV, Definition VII — *Finis* (end).** *"Per finem cujus causa
    aliquid facimus, appetitum intelligo."* (Elwes: "By an end, for the
    sake of which we do something, I mean a desire"). Thin def over the
    existing Pars III `Cupiditas` (affect def. I, row 3ad1): the text's
    *appetitus* is folded into `Cupiditas` by the register's own D1
    EXPLICATIO anchor (*"inter appetitum et cupiditatem nulla est
    differentia"*, 3p9s; quoted in rows `4d7` and `4p19`, while the
    `Cupiditas` row `ont3-cupit` cites affect def. XXXIII, not this
    quote).
    A pure def over existing vocabulary — no new field. Registry row
    4d7. -/
def Finis (x : Thing) : Prop :=
  Cupiditas x

/-- **Pars IV, Definition VIII — *Virtus seu potentia* (virtue/power).**
    *"Per virtutem et potentiam idem intelligo hoc est (per
    propositionem 7 partis III) virtus quatenus ad hominem refertur,
    est ipsa hominis essentia seu natura quatenus potestatem habet
    quædam efficiendi quæ per solas ipsius naturæ leges possunt
    intelligi."* (Elwes: "By virtue (*virtus*) and power I mean the same
    thing ; that is (III. vii), virtue, in so far as it is referred to
    man, is a man's nature or essence, in so far as it has the power of
    effecting what can only be understood by the laws of that nature").

    `Virtus h` : `h` is a man (`Homo h`), and his actual essence `e`
    (`estActualisEssentia e h`, P3p7's field — the text's own *per
    propositionem 7 partis III*) has the power to effect what can be
    understood through its own nature's laws alone
    (`potestasEfficiendiPerLegesSuaeNaturae e`). The *virtutem et
    potentiam idem intelligo* is carried by the single def name/doc:
    no separate `Potentia` field is created, so the text's identification
    is not a field-equation committed elsewhere (L8). Registry row 4d8.
    -/
def Virtus (h : Thing) : Prop :=
  Homo h ∧ ∃ e : Thing, estActualisEssentia e h ∧
    potestasEfficiendiPerLegesSuaeNaturae e

/-! ## Pars IV, Axioma — the stated axiom of the part, as a class -/

/-- Pars IV's stated AXIOMA, as a typeclass field (the `Pars1Axioms` /
    `Pars2Axioms` pattern: a `Prop` class over the vocabulary world, not
    extending it, because a `Prop` cannot carry `Type`-valued parent
    fields). It is *Spinoza's own stated axiom* at the AXIOMA marker of
    Part IV — a stated axiom, not a Section III commitment, so no
    `auxiliary_axioms.md` entry is owed; it is registered as row `4a1`
    with exact Latin/Elwes anchors.

    **LA**: *"Nulla res singularis in rerum natura datur qua potentior
    et fortior non detur alia. Sed quacunque data datur alia potentior a
    qua illa data potest destrui."*
    **EN (Elwes)**: "There is no individual thing in nature, than which
    there is not another more powerful and strong. Whatsoever thing be
    given, there is something stronger whereby it can be destroyed."

    Encoding: for every singular thing `x`, there is a singular thing
    `y` OTHER than `x` (`y ≠ x`, the Latin *alia*), more powerful and
    stronger (`potentior y x`, which folds *et fortior*), by which `x`
    can be destroyed (`destruit y x`, the existing Pars III field for
    P3p4). The two sentences are encoded as one field: the second (with
    the destroy-clause) is the stronger complete form of the first
    (which omits the destroy-clause); the first sentence's universal is
    the same `∀ x, ResSingularis x → ∃ y, ...` without the `destruit`
    conjunct, so it is carried by this field rather than duplicated as
    a redundant limb. **Disclosed (domain restriction)**: the Latin's
    FIRST sentence is restricted to *res singularis* (*"Nulla res
    singularis in rerum natura datur…"*), which is what this field
    encodes; the SECOND sentence is UNRESTRICTED — *"Sed quacunque
    data datur alia potentior a qua illa data potest destrui"*
    ("whatsoever thing be given…") — whereas the Lean field quantifies
    only over `ResSingularis x` and also requires `ResSingularis y`.
    The wider domain of the second sentence is not encoded; the *quacunque
    data* restriction is disclosed here and at row `4a1` / GAP-57. No order axioms are committed on `potentior`
    (neither irreflexivity nor transitivity is stated — the text
    nowhere states them, and the axiom alone constrains the relation).
    Registry row `4a1`. -/
class Pars4Axioms (Thing : Type u) [Pars4World Thing] : Prop where
  /-- P4 Axiom: no singular thing is the most powerful; given any
      singular thing there is another, more powerful, which can destroy
      it. Domain disclosed: the field quantifies over `ResSingularis`
      (the Latin's *quacunque data* of the second sentence is
      unrestricted and is not encoded). -/
  ax41_nullaResSingularisPotentissima :
    ∀ x : Thing, ResSingularis x →
      ∃ y : Thing, ResSingularis y ∧ y ≠ x ∧ potentior y x ∧ destruit y x

end Ethica.Pars4

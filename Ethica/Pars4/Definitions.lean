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
      Registry row ont4-ideaFalsa. -/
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
    recorded at row 4d4. Registry row 4d3. -/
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
    differentia"*, 3p9s; recorded at `Cupiditas` and row `ont3-cupit`).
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

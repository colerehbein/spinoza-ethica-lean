/-
  Spinoza, *Ethica Ordine Geometrico Demonstrata*
  Pars IV — De servitute humana
  Propositions P4p1–P4p6 (the opening of Part IV)

  Sources: texts/ethica4_la.txt (Latin Library, public domain);
  texts/en_part4_elwes.txt (Elwes 1883, public domain). Citation
  discipline as in Pars I–III: exact quotes from those files only.

  Pricing discipline (docs/TRANSPARENCY.md): every step the committed
  register cannot derive travels as a NAMED §5 hypothesis on the
  consuming theorem, carries its GAP id (GAP-57), and is repeated at
  its registry row. The only Section III-style commitment of the
  opening is the STATED axiom of the part (`Pars4Axioms`,
  `ax41_nullaResSingularisPotentissima`, row 4a1 — a stated axiom, not
  an auxiliary commitment); the vocabulary is `Pars4World` vocabulary
  (D33, the D18 / 2p49 pattern).

  Derived-vs-priced at a glance:
    P4p1 — priced (reductio on one bridge); cites 2p35/2p33/2p32/3p4
           (2p33/2p35 are not mechanised; 2p32 is mechanised as
           `prop_232_omnesIdeaeVerae` but the theorem states `Vera t`
           directly rather than re-deriving it here — disclosed).
    P4p2 — priced; consumes the D2 definition `Patitur` (unfolded:
           `Patitur m` is `∃ e, CausaInadaequata m e`).
    P4p3 — DERIVED from the axiom: consumes
           `Pars4Axioms.ax41_nullaResSingularisPotentissima` and two
           bridges.
    P4p4 — CONSUMES `prop_43_visHominisLimitata` (real call) plus two
           bridges.
    P4p5 — priced (two independent bridges, one per limb); bridges
           carry 3d1/3d2/3p7/2p16.
    P4p6 — CONSUMES `prop_45_visPassionisExCausaExterna` and
           `prop_43_visHominisLimitata` (both real calls) plus two
           bridges.
-/

import Ethica.Pars4.Definitions

namespace Ethica.Pars4

open Ethica.Pars1 Ethica.Pars2 Ethica.Pars3 EthicaWorld Pars2World Pars3World Pars4World

universe u

variable {Thing : Type u} [Pars4World Thing]

/-- **Prop. IV.1** — no positive quality possessed by a false idea is
    removed by the presence of what is true, in virtue of its being
    true (registry row 4p1).

    LA: *Nihil quod idea falsa positivum habet, tollitur præsentia veri
    quatenus verum.*
    EN (Elwes): "No positive quality possessed by a false idea is
    removed by the presence of what is true, in virtue of its being
    true."

    Demonstratio (quoted, close): *Falsitas in sola privatione
    cognitionis quam ideæ inadæquatæ involvunt, consistit (per
    propositionem 35 partis II) nec ipsæ aliquid habent positivum
    propter quod falsæ dicuntur (per propositionem 33 partis II) sed
    contra quatenus ad Deum referuntur, veræ sunt (per propositionem 32
    partis II). Si igitur id quod idea falsa positivum habet præsentia
    veri quatenus verum est, tolleretur, tolleretur ergo idea vera a se
    ipsa, quod (per propositionem 4 partis III) est absurdum. Ergo nihil
    quod idea etc. Q.E.D.*

    Mechanisation — **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)**: one named §5 reductio (`habsurdum`)
    applied by contradiction; the proof is that single bridge
    application and the conclusion is the negation of the assumption,
    with no derived intermediate. The demonstratio is a reductio, and
    the theorem is that reductio with the one §5 bridge `habsurdum`
    carrying its chain
    (2p35 falsity as privation of knowledge in inadequate ideas; 2p33
    false ideas have nothing positive on account of which they are
    called false; 2p32 referred to God they are true; P3p4 nothing is
    destroyed by itself — the Latin text's *"per propositionem 4
    partis III"*; Elwes's cross-reference in this passage reads
    *IV. iii* — recorded, the Latin is what is followed). The proof
    applies `habsurdum` to the assumed removal `tolliturPraesentiaVeri
    p t`, producing `False`; the conclusion is the negation of the
    assumption, not a hypothesis repeated. **Not carried (disclosed)**:
    the *quatenus verum* respect (no respect parameter; the field
    reads the true idea's presence as true); 2p32 is mechanised as
    `prop_232_omnesIdeaeVerae` but is NOT called here — the proof
    takes `Vera t` as an explicit premise rather than re-running the
    2p32 machinery (L5: no CONSUMED claim), and 2p33/2p35 are not
    mechanised, so their two steps live inside `habsurdum` (GAP-57).
    Scholium 4p1n (the sun-at-two-hundred-paces / imagination-not-error
    passage) is deferred. Registry row 4p1. -/
theorem prop_41_falsaeIdeaePositivum
    (i t p : Thing) (hfalsa : ideaFalsa i) (hvera : Vera t)
    (hpos : positivumIdeae i p)
    (habsurdum : ∀ (i' t' p' : Thing), ideaFalsa i' → Vera t' →
      positivumIdeae i' p' → tolliturPraesentiaVeri p' t' → False) :
    ¬ tolliturPraesentiaVeri p t :=
  fun ht => habsurdum i t p hfalsa hvera hpos ht

/-- **Prop. IV.2** — we are only passive in so far as we are a part of
    Nature, which cannot be conceived by itself without other parts
    (registry row 4p2).

    LA: *Nos eatenus patimur quatenus Naturæ sumus pars quæ per se
    absque aliis non potest concipi.*
    EN (Elwes): "We are only passive, in so far as we are a part of
    Nature, which cannot be conceived by itself without other parts."

    Demonstratio (whole): *Nos tum pati dicimur cum aliquid in nobis
    oritur cujus non nisi partialis sumus causa (per definitionem 2
    partis III) hoc est (per definitionem 1 partis III) aliquid quod ex
    solis legibus nostræ naturæ deduci nequit. Patimur igitur quatenus
    Naturæ sumus pars quæ per se absque aliis nequit concipi. Q.E.D.*

    Mechanisation — **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)**: each conjunct is one instantiation of its
    own §5 bridge (`hparsNaturae`, `habsqueAliis`) on the partial-cause
    witness obtained by unfolding `Patitur m`. `Patitur m` is D2 of
    Pars III (`∃ e,
    CausaInadaequata m e`) — the proof UNFOLDS it and obtains the
    partial cause `e`, so the D2/D1 definitions are genuinely
    consumed. The demonstration's *"hoc est"* — partial cause / not
    deducible from the laws of our nature alone = part of Nature that
    cannot be conceived by itself apart from others — is priced as TWO
    independent §5 bridges, one per conjunct (`hparsNaturae`,
    `habsqueAliis`), each taking the D1 content `CausaInadaequata m' e'`
    as antecedent; the conclusion conjoins them (the *eatenus …
    quatenus* is read in the direction the demonstratio derives, from
    `Patitur` to the part-of-Nature clause; the converse is not argued
    in the text and is not claimed). **Not carried (disclosed)**: the
    *quatenus* scope/respect (GAP-18(b)'s family); the
    *deduci ex solis legibus* relation is not a field (the bridge takes
    `CausaInadaequata` as its encoded form, per D1). No scholium or
    corollary at P4p2 (verified). Registry row 4p2. -/
theorem prop_42_patimurQuatenusNaturaePars
    (m : Thing) (hpat : Patitur m)
    (hparsNaturae : ∀ (m' e' : Thing), CausaInadaequata m' e' →
      parsNaturae m')
    (habsqueAliis : ∀ (m' e' : Thing), CausaInadaequata m' e' →
      absqueAliisConcipiNonPotest m') :
    parsNaturae m ∧ absqueAliisConcipiNonPotest m := by
  obtain ⟨e, he⟩ := hpat
  exact ⟨hparsNaturae m e he, habsqueAliis m e he⟩

section prop_43
variable [Pars4Axioms Thing]

/-- **Prop. IV.3** — the force whereby a man persists in existing is
    limited, and is infinitely surpassed by the power of external
    causes (registry row 4p3).

    LA: *Vis qua homo in existendo perseverat, limitata est et a
    potentia causarum externarum infinite superatur.*
    EN (Elwes): "The force whereby a man persists in existing is
    limited, and is infinitely surpassed by the power of external
    causes."

    Demonstratio (whole): *Patet ex axiomate hujus. Nam dato homine
    datur aliquid aliud, puta A potentius et dato A datur deinde aliud,
    puta B ipso A potentius et hoc in infinitum ac proinde potentia
    hominis potentia alterius rei definitur et a potentia causarum
    externarum infinite superatur. Q.E.D.*

    Mechanisation — **DERIVED, consuming the stated AXIOMA** (row 4a1):
    `hres : ResSingularis h` and the axiom give a singular `y` other
    than `h`, more powerful (`potentior y h`) and destroying `h`
    (`destruit y h`). Two §5 bridges then carry the demonstratio's two
    claims at that witness: `hlimit` (the axiom's more-powerful other
    limits the man's persistence-force) and `hsuper` (the same witness
    infinitely surpasses it — the *et hoc in infinitum* ascent is not a
    field or sequence; the infinite is carried by
    `infiniteSuperaturPotentiaExternorum`'s name, disclosed). The
    proof genuinely uses the axiom's `y` (not a conclusion-shaped
    hypothesis) and builds both conjuncts from it. *Vis qua homo in
    existendo perseverat* is read as the Pars III `conatus` relation
    (`conatus f h`, P3p6–P3p8's own persistence-force vocabulary; no
    new `vis` field — disclosed, the `potentia`-reconciliation is at
    rows 4d8/ont4-potentior). **Not carried (disclosed)**: the infinite
    chain A, B, … is not encoded (no sequence/limit; GAP-8a/47's
    family); *potentia causarum externarum* as a plurality of external
    causes is carried by the one axiom-witness `y` (the axiom's *alia*
    supplies a different singular thing, not a typed external-cause
    relation). No scholium or corollary at P4p3 (verified). Registry
    row 4p3. -/
theorem prop_43_visHominisLimitata
    (h f : Thing) (hh : Homo h) (hf : conatus f h) (hres : ResSingularis h)
    (hlimit : ∀ (h' f' y' : Thing), Homo h' → conatus f' h' →
      ResSingularis y' → potentior y' h' → limitataPotentia f')
    (hsuper : ∀ (h' f' y' : Thing), Homo h' → conatus f' h' →
      ResSingularis y' → potentior y' h' → destruit y' h' →
      infiniteSuperaturPotentiaExternorum f') :
    limitataPotentia f ∧ infiniteSuperaturPotentiaExternorum f := by
  obtain ⟨y, hyres, _, hypot, hdest⟩ :=
    Pars4Axioms.ax41_nullaResSingularisPotentissima h hres
  exact ⟨hlimit h f y hh hf hyres hypot,
         hsuper h f y hh hf hyres hypot hdest⟩

/-- **Prop. IV.4** — it is impossible that a man should not be a part
    of Nature, or that he should be capable of undergoing no changes
    save such as can be understood through his nature only as their
    adequate cause (registry row 4p4).

    LA: *Fieri non potest ut homo non sit Naturæ pars et ut nullas
    possit pati mutationes nisi quæ per solam suam naturam possint
    intelligi quarumque adæquata sit causa.*
    EN (Elwes): "It is impossible, that man should not be a part of
    Nature, or that he should be capable of undergoing no changes, save
    such as can be understood through his nature only as their adequate
    cause."

    Demonstratio (quoted, close): *Potentia qua res singulares et
    consequenter homo suum esse conservat, est ipsa Dei sive Naturæ
    potentia (per corollarium propositionis 24 partis I) non quatenus
    infinita est sed quatenus per humanam actualem essentiam explicari
    potest (per propositionem 7 partis III). Potentia itaque hominis
    quatenus per ipsius actualem essentiam explicatur, pars est infinitæ
    Dei seu Naturæ potentiæ hoc est (per propositionem 34 partis I)
    essentiæ, quod erat primum. Deinde si fieri posset ut homo nullas
    posset pati mutationes nisi quæ per solam ipsius hominis naturam
    possint intelligi, sequeretur (per propositiones 4 et 6 partis III)
    ut non posset perire sed ut semper necessario existeret … At primum
    (per propositionem præcedentem cujus demonstratio universalis est et
    ad omnes res singulares applicari potest) est absurdum … Fieri
    itaque nequit ut homo nullas alias patiatur mutationes nisi quarum
    ipse adæquata sit causa. Q.E.D.*

    Mechanisation — the demonstratio's two results, conjoined (the
    Latin's *non potest ut … et …* read as the two things the
    demonstration establishes, `parsNaturae h` and the denial of
    "only adequate-cause changes"; this avoids a vacuous second limb —
    L2 — by stating both, and each limb has its own work to do):
    - the first limb `parsNaturae h` comes from the §5 bridge `hpars`
      (1p24c / 3p7 / 1p34: man's power is a part of the infinite power
      of God or Nature — the *"quod erat primum"*);
    - the second limb is a reductio: assuming `honly` (every change
      undergone is intelligible through `h`'s nature alone and has `h`
      as adequate cause), the §5 bridge `hcontradictio` carries the
      demonstratio's second reductio (3p4/3p6 + 1p16 + 1p21) and
      refutes `honly`. Before that it **CONSUMES
      `prop_43_visHominisLimitata`** (real call: *"per propositionem
      præcedentem"*) and takes BOTH of its limbs — `limitataPotentia f`
      and `infiniteSuperaturPotentiaExternorum f` — into `hcontradictio`
      (the text cites P4p3 whole; no premise is inert, L3) — the
      finitude the impossible immutability would contradict.
    **Not carried (disclosed)**: the *per solam suam naturam intelligi*
    relation is the field `intelligiturPerSolamNaturam`; the
    *mutatio* vocabulary is `mutationemPatitur`; *homo non sit Naturæ
    pars* is not encoded as a negative field but as the positive
    `parsNaturae` result (the text's *non potest ut* is the denial of
    the attempt, and the demonstration establishes the positive);
    *"Dei seu Naturæ potentia"* and the 1p16/1p21 route are priced in
    the two bridges. Corollary 4p4c (man necessarily always subject to
    passions, follows the common order of Nature) is deferred — row
    4p4c. Registry row 4p4. -/
theorem prop_44_homoParsNaturae
    (h f : Thing) (hh : Homo h) (hf : conatus f h) (hres : ResSingularis h)
    (hpars : ∀ h' : Thing, Homo h' → parsNaturae h')
    (hlimit : ∀ (h' f' y' : Thing), Homo h' → conatus f' h' →
      ResSingularis y' → potentior y' h' → limitataPotentia f')
    (hsuper : ∀ (h' f' y' : Thing), Homo h' → conatus f' h' →
      ResSingularis y' → potentior y' h' → destruit y' h' →
      infiniteSuperaturPotentiaExternorum f')
    (hcontradictio : ∀ (h' f' : Thing), Homo h' → conatus f' h' →
      parsNaturae h' → limitataPotentia f' → infiniteSuperaturPotentiaExternorum f' →
      (∀ m' : Thing, mutationemPatitur h' m' →
        (intelligiturPerSolamNaturam m' h' ∧ CausaAdequata h' m')) →
      False) :
    parsNaturae h ∧
      ¬ (∀ m' : Thing, mutationemPatitur h m' →
        (intelligiturPerSolamNaturam m' h ∧ CausaAdequata h m')) := by
  obtain ⟨hlim, hsup⟩ :=
    prop_43_visHominisLimitata h f hh hf hres hlimit hsuper
  have hparsH : parsNaturae h := hpars h hh
  refine ⟨hparsH, ?_⟩
  intro honly
  exact hcontradictio h f hh hf hparsH hlim hsup honly

end prop_43

/-- **Prop. IV.5** — the power and increase of every passion, and its
    persistence in existing, are not defined by the power whereby we
    ourselves endeavour to persist in existing, but by the power of an
    external cause compared with our own (registry row 4p5).

    LA: *Vis et incrementum cujuscunque passionis ejusque in existendo
    perseverantia non definitur potentia qua nos in existendo
    perseverare conamur sed causæ externæ potentia cum nostra
    comparata.*
    EN (Elwes): "The power and increase of every passion, and its
    persistence in existing are not defined by the power, whereby we
    ourselves endeavour to persist in existing, but by the power of an
    external cause compared with our own."

    Demonstratio (whole): *Passionis essentia non potest per solam
    nostram essentiam explicari (per definitiones 1 et 2 partis III)
    hoc est (per propositionem 7 partis III) passionis potentia definiri
    nequit potentia qua in nostro esse perseverare conamur sed (ut
    propositione 16 partis II ostensum est) definiri necessario debet
    potentia causæ externæ cum nostra comparata. Q.E.D.*

    Mechanisation: **PACKAGING (near-trivial, labelled as such per
    TRANSPARENCY rule 8)** — the conclusion conjoins the two limbs,
    each supplied by an independent §5 bridge (`hnostra` for the *non
    definitur … sed* negation, carrying 3d1/3d2 passion-not-from-own-
    essence plus 3p7; `hexterna` for the *sed … definitur* positive
    limb, carrying 2p16's external-cause comparison). The `sed` is the
    conjunction of the negated first definer and the asserted second
    (L7); no `∨` is introduced. The *vis et incrementum … ejusque in
    existendo perseverantia* is the passion's own power/increase/persistence
    — represented by the two `definitur*` fields on the passion `p`
    (no separate measure; the degrees and the *cum nostra comparata*
    comparison are carried by the field names, disclosed at rows
    ont4-definiturPotentiaNostra / ont4-definiturPotentiaCausaeExternae).
    `Passio m p` is D3's EXPLICATIO def; `conatus f m` is the
    *potentia qua nos in existendo perseverare conamur* (P3p6–P3p7);
    `causaExternaAffectus x p` is the external cause (P3 affect defs
    VI/VII, P3p22). **Not carried (disclosed)**: the measure of *vis
    et incrementum* (GAP-46/47); the *nostra* comparison. No scholium
    or corollary at P4p5 (verified). Registry row 4p5. -/
theorem prop_45_visPassionisExCausaExterna
    (m p x f : Thing) (hpass : Passio m p) (hcon : conatus f m)
    (hce : causaExternaAffectus x p)
    (hnostra : ∀ (m' p' f' : Thing), Passio m' p' → conatus f' m' →
      ¬ definiturPotentiaNostra p' f')
    (hexterna : ∀ (m' p' x' : Thing), Passio m' p' →
      causaExternaAffectus x' p' →
      definiturPotentiaCausaeExternae p' x') :
    ¬ definiturPotentiaNostra p f ∧ definiturPotentiaCausaeExternae p x :=
  ⟨hnostra m p f hpass hcon, hexterna m p x hpass hce⟩

section prop_46
variable [Pars4Axioms Thing]

/-- **Prop. IV.6** — the force of any passion or emotion can overcome
    the rest of a man's activities or power, so that the emotion
    becomes obstinately fixed to him (registry row 4p6).

    LA: *Vis alicujus passionis seu affectus reliquas hominis actiones
    seu potentiam superare potest ita ut affectus pertinaciter homini
    adhæreat.*
    EN (Elwes): "The force of any passion or emotion can overcome the
    rest of a man's activities or power, so that the emotion becomes
    obstinately fixed to him."

    Demonstratio (whole): *Vis et incrementum cujuscunque passionis
    ejusque in existendo perseverantia definitur potentia causæ externæ
    cum nostra comparata (per propositionem præcedentem) adeoque (per
    propositionem 3 hujus) hominis potentiam superare potest etc. Q.E.D.*

    Mechanisation — **CONSUMES `prop_45_visPassionisExCausaExterna`
    and `prop_43_visHominisLimitata`** (both real calls, *"per
    propositionem præcedentem"* and *"per propositionem 3 hujus"*):
    - `prop_45` supplies BOTH limbs — `¬ definiturPotentiaNostra p f`
      and `definiturPotentiaCausaeExternae p x` — passed in full to
      `hsuperat` (so `hnostra` is genuinely used, L3);
    - `prop_43` supplies BOTH limbs — `limitataPotentia f` and
      `infiniteSuperaturPotentiaExternorum f` (from the stated AXIOMA
      via `hlimit` / `hsuper`) — passed in full to `hsuperat` (so
      `hlimit` is genuinely used, L3);
    - the §5 bridge `hsuperat` carries the demonstratio's *"adeoque …
      superare potest"* step at those two facts, yielding
      `superatReliquasActiones p m`; the §5 bridge `hadhaeret` carries
      the *"ita ut … pertinaciter … adhæreat"* consequence, yielding
      `adhaeretPertinaciter p m`.
    Both limbs of the conclusion are produced from the two consumed
    theorems and the two bridges — no premise is inert (L3).
    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule
    8)**: the second limb is one instantiation of `hadhaeret` on the
    first; the content is the composition of the two consumed
    propositions' results. The Latin's *seu* pairs *passionis seu
    affectus* (`Passio m p` entails `Affectus p`) and *actiones seu
    potentiam* (folded into `superatReliquasActiones`'s name); *potest*
    is carried by the field's reading (no modal operator at this layer,
    GAP-33 family). **Not carried (disclosed)**: the measure/degree of
    the force; *reliquas hominis actiones* as a quantified rest-set.
    Corollary 4p6c (an emotion referred to the mind can only be
    controlled/destroyed by an idea of a contrary and stronger bodily
    modification) is deferred — row 4p6c. Registry row 4p6. -/
theorem prop_46_affectusPertinaciterAdhaeret
    (m p x f : Thing) (hh : Homo m) (hpass : Passio m p) (hcon : conatus f m)
    (hce : causaExternaAffectus x p) (hres : ResSingularis m)
    (hnostra : ∀ (m' p' f' : Thing), Passio m' p' → conatus f' m' →
      ¬ definiturPotentiaNostra p' f')
    (hexterna : ∀ (m' p' x' : Thing), Passio m' p' →
      causaExternaAffectus x' p' →
      definiturPotentiaCausaeExternae p' x')
    (hlimit : ∀ (h' f' y' : Thing), Homo h' → conatus f' h' →
      ResSingularis y' → potentior y' h' → limitataPotentia f')
    (hsuper : ∀ (h' f' y' : Thing), Homo h' → conatus f' h' →
      ResSingularis y' → potentior y' h' → destruit y' h' →
      infiniteSuperaturPotentiaExternorum f')
    (hsuperat : ∀ (m' p' x' f' : Thing), Passio m' p' → conatus f' m' →
      causaExternaAffectus x' p' → ¬ definiturPotentiaNostra p' f' →
      definiturPotentiaCausaeExternae p' x' → limitataPotentia f' →
      infiniteSuperaturPotentiaExternorum f' → superatReliquasActiones p' m')
    (hadhaeret : ∀ (m' p' : Thing), Passio m' p' →
      superatReliquasActiones p' m' → adhaeretPertinaciter p' m') :
    superatReliquasActiones p m ∧ adhaeretPertinaciter p m := by
  have h45 := prop_45_visPassionisExCausaExterna m p x f hpass hcon hce
    hnostra hexterna
  obtain ⟨hdefNostra, hdefExt⟩ := h45
  obtain ⟨hlim, hsup⟩ :=
    prop_43_visHominisLimitata m f hh hcon hres hlimit hsuper
  have hsupAt : superatReliquasActiones p m :=
    hsuperat m p x f hpass hcon hce hdefNostra hdefExt hlim hsup
  exact ⟨hsupAt, hadhaeret m p hpass hsupAt⟩

end prop_46

end Ethica.Pars4

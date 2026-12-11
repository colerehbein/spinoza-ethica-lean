/-
  Spinoza, *Ethica* Pars II — Propositiones I–VI (P2p1–P2p6).

  The first six propositions of Pars II, encoded over the composition
  hub (`Ethica/Pars2/Composition.lean`, DECISIONS D10): every theorem
  takes `[Pars2CausalWorld Thing]` and consumes Pars II vocabulary
  (`Cogitatio`, `Extensio`, `Idea`, `ideaOf`) and — where the
  *demonstratio* cites Pars I machinery — Pars I theorems through the
  hub's single `EthicaWorld` path.

  Gap discipline (docs/TRANSPARENCY.md): every leap the *demonstratio*
  makes beyond the committed register is priced as an explicit §5
  hypothesis carrying its GAP id; the new gap is GAP-38
  (`docs/gaps.md`). Scholia are quoted-not-formalised per the 1p19n
  precedent (rows 2p1n / 2p3n). Exact Latin and Elwes citations are
  verified by the citation audit in `scripts/gen_coverage.py` against
  `texts/ethica2_la.txt` and `texts/en_part2_elwes.txt`.

  Proposition-by-proposition shape:
  - 2p1 / 2p2: the attribute-pairing (∃ a, Cogitatio a ∧ Attribute a
    (god hexists)) — the §5 pricing is the Def.-IV-of-Pars-I
    intellect-perception half (`hexpr` / `hext`; the Substance half is
    derived from `IsGod.1`); the demonstratio's P25c expressibility
    route is GAP-16 territory.
  - 2p3: ideas in God of everything that follows from the divine
    essence — priced by the idea-forming bridge `hideaform`
    (`caditIntellectumInfinitum x → ∃ i, Idea i ∧ ideaOf i x`), whose
    antecedent is provable (P15 + the A31 field), so the theorem
    delivers ideas of every thing; the essence half is not statable
    (essences are not Things — GAP-30's machinery note); the
    possibility/actuality step is inside the bridge (GAP-37's family).
  - 2p4: uniqueness of the divine idea — priced by the
    idea-individuation bridge `hideaObj` (GAP-34's family); the in-God
    halves are provable (P15) and stated alongside.
  - 2p5 / 2p6: the caused-by-God half of the "quatenus" causal
    attribution, delivered by consuming the P29 machinery
    (`prop_29_allDeterminedByDivineNature`) THROUGH the hub — the
    composition's first load-bearing test; the attribution half
    ("quatenus sub illo attributo / non sub alio") needs
    attribute-indexed causation (GAP-18(b) family + GAP-16) and is
    disclosed, not faked.
-/
import Ethica.Pars2.Composition
import Ethica.Pars1.Propositions2
import Ethica.Pars1.Propositions6

namespace Ethica.Pars2

open Ethica.Pars1
open EthicaWorld Pars2World Ethica.Pars1.CausalWorld

universe u

/-! ## The "sive" halves: God is a thinking / extended thing -/

section sive_defs
variable {Thing : Type u} [Pars2CausalWorld Thing]

/-- "Deus est res cogitans" (2p1's sive-half): some attribute of God is
    the thought attribute in the full Def.-IV-of-Pars-I sense.
    Definitional packaging of 2p1's conclusion over the hub — the
    attribute-pairing IS the res-cogitans reading, per the sive-read-as-
    id-est precedent (Pars I Def. I). Vocabulary, not an axiom. -/
def ResCogitans (hexists : ∃ g : Thing, IsGod g) : Prop :=
  ∃ a : Thing, Cogitatio a ∧ Attribute a (god hexists)

/-- "Deus est res extensa" (2p2's sive-half): same shape over
    `Extensio`. -/
def ResExtensa (hexists : ∃ g : Thing, IsGod g) : Prop :=
  ∃ a : Thing, Extensio a ∧ Attribute a (god hexists)

end sive_defs

section prop_21
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

omit [CausalAxioms Thing] in
/-- **Prop. II.1** — Thought is an attribute of God; sive, God is a
    thinking thing (registry row 2p1).

    LA: *Cogitatio attributum Dei est sive Deus est res cogitans.*
    EN (Elwes): "Thought is an attribute of God, or God is a thinking
    thing."

    Demonstratio (quoted): *Singulares cogitationes sive hæc et illa
    cogitatio modi sunt qui Dei naturam certo et determinato modo
    exprimunt (per corollarium propositionis 25 partis I). Competit
    ergo Deo (per definitionem 5 partis I) attributum cujus conceptum
    singulares omnes cogitationes involvunt … Est igitur cogitatio unum
    ex infinitis Dei attributis quod Dei æternam et infinitam essentiam
    exprimit (vide definitionem 6 partis I) sive Deus est res
    cogitans.*

    Mechanisation: the conclusion `∃ a, Cogitatio a ∧ Attribute a
    (god hexists)` — the thought attribute paired with God via Pars I
    Def. IV (`Attribute a s := Substance s ∧ intellectPerceivesAsEssence
    s a`). Proof shape: the §5 hypothesis supplies the
    intellect-perception half; the `Substance (god hexists)` half is
    derived from `IsGod.1` (`god_isGod`); the pairing is packaging.

    §5 hypothesis `hexpr` (GAP-38): the demonstratio's leap — from
    "singular thoughts are modes expressing God's nature in a certain
    and determinate way" (the P25c route) to "there belongs to God, per
    Def. V of Pars I, the attribute whose concept they involve" — needs
    the attribute-of-modes `hasAttribute` machinery (GAP-16's
    machinery note) and the commitment that the thought attribute is
    perceived by the intellect as constituting the divine essence. The
    hypothesis prices exactly that half; the pairing with `Substance`
    is derivable, so the theorem is not a restatement of its
    hypothesis.

    NOT carried (disclosed): the D6-of-Pars-I half of the
    demonstratio's conclusion — that thought *expresses God's eternal
    and infinite essence* ("quod Dei æternam et infinitam essentiam
    exprimit") — awaits the hasAttribute machinery to tie `Cogitatio a`
    to `expressesEternalEssence a`; quoted, not encoded. The scholium
    ("Patet etiam hæc propositio ex hoc quod nos possumus ens cogitans
    infinitum concipere …") is quoted-not-formalised — row 2p1n. -/

theorem prop_21_thoughtAttribute (hexists : ∃ g : Thing, IsGod g)
    (hexpr : ∃ a : Thing, Cogitatio a ∧
      intellectPerceivesAsEssence (god hexists) a) :
    ResCogitans hexists := by
  obtain ⟨a, hcog, hperc⟩ := hexpr
  exact ⟨a, hcog, (god_isGod hexists).1, hperc⟩

/-! ## Propositio II.1, Scholium — quoted, not formalised

  LA: *Patet etiam hæc propositio ex hoc quod nos possumus ens cogitans
  infinitum concipere. Nam quo plura ens cogitans potest cogitare, eo
  plus realitatis sive perfectionis idem continere concipimus; ergo ens
  quod infinita infinitis modis cogitare potest, est necessario virtute
  cogitandi infinitum. Cum itaque ad solam cogitationem attendendo Ens
  infinitum concipiamus, est necessario (per definitiones 4 et 6 partis
  I) cogitatio unum ex infinitis Dei attributis, ut volebamus.*

  The scholium's route is the *perfection-greater-implies-real* argument
  ("quo plura … eo plus realitatis sive perfectionis") — a
  reality-measure comparison over attributes, which is the 1p9
  territory (the counting/reality-measure family, decision row D5) plus
  the cardinality clause ("infinita infinitis modis", GAP-18). Neither
  machinery exists; the scholium is quotation, not mechanisation.
  Elwes's translation omits this scholium (his Prop. I runs directly to
  Prop. II), so the 2p1n row carries the Latin anchor only. Registry
  row 2p1n (the 1p19n pattern). -/

end prop_21

section prop_22
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

omit [CausalAxioms Thing] in
/-- **Prop. II.2** — Extension is an attribute of God; sive, God is an
    extended thing (registry row 2p2).

    LA: *Extensio attributum Dei est sive Deus est res extensa.*
    EN (Elwes): "Extension is an attribute of God, or God is an
    extended thing."

    Demonstratio (quoted): *Hujus eodem modo procedit ac demonstratio
    præcedentis propositionis.* — the demonstratio is the previous one
    read over extension; the mechanisation mirrors prop_21 exactly
    (the 2p1 anchor `Cogitatio`'s sibling `Extensio` was introduced
    with this anchor in `Pars2World`).

    §5 hypothesis `hext` (GAP-38): same pricing as `hexpr` — the
    intellect-perception half for the extension attribute; the
    Substance half derived from `IsGod.1`. -/

theorem prop_22_extensionAttribute (hexists : ∃ g : Thing, IsGod g)
    (hext : ∃ a : Thing, Extensio a ∧
      intellectPerceivesAsEssence (god hexists) a) :
    ResExtensa hexists := by
  obtain ⟨a, hext_, hperc⟩ := hext
  exact ⟨a, hext_, (god_isGod hexists).1, hperc⟩

end prop_22

/-! ### Propositio II.3 -/

section prop_23
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.3** — In God there is necessarily the idea of his
    essence and of everything that follows from it (registry row 2p3).

    LA: *In Deo datur necessario idea tam ejus essentiæ quam omnium quæ
    ex ipsius essentia necessario sequuntur.*
    EN (Elwes): "In God there is necessarily the idea not only of his
    essence, but also of all things which necessarily follow from his
    essence."

    Demonstratio (quoted): *Deus enim (per propositionem 1 hujus)
    infinita infinitis modis cogitare sive (quod idem est per
    propositionem 16 partis I) ideam suæ essentiæ et omnium quæ
    necessario ex ea sequuntur, formare potest. Atqui omne id quod in
    Dei potestate est, necessario est (per propositionem 35 partis I);
    ergo datur necessario talis idea et (per propositionem 15 partis I)
    non nisi in Deo.*

    Mechanisation (the followers half): for every thing `x`, an idea in
    God whose object is `x` — `∃ i, Idea i ∧ ideaOf i x ∧ InGod
    hexists i`. Proof: the antecedent of the §5 idea-forming bridge is
    *provable* — everything is in God (P15, `prop_15_omneInDeo`), so
    the A31 coverage field puts every thing within the infinite
    intellect's sphere — and the bridge then yields the idea; the
    in-God half of the conclusion is P15 again.

    §5 hypothesis `hideaform` (GAP-38): the demonstratio's two-step
    leap, priced together — (i) the *possibility* step ("formare
    potest", the demonstratio's own identification of 2p1's thinking
    power with the P16 content via "quod idem est per propositionem 16
    partis I"), and (ii) the *possibility→actuality* step ("omne id
    quod in Dei potestate est, necessario est", P35 of Pars I). Both
    are compressed into the bridge's shape "whatever falls within the
    infinite intellect's sphere, the idea of is given": the
    demonstratio's own gloss equates the sphere with what is in God's
    power. The possibility operator itself is GAP-37's family (the
    2a1/2a3 possibility halves await the modal layer); here the
    *actuality* conclusion is what is stated.

    **Dead-antecedent absorption (disclosed, the P27/P30 precedent)**:
    the demonstratio scopes the conclusion to "omnium quæ ex ipsius
    essentia necessario sequuntur" — the `sequiturAbsolutaNatura`
    things. Under P15 + the A31 field the scope is *dead*: every thing
    whatsoever falls within the sphere (and A27 then makes every thing
    a follower). The theorem therefore states the strongest licensed
    form unconditionally, exactly as `prop_30_nothingButGod` absorbed
    its comprehension antecedent.

    NOT carried (disclosed): the *essence* half — "idea tam ejus
    essentiæ" — is not statable: essences are not Things in the
    universe (GAP-30's machinery note; the same flattening
    `causeOfEssence` carries), so the idea-of-the-essence has no
    object to attach to at this layer. And "necessario" is read as the
    necessitarian modal-collapse sense the register licenses (GAP-33's
    family) — the possibility operator reading is GAP-37's. The
    scholium ("Vulgus per Dei potentiam intelligit …") is
    quoted-not-formalised — row 2p3n. -/
theorem prop_23_ideasOfFollowers (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (x : Thing) :
    ∃ i : Thing, Idea i ∧ ideaOf i x ∧ InGod hexists i := by
  have hcadit : caditIntellectumInfinitum x :=
    CausalAxioms.ax_inGod_under_infinite_intellect hexists x
      (prop_15_omneInDeo hexists x)
  obtain ⟨i, hIdea, hOf⟩ := hideaform x hcadit
  exact ⟨i, hIdea, hOf, prop_15_omneInDeo hexists i⟩

/-! ## Propositio II.3, Scholium — quoted, not formalised

  LA (opening): *Vulgus per Dei potentiam intelligit Dei liberam
  voluntatem et jus in omnia quæ sunt quæque propterea communiter ut
  contingentia considerantur … sed hoc in corollario I et II
  propositionis 32 partis I refutavimus et propositione 16 partis I
  ostendimus Deum eadem necessitate agere qua seipsum intelligit …
  Porro si hæc ulterius persequi liberet, possem hic etiam ostendere
  potentiam illam quam vulgus Deo affingit, non tantum humanam esse …
  sed etiam impotentiam involvere.*

  The scholium's whole argument replays the Pars I P32c/P16/P34 arc
  (the refutation of the free-will reading of divine power) — all of it
  mechanised at its Pars I rows (1p32c1/c2, 1p16, 1p34); the scholium
  adds no new content to formalise and its cross-references are
  quotation. Registry row 2p3n (the 1p19n pattern). -/

end prop_23

/-! ### Propositio II.4 -/

section prop_24
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.4** — God's idea, from which infinitely many things
    follow in infinitely many ways, can only be one (registry row 2p4).

    LA: *Idea Dei ex qua infinita infinitis modis sequuntur, unica
    tantum esse potest.*
    EN (Elwes): "The idea of God, from which an infinite number of
    things follow in infinite ways, can only be one."

    Demonstratio (quoted): *Intellectus infinitus nihil præter Dei
    attributa ejusque affectiones comprehendit (per propositionem 30
    partis I). Atqui Deus est unicus (per corollarium I propositionis
    14 partis I). Ergo idea Dei ex qua infinita infinitis modis
    sequuntur, unica tantum esse potest.*

    Mechanisation: two divine ideas — ideas whose object is God
    (`ideaOf i (god hexists)`) — coincide. The conclusion also carries
    the in-God halves (P15, provable) so the theorem is more than its
    hypothesis' restatement in the Object half.

    §5 hypothesis `hideaObj` (GAP-38, pricing GAP-34's family): the
    *individuation bridge* — ideas are individuated by their ideata
    ("ideas of the same object coincide"). This is exactly the A6
    territory (row 1a6 is the blocked placeholder; Pars II's idea/
    ideatum machinery), and nothing in the committed register forces
    two ideas of one object to be one idea. The demonstratio's own
    route (1p30's comprehension classification + 1p14c1's uniqueness)
    supplies context — both of its cited steps ARE mechanised (row
    1p30's `prop_30_nothingButGod`; `prop_14_onlyGodIsSubstance`) —
    but neither distinguishes *ideas*, which is why the individuation
    bridge must travel as a hypothesis.

    **Honest labelling**: the uniqueness content rides `hideaObj`; the
    theorem is its packaging under the 2p4 vocabulary plus the provable
    in-God halves. The "ex qua infinita infinitis modis sequuntur"
    functional characterisation is carried by the object-tying
    (the divine idea is the idea *of God*); the cardinality clause is
    GAP-18's family and is not encoded. -/
theorem prop_24_divineIdeaUnique (hexists : ∃ g : Thing, IsGod g)
    (hideaObj : ∀ i j : Thing, Idea i → Idea j →
      ideaOf i (god hexists) → ideaOf j (god hexists) → i = j)
    (i j : Thing) (hi : Idea i) (hj : Idea j)
    (hoi : ideaOf i (god hexists)) (hoj : ideaOf j (god hexists)) :
    i = j ∧ InGod hexists i ∧ InGod hexists j :=
  ⟨hideaObj i j hi hj hoi hoj,
   prop_15_omneInDeo hexists i, prop_15_omneInDeo hexists j⟩

end prop_24

/-! ### Propositio II.5 -/

section prop_25
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.5** — the formal being of ideas owns God as its cause
    qua thinking thing, not qua any other attribute (registry row 2p5).

    LA: *Esse formale idearum Deum quatenus tantum ut res cogitans
    consideratur, pro causa agnoscit et non quatenus alio attributo
    explicatur.*
    EN (Elwes): "The actual being of ideas owns God as its cause, only
    in so far as he is considered as a thinking thing, not in so far as
    he is unfolded in any other attribute."

    Mechanisation (the caused half): every idea is caused by God —
    `Cause (god hexists) x`. The proof *consumes the P29 machinery
    through the composition hub*: `prop_29_allDeterminedByDivineNature`
    (`Propositions6.lean`) is written at bare `[CausalWorld Thing]`
    strength; calling it under `[Pars2CausalWorld Thing]` forces the
    hub's `EthicaWorld` path to unify with the consumed theorem's
    `CausalWorld`-parent path at the call site — the composition's
    first load-bearing defeq test (the diamond would surface here).

    **Honest labelling on the attribution half**: the "quatenus tantum
    ut res cogitans … non quatenus alio attributo" clause — God as
    cause *under the thought attribute alone* — needs attribute-indexed
    causation, which no layer has: GAP-18's resolution path (b) (the
    parameterised consequence relation) is the named prerequisite, and
    the hasAttribute machinery (GAP-16) the adjacent one. It is
    disclosed, not faked; what is mechanised is the caused-by-God half
    of the same demonstratio's route (via P15 + the A31 field + A27 +
    the GAP-21 `hbridge`, all visible in `prop_29`'s body).

    The `Idea x` hypothesis is kept for textual fidelity to the
    statement's subject ("esse formale idearum") though the proof holds
    of every thing — the kept-but-unused-hypothesis precedent
    (`prop_19_god_eternal_iff_necExists`'s `_hg`). The second
    demonstratio's "esse formale idearum modus est cogitandi (ut per
    se notum)" — the genus tie `Idea → ModusCogitandi` — is deliberately
    NOT axiomatised (the `Idea` field doc's disclosure; Pars II's own
    text calls it "per se notum", not a stated axiom). The ideatum-cause
    half ("non ipsa ideata sive res perceptas pro causa efficiente
    agnoscunt") awaits the idea/ideatum machinery — GAP-34. -/
theorem prop_25_formalBeingCausedByGod (hexists : ∃ g : Thing, IsGod g)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      Cause (god hexists) x)
    (x : Thing) (_hx : Idea x) : Cause (god hexists) x :=
  (prop_29_allDeterminedByDivineNature hexists hbridge x).2

end prop_25

/-! ### Propositio II.6 -/

section prop_26
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.6** — modes of any attribute are caused by God qua that
    attribute alone and not qua any other (registry row 2p6).

    LA: *Cujuscunque attributi modi Deum quatenus tantum sub illo
    attributo cujus modi sunt et non quatenus sub ullo alio
    consideratur, pro causa habent.*
    EN (Elwes): "The modes of any given attribute are caused by God, in
    so far as he is considered through the attribute of which they are
    modes, and not in so far as he is considered through any other
    attribute."

    Demonstratio (quoted): *Unumquodque enim attributum per se absque
    alio concipitur (per propositionem 10 partis I). Quare
    uniuscujusque attributi modi conceptum sui attributi, non autem
    alterius involvunt adeoque (per axioma 4 partis I) Deum quatenus
    tantum sub illo attributo cujus modi sunt et non quatenus sub ullo
    alio consideratur, pro causa habent.*

    Mechanisation (the caused half, for modes generally): every mode is
    caused by God — `Cause (god hexists) x`. Same hub-consumption shape
    as prop_25: the P29 machinery applied under the hub. The
    demonstratio's own quantifier is over modes of *any* attribute
    ("cujuscunque attributi modi"); the mechanisation states it over
    Pars I's `Mode x` (Def. V) — the attribute-neutral mode predicate —
    which is exactly the generality the demonstratio itself reasons
    from (P10's per-se conceived attributes apply across attributes).

    **Honest labelling on the attribution half**: the "quatenus sub
    illo attributo … non sub ullo alio" clause is the
    attribute-indexed causal attribution — same unstatable half as
    2p5's (GAP-18(b) family + GAP-16); disclosed, not faked. The
    demonstratio's premise "uniuscujusque attributi modi conceptum sui
    attributi … involvunt" (modes involve the concept of their own
    attribute) is the hasAttribute machinery — GAP-16's territory.

    The `Mode x` hypothesis is kept for textual fidelity though the
    proof holds of every thing (the kept-but-unused-hypothesis
    precedent). -/
theorem prop_26_modesCausedByGod (hexists : ∃ g : Thing, IsGod g)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      Cause (god hexists) x)
    (x : Thing) (_hx : Mode x) : Cause (god hexists) x :=
  (prop_29_allDeterminedByDivineNature hexists hbridge x).2

/-! ## Propositio II.6, Corollarium — quoted, not formalised

  LA: *Hinc sequitur quod esse formale rerum quæ modi non sunt
  cogitandi, non sequitur ideo ex divina natura quia res prius cognovit
  sed eodem modo eademque necessitate res ideatæ ex suis attributis
  consequuntur et concluduntur ac ideas ex attributo cogitationis
  consequi ostendimus.*
  EN (Elwes): "Hence the actual being of things, which are not modes of
  thought, does not follow from the divine nature, because that nature
  has prior knowledge of the things. Things represented in ideas
  follow, and are derived from their particular attribute, in the same
  manner, and with the same necessity as ideas follow … from the
  attribute of thought."

  The corollary is the *order-of-nature vs order-of-knowing* contrast —
  the parallelism content that 2p7 states as its proposition. Both
  halves need the attribute-indexed machinery the register lacks
  (attribute-relative follows-from: GAP-18(b); idea/ideatum: GAP-34),
  so it is quoted-not-formalised — registry row 2p6c. The mechanisable
  fragment is 2p6's own caused-by-God half (row 2p6). -/

end prop_26

end Ethica.Pars2

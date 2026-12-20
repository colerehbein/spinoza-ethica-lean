/-
  Spinoza, *Ethica* Pars II — Propositiones (P2p1–P2p49, complete).

  The Pars II propositions encoded over the composition hub
  (`Ethica/Pars2/Composition.lean`, DECISIONS D10): every theorem
  takes `[Pars2CausalWorld Thing]` and consumes Pars II vocabulary
  (`Cogitatio`, `Extensio`, `Idea`, `ideaOf`) and — where the
  *demonstratio* cites Pars I machinery — Pars I theorems through the
  hub's single `EthicaWorld` path.

  Gap discipline (docs/TRANSPARENCY.md): every leap the *demonstratio*
  makes beyond the committed register is priced as an explicit §5
  hypothesis carrying its GAP id; the gaps are GAP-38 (P2p1–P2p6) and
  GAP-39 (2p7's order-bridge, `docs/gaps.md`). Scholia are
  quoted-not-formalised per the 1p19n precedent (rows 2p1n / 2p3n /
  2p7n). Exact Latin and Elwes citations are verified by the citation
  audit in `scripts/gen_coverage.py` against `texts/ethica2_la.txt` and
  `texts/en_part2_elwes.txt`.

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
  - 2p4: uniqueness of the divine idea — the former §5 bridge
    `hideaObj` is now the Section III principle A46
    (`Pars2Individuation.ax46_ideaIndividuatur`, row `aux46`: one idea per
    ideatum); the in-God halves are provable (P15) and stated alongside.
  - 2p5 / 2p6: the caused-by-God half of the "quatenus" causal
    attribution, delivered by consuming the P29 machinery
    (`prop_29_allDeterminedByDivineNature`) THROUGH the hub — the
    composition's first load-bearing test; the attribution half
    ("quatenus sub illo attributo / non sub alio") needs
    attribute-indexed causation (GAP-18(b) family + GAP-16) and is
    disclosed, not faked.
  - 2p38–2p41: the common-notions arc and the three kinds of knowledge
    from the 2p40 scholium II (vocabulary rows ont2-cognitioPrimiGeneris
    / ont2-cognitioSecundiGeneris / ont2-cognitioTertiiGeneris, the
    NaturaNaturans precedent — the scholium is the definitional source);
    the §5 pricings are GAP-43 (docs/gaps.md): the 2p7c-adequacy bridges
    (2p38/2p39), the adequacy-preservation across the idea-follow
    relation `sequiturExIdea` (2p40), and the kinds-classification
    (2p41) — the falsity/verity readings of 2p41 are disclosed, not
    faked (no falsity or verity predicate; GAP-34's territory).
  - 2p43–2p49 (the closing arc): the idea-of-idea loop (2p43, composing
    from 2p20's machinery), reason's necessity and the eternity-species
    (2p44 + c1 + c2, new contemplation vocabulary), the involvement of
    God's essence in every idea of an existing singular thing (2p45)
    and the adequacy of that cognition (2p46–2p47), the denial of free
    will with the P28 regress (2p48, consuming `prop_28_regress` through
    the hub), and the affirmation-in-the-idea thesis with the
    will/intellect corollary (2p49 + c, the new affirmation
    vocabulary). All §5 pricings are GAP-44; the scholia are quoted
    (rows 2p43n / 2p44n / 2p47n / 2p48n / 2p49n), with 2p43n's
    *"veritas norma sui et falsi est"* anchored verbatim.
  - 2p14–2p18 (the GAP-66 gap-fill): apta (2p14, PACKAGING+CONSUMES —
    consumes `prop_212` twice), composita (2p15, PACKAGING),
    involvitNaturam (2p16, PACKAGING), utPraesensContemplatur (2p17,
    PACKAGING+CONSUMES — consumes `prop_216`), imaginatur/recordatur
    (2p18, PACKAGING). All §5 pricings are GAP-66; deferred rows
    2p16c1 / 2p16c2 / 2p17c / 2p17n / 2p18n.
  - 2p24–2p27 (the same GAP-66 block): the negative knowledge claims —
    2p24, 2p26 PACKAGING; 2p25, 2p27 PACKAGING+CONSUMES (consume
    `prop_216` and use A46). Deferred row 2p26c. The six new fields
    (`aptaAdPluraPercipiendum`, `compositaExPluribusIdeis`,
    `involvitNaturam`, `involvitCognitionemAdequatam`,
    `utPraesensContemplatur`, `simulAffectumSemel`) and the three
    HOISTED fields (`secluditExistentiam`, `recordatur`, `imaginatur`)
    carry ont2-* rows; non-vacuity in `Models/GapFillWitness.lean`.
  - 2p28–2p31, 2p33–2p37, 2p42 (the GAP-67 closing batch — Part II's last
    ten rows, so all 49 Part II propositions are mechanised): 2p28, 2p29,
    2p31, 2p33, 2p34, 2p36, 2p42 PACKAGING+CONSUMES (consume `prop_225`,
    `prop_227`, `prop_230`, `prop_15_omneInDeo` + `hveritas` bridge,
    `prop_232`, `prop_15`+`prop_29`, `prop_241`); 2p30, 2p35, 2p37
    PACKAGING (2p35 at `[Pars2World]` only, 2p34 at `[Pars2World]
    [Pars2Comprehension]` as 2p32). All §5 pricings are GAP-67. Five new
    `Pars2World` fields (`confusa`, `Falsa`, `formaFalsitatis`,
    `cognitioDurationis`, `distinguitVerumAFalso`, rows ont2-*) with
    non-vacuity in `Models/CloseWitness.lean`; deferred rows 2p28n /
    2p29c / 2p29n / 2p31c / 2p35n.
-/
import Ethica.Pars2.Composition
import Ethica.Pars1.Propositions2
import Ethica.Pars1.Propositions5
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

    **GAP-49 after D23 (kernel-true; disclosed)**: this existential's
    witness is not free, but the constraint is now a *stated* premise, not
    an inferred one. Kernel fact: IF an attribute `a` of God is in itself,
    then `attribute_collapse_if_in_itself`
    (`Ethica/Pars1/AttributeCollapse.lean:124`) makes it the substance it
    qualifies — `a = god hexists` — and the corollary
    `distinct_attributes_not_both_inItself`
    (`Ethica/Pars1/AttributeCollapse.lean:149`) forbids two *distinct*
    attributes of one substance from both being in themselves. D23
    (docs/DECISIONS.md; not D22) restricted A8 so that
    `perSeConceived → inItself` is no longer available for attributes:
    substancehood for an attribute is no longer *inferred*, it must be
    assumed. So the post-D23 status of attribute plurality is:

    - **PERMITTED** — nothing in `Pars1Axioms` identifies an attribute with
      the substance it qualifies, and nothing forbids two distinct
      attributes of one God;
    - **UNREALIZED in any committed `Pars1Axioms` model** — no instance in
      this repository carries two distinct attributes of one God, so
      "thought and extension are two attributes of God" is statable and not
      refuted, but not exhibited. (The one committed world that does carry
      two distinct attributes, `A15CounterModel` in
      `Ethica/Pars1/Models/Counterexamples.lean` — `g₂` has both `g₂` and
      `attr_g₂` as attributes, and `g₂_IsGod` holds — satisfies only
      `StatedAxioms`, where A15 fails; it is not a `Pars1Axioms` world.)
      Whether a two-attribute `Pars1Axioms` world should be built is
      GAP-49's open item.

    The single-thing reading is also open, and inhabited: nothing forbids
    ONE thing satisfying both `Cogitatio` and `Extensio` (both are
    unconstrained vocabulary fields, `Ethica/Pars2/Ontology.lean:60-72`),
    and `Models/ParallelismBench.lean:166-167` is a committed world in
    which `true` does, witnessing 2p1's and 2p2's conclusions as one
    attribute rather than two. Nothing in this disclosure changes an axiom
    or a statement: a limit of the encoding, not of this proof. Decision
    surface: GAP-49 / D23.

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

        **GAP-49 after D23 (kernel-true; disclosed)**: `hext`'s witness is
    no longer forced equal to `hexpr`'s. D23 (docs/DECISIONS.md; not D22)
    restricted A8 so that an attribute of a substance is not thereby
    `inItself`, which is the only premise the collapse needs:
    `attribute_collapse_if_in_itself`
    (`Ethica/Pars1/AttributeCollapse.lean:124`) derives `a = s` from
    `Attribute a s` *given* `inItself a`, and its corollary
    `distinct_attributes_not_both_inItself` (same file `:149`) forbids two
    distinct attributes of one substance from *both* being in themselves.
    So "extension and thought are distinct attributes" is now statable and
    not refuted; it is still not exhibited — no committed `Pars1Axioms`
    model carries two distinct attributes of one God (status: PERMITTED,
    UNREALIZED). The single-thing reading stays inhabited as well — no
    axiom forbids one thing satisfying both `Extensio` and `Cogitatio`,
    and `Models/ParallelismBench.lean:166-167` exhibits it — which is the
    honest shape at this layer of "God is extended and thinking": one
    attribute under two predicates, not two attributes. Row 2p1 carries
    the full note (including the `A15CounterModel` qualifier); GAP-49 /
    D23 the decision surface.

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
  [Pars2Individuation Thing]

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

    **Principle (A46, replacing the old §5 hypothesis `hideaObj`)**:
    the former per-theorem bridge is now the Section III principle
    `Pars2Individuation.ax46_ideaIndividuatur` (row `aux46`): if two ideas
    have the same ideatum they coincide. Its anchors are 2p4's own
    *"unica tantum esse potest"* and 2p8s's *"quo fit ut a reliquis
    reliquorum rectangulorum ideis distinguantur"* — the text has no
    verb *individuat*, so no binary "individuates" relation is claimed.
    The demonstratio's own route (1p30's comprehension classification +
    1p14c1's uniqueness) supplies context — both of its cited steps ARE
    mechanised (row 1p30's `prop_30_nothingButGod`;
    `prop_14_onlyGodIsSubstance`) — but neither distinguishes *ideas*;
    the uniqueness step is carried by A46, now a named class instance
    rather than an anonymous hypothesis argument, and witnessed in
    `Ethica/Pars2/Models/IndividuationWitness.lean`.

    **Honest labelling**: the uniqueness content still rests on a
    committed principle (A46), not on the prior register's theorems;
    what changed is that it is a named, witnessed Section III field
    instead of a §5 hypothesis. The theorem packages A46 under the 2p4
    vocabulary plus the provable in-God halves. The "ex qua infinita
    infinitis modis sequuntur" functional characterisation is carried
    by the object-tying (the divine idea is the idea *of God*); the
    cardinality clause is GAP-18's family and is not encoded. -/
theorem prop_24_divineIdeaUnique (hexists : ∃ g : Thing, IsGod g)
    (i j : Thing) (hi : Idea i) (hj : Idea j)
    (hoi : ideaOf i (god hexists)) (hoj : ideaOf j (god hexists)) :
    i = j ∧ InGod hexists i ∧ InGod hexists j :=
  ⟨Pars2Individuation.ax46_ideaIndividuatur i j (god hexists) hi hj hoi hoj,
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

    **Demonstratio-route note (Task-2 review fold-in)**: the mechanised
    caused-by-God route — the P29 machinery consumed through the hub —
    is NOT either demonstratio's own stated route. 2p5's *second*
    demonstratio runs the genus-expression chain (P25c → P10 → A4 of
    Pars I); the register's P29 route (P15 + the A31 field + A27 + the
    GAP-21 bridge) delivers the *same caused half* the demonstratio
    concludes, by a different and disclosed path — the honest-labelling
    rule makes the substitution visible rather than silent.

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
    precedent).

    **Demonstratio-route note (Task-2 review fold-in)**: as at 2p5 —
    the mechanised caused-by-God route (the P29 machinery through the
    hub) is NOT the demonstratio's own stated route (2p6's demonstratio
    runs P10: attributes per se conceived → A4 of Pars I); the register
    delivers the same caused half by the disclosed P29 path. -/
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

/-! ### Propositio II.7 — the parallelism theorem -/

section prop_27
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.7** — the order and connection of ideas is the same as
    the order and connection of things (registry row 2p7).

    LA (verbatim at the PROPOSITIO VII marker, lower-case as printed):
    *ordo et connexio idearum idem est ac ordo et connexio rerum.*
    EN (Elwes): "The order and connection of ideas is the same as the
    order and connection of things."

    Demonstratio (quoted): *Patet ex axiomate 4 partis I. Nam
    cujuscunque causati idea a cognitione causæ cujus est effectus,
    dependet.* — verified against `texts/ethica2_la.txt`: the
    demonstratio cites **Axiom 4 of Pars I** (*"Effectus cognitio a
    cognitione causæ dependet et eandem involvit"*), not an axiom of
    Pars II. The mechanised counterpart of that axiom is already
    committed: A4ₛ (`CausalAxioms.ax4_effectIntelligibleThroughCause`:
    `Cause c e → intelligibleThrough e c`). The demonstratio's step
    lifts the effect's cognitive dependence from things to *the ideas
    of the things*: the idea of every caused thing depends on the
    cognition of the cause — and cognition of a thing is having its
    idea (D3). So the idea-side order-and-connection relation is
    `intelligibleThrough` applied between ideas (ideas are Things in
    the universe — modes of thinking), and the thing-side is `Cause`.

    Statement shape: for every thing-pair `c`, `e` with `Cause c e`,
    the ideas of both EXIST (derived, not priced — see below) and
    their connection is *equivalent* to the thing-connection —
    "idem est" read as the coincidence of the two orders, with the
    forward direction the demonstratio's own route and the converse
    the scholium's strengthening (*"unum eundemque ordinem sive unam
    eandemque causarum connexionem … easdem res invicem sequi
    reperiemus"* — the same order and the same chain of causes under
    either attribute).

    §5 hypotheses (GAP-39 — the biggest pricing decision since A31;
    options considered, per the pricing discipline):

    (a) *Define the idea-order relation trivially* (`IdeaOrdo i j :=
        ∃ c e, Cause c e ∧ ideaOf i e ∧ ideaOf j c`) — the theorem
        would then be a tautology; REJECTED as information-free.
    (b) *Forward bridge only* (`Cause c e → idea-connection`): exactly
        what the demonstratio's A4-read licenses, but it under-delivers
        the proposition's own "idem est" (the scholium states the
        coincidence of the orders, not one preservation direction);
        recorded as the fallback, not chosen.
    (c) *Biconditional bridge, priced as TWO separate §5 hypotheses*
        (`hideaord` forward — the demonstratio's route; `hideaordConv`
        converse — the "idem" strength), kept separate per the
        `hpersist`/`hpersistMed` precedent so a caller believing only
        the demonstratio's direction need not pay for the converse.
        **CHOSEN**: it encodes exactly the proposition's content, with
        the converse's price visible at the typing surface.
    (d) *New vocabulary field* (an `IdeaOrdo` relation in
        `Pars2World`/`CausalWorld` plus a constraint): rejected — a
        vocabulary-then-axiom two-step that adds typing surface
        without reducing the commitment; `intelligibleThrough` is
        already the register's conceptual-dependence relation and
        ideas are Things, so the idea-side relation needs no new
        primitive.
    (e) *Section III axiom* on `CausalAxioms`: rejected — not
        structural (the demonstratio itself consumes only the
        A4-read forward half), and a class field would commit every
        causal world to the parallelism unconditionally, over-claiming
        beyond the text (the A27-precedent test fails on both legs).

    **§5-DISCHARGE (sweep).** `hideaordConv` (`∀ c e i j, Idea i →
    Idea j → ideaOf i e → ideaOf j c → intelligibleThrough i j →
    Cause c e`) is **DISCHARGED** as a redundant bridge: the theorem
    already assumes `hcause : Cause c e`, which is exactly the
    bridge's consequent at the theorem's own `(c, e)`, so the forward
    direction of the concluding biconditional is `fun _ => hcause`.
    The hypothesis is removed from the signature (no new import,
    axiom, field or class context); `hideaord` (the forward bridge,
    GAP-39) stays priced and the row stays partial. This supersedes
    option (c)'s two-bridge form for this theorem's signature only.

    Not a restatement (the 2p1–2p6 pattern): the idea-existence and
    in-God halves of the conclusion are DERIVED —
    `prop_23_ideasOfFollowers` consumed through the D10 hub (P15 + the
    A31 field) — so the theorem packages the priced bridge with
    provable content, exactly as 2p5/2p6 pair their pricing with the
    P29 machinery.

    **Modal disposition — stated non-modal, explicitly**: "idem est"
    is an identity-of-order claim over the actual causal order, not a
    modal operator, and the demonstratio derives it from A4's
    epistemic-dependence content — no necessity/possibility operator
    occurs. A modal re-derivation (ModalForm idiom) would need a Pars
    II possibility layer (GAP-37's family — the 2a1/2a3 possibility
    halves wait for it; no Pars II modal machinery exists), and the
    Pars I modal layer's A21 already makes the thing-side
    (`Cause ↔ ∀ w, causeAt`) world-invariant, so any modal reading of
    the parallelism would be the necessitarian modal-collapse shape
    (GAP-33's family) rather than new content. No ModalForm fragment
    is added; this paragraph is the disclosure.

    **Idea-level causal reading, deliberately not the encoding**: 2p9's
    later restatement ("ordo et connexio idearum idem est ac ordo et
    connexio causarum") reads the idea-side order as idea-*causation*
    (each idea caused by another idea). That route needs the 1p28
    finite-mode chain plus the 2p5/2p6 God-cause attribution — 2p9's
    own route — and is left to row 2p9; 2p7's demonstratio itself
    speaks of *dependence of cognition* (A4), which is
    `intelligibleThrough`.

    **GAP-49 relation — stated, and it is none (verified, not assumed)**:
    the attribute constraint does not touch this theorem. The statement
    below quantifies over `Idea`, `ideaOf`, `Cause`, `intelligibleThrough`
    and `InGod` and mentions no attribute; the proof consumes
    `prop_23_ideasOfFollowers` and the GAP-39 bridge `hideaord` — the
    demonstratio's own route, *"Patet ex axiomate 4 partis I"*, i.e. A4 —
    and never `attribute_collapse_if_in_itself`
    (`Ethica/Pars1/AttributeCollapse.lean:124`) nor
    `distinct_attributes_not_both_inItself` (`Ethica/Pars1/AttributeCollapse.lean:149`).
    2p7 says nothing about how many attributes God has, so it is
    independent of that constraint — where 2p1 and 2p2 are not: their
    existential witnesses are forced to coincide *if* the attribute is
    `inItself` (the `hin` premise D23 made explicit), which is why those
    two rows carry the GAP-49 note and this one does not. One thing
    satisfying both `Cogitatio` and `Extensio` is forbidden by nothing and
    is what `Models/ParallelismBench.lean:166-167` exhibits.

    NOT carried (disclosed): the scholium's identity claim — the mode
    of extension and the idea of that mode are ONE AND THE SAME THING
    (*"modus extensionis et idea illius modi una eademque est res sed
    duobus modis expressa"*) — is NOT delivered by this theorem and
    NOT derivable from the register, kernel-witnessed by
    `pointwiseIdentityFails` in the two-element counter-model
    `Ethica/Pars2/Models/ParallelismBench.lean` (the world satisfies
    the full register AND the priced `hideaord` bridge, yet the mode
    of extension and its idea are distinct things); the identity reading
    is the stronger ontological reading of the scholium —
    interpretive, not kernel-checked. The missing machinery
    is exactly `ideaOf`'s unconstrained individuation — GAP-34's
    family (row 1a6, A6 territory). Registry row 2p7n carries the
    scholium (quoted). -/
theorem prop_27_parallelism (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (hideaord : ∀ c e i j : Thing, Cause c e → ideaOf i e →
      ideaOf j c → intelligibleThrough i j)
    (c e : Thing) (hcause : Cause c e) :
    ∃ i j : Thing, Idea i ∧ Idea j ∧ ideaOf i e ∧ ideaOf j c ∧
      InGod hexists i ∧ InGod hexists j ∧
      (intelligibleThrough i j ↔ Cause c e) := by
  obtain ⟨i, hIdea, hof, hInG⟩ :=
    prop_23_ideasOfFollowers hexists hideaform e
  obtain ⟨j, hIdea', hof', hInG'⟩ :=
    prop_23_ideasOfFollowers hexists hideaform c
  exact ⟨i, j, hIdea, hIdea', hof, hof', hInG, hInG',
    ⟨fun _ => hcause,
     fun _ => hideaord c e i j hcause hof hof'⟩⟩

/-- **Prop. II.7, Corollary** — God's power of thinking is equal to his
    realized power of action; whatever follows from the infinite nature
    of God *formaliter* follows, in the same order and connection,
    *objectively* from the idea of God (registry row 2p7c).

    LA: *Hinc sequitur quod Dei cogitandi potentia æqualis est ipsius
    actuali agendi potentiæ. Hoc est quicquid ex infinita Dei natura
    sequitur formaliter, id omne ex Dei idea eodem ordine eademque
    connexione sequitur in Deo objective.*
    EN (Elwes): "Hence God's power of thinking is equal to his realized
    power of action—that is, whatsoever follows from the infinite
    nature of God in the world of extension ('formaliter'), follows
    without exception in the same order and connection from the idea
    of God in the world of thought (objective)."

    Mechanisation (the objective-sequence half): for any pair of things
    in the formal sequence — what follows from the divine nature
    (`sequiturAbsolutaNatura`) — connected by `Cause`, the ideas of
    both exist in God (derived, `prop_23_ideasOfFollowers` through the
    hub) and are connected on the idea side (`hideaord`, 2p7's forward
    bridge). The formal-sequence hypotheses are DEAD — the derivation
    holds of every thing whatsoever (P15 + the A31 field) — kept
    underscored for textual fidelity to the corollary's own quantifier
    ("quicquid ex infinita Dei natura sequitur formaliter"), the
    kept-but-unused-hypothesis precedent (`prop_19`'s `_hg`).

    NOT carried (disclosed): (i) the *potency-equality* phrasing
    ("cogitandi potentia æqualis est … actuali agendi potentiæ") is a
    reality-measure comparison — row 1p9 / decision-row D5's counting
    family, not statable here; (ii) the "eodem ordine eademque
    connexione" clause is exactly 2p7's priced bridge (GAP-39) — the
    forward direction is what this corollary consumes, the converse
    stays priced at 2p7. -/
theorem prop_27c_objectiveSequence (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (hideaord : ∀ c e i j : Thing, Cause c e → ideaOf i e →
      ideaOf j c → intelligibleThrough i j)
    (x y : Thing) (_hx : sequiturAbsolutaNatura x)
    (_hy : sequiturAbsolutaNatura y) (hcause : Cause y x) :
    ∃ i j : Thing, Idea i ∧ Idea j ∧ ideaOf i x ∧ ideaOf j y ∧
      InGod hexists i ∧ InGod hexists j ∧ intelligibleThrough i j := by
  obtain ⟨i, hIdea, hof, hInG⟩ :=
    prop_23_ideasOfFollowers hexists hideaform x
  obtain ⟨j, hIdea', hof', hInG'⟩ :=
    prop_23_ideasOfFollowers hexists hideaform y
  exact ⟨i, j, hIdea, hIdea', hof, hof', hInG, hInG',
    hideaord y x i j hcause hof hof'⟩

/-! ## Propositio II.7, Scholium — quoted, not formalised (row 2p7n)

  LA (opening and the identity claims, verbatim): *Hic antequam
  ulterius pergamus, revocandum nobis in memoriam est id quod supra
  ostendimus nempe quod quicquid ab infinito intellectu percipi potest
  tanquam substantiæ essentiam constituens, id omne ad unicam tantum
  substantiam pertinet et consequenter quod substantia cogitans et
  substantia extensa una eademque est substantia quæ jam sub hoc jam
  sub illo attributo comprehenditur. Sic etiam modus extensionis et
  idea illius modi una eademque est res sed duobus modis expressa …
  Exempli gratia circulus in natura existens et idea circuli
  existentis quæ etiam in Deo est, una eademque est res quæ per
  diversa attributa explicatur et ideo sive naturam sub attributo
  extensionis sive sub attributo cogitationis sive sub alio
  quocunque concipiamus, unum eundemque ordinem sive unam eandemque
  causarum connexionem hoc est easdem res invicem sequi reperiemus.*

  EN (Elwes): "Before going any further, I wish to recall to mind what
  has been pointed out above—namely, that whatsoever can be perceived
  by the infinite intellect as constituting the essence of substance,
  belongs altogether only to one substance: consequently, substance
  thinking and substance extended are one and the same substance,
  comprehended now through one attribute, now through the other.  So,
  also, a mode of extension and the idea of that mode are one and the
  same thing, though expressed in two ways. … For instance, a circle
  existing in nature, and the idea of a circle existing, which is also
  in God, are one and the same thing displayed through different
  attributes.  Thus, whether we conceive nature under the attribute of
  extension, or under the attribute of thought, or under any other
  attribute, we shall find the same order, or one and the same chain
  of causes—that is, the same things following in either case."

  Textual verification note: the phrasing sometimes quoted canonically
  as "idea corporis et corpus unum idemque est res" is NOT what this
  source carries — the Latin says *"modus extensionis et idea illius
  modi una eademque est res"* (a mode of extension and the idea of
  that mode), and Elwes matches ("a mode of extension and the idea of
  that mode are one and the same thing"). The circle explanation is
  the scholium's own illustration.

  Structure (the 1p19n pattern — quoted, not formalised): the
  scholium's ORDER half ("unum eundemque ordinem sive unam eandemque
  causarum connexionem") is the parallelism itself, mechanised at row
  2p7 under the GAP-39 bridges; its IDENTITY half — substance
  thinking = substance extended (2p10's content, downstream), and the
  mode of extension = the idea of that mode — is the pointwise
  identity claim, NOT derivable from the register — kernel-witnessed
  by `pointwiseIdentityFails` in `Ethica/Pars2/Models/ParallelismBench.lean`
  (a full-register, both-bridges world where the mode of extension and
  its idea are distinct things); the identity reading is the stronger
  ontological reading of the scholium — interpretive, not
  kernel-checked. The missing machinery is exactly `ideaOf`'s
  individuation — GAP-34's family (row 1a6, A6 territory); the
  idea/ideatum agreement (A6) is where "una eademque est res" would
  have to be earned. The scholium's closing passage (why God is the
  cause of the idea qua thinking thing and of the circle qua extended
  thing — the infinite regress of proximate causes within each
  attribute) is 2p9's route and is left there. -/

end prop_27

/-! ### Propositio II.8 -/

section prop_28
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.8** — the ideas of particular things, or of modes, that
    do not exist must be comprehended in God's infinite idea in the
    same way as their formal essences are contained in God's
    attributes (registry row 2p8).

    LA: *Ideæ rerum singularium sive modorum non existentium ita
    debent comprehendi in Dei infinita idea ac rerum singularium sive
    modorum essentiæ formales in Dei attributis continentur.*
    EN (Elwes): "The ideas of particular things, or of modes, that do
    not exist, must be comprehended in the infinite idea of God, in
    the same way as the formal essences of particular things or modes
    are contained in the attributes of God."

    Demonstratio (quoted): *Hæc propositio patet ex præcedenti sed
    intelligitur clarius ex præcedenti scholio.* — the demonstratio
    is one line: the proposition "is evident from the preceding"
    (2p7) and "understood more clearly from the preceding note" (2p7n).

    Mechanisation: for every particular thing `x`, an idea of `x` in
    God AND `x` in God — the two containment halves read in parallel:
    "comprehendi in Dei infinita idea" (the idea-side) as `∃ i, Idea i
    ∧ ideaOf i x ∧ InGod hexists i`, and "essentiæ formales in Dei
    attributis continentur" (the thing-side) as `InGod hexists x`
    (P15's *omne in Deo* machinery — the "contained in God's
    attributes" reading flattened to the `InGod` coverage; the
    attribute-indexed containment is GAP-18(b)/GAP-16 territory,
    disclosed). The idea half is DERIVED, not priced: it consumes
    2p3's idea-forming machinery (`prop_23_ideasOfFollowers` through
    the D10 hub — P15 + the A31 field) with `hideaform` travelling as
    its §5 hypothesis (GAP-38's pricing, reused).

    NOT carried (disclosed, GAP-40): the proposition's distinguishing
    subject — ideas of things that DO NOT EXIST (*"non existentium"*)
    — has no existence predicate to negate at this layer (all Things
    are; the non-existence scoping and its duration machinery are
    2p8c's territory, quoted below); the corollary's duration
    qualifier ("earum ideæ etiam existentiam … involvent") is quoted,
    not formalised. The non-existence scoping is NOT a dead
    antecedent (nothing absorbs it) — it is a scope the layer cannot
    express, disclosed per the honest-labelling rule.

    The `ResSingularis x` hypothesis is kept for textual fidelity to
    the statement's subject ("rerum singularium sive modorum") though
    the derivation holds of every thing — the kept-but-unused
    hypothesis precedent (`prop_19`'s `_hg`, 2p7c's `_hx`).

    **Density note (Task-4 review fold-in)**: this theorem is the
    densest kept/derived hypothesis mix in the file — the
    kept-but-unused `ResSingularis` hypothesis rides alongside two
    derived containment halves with DIFFERENT sources (`hideaform`'s
    §5 pricing vs the P15 derivation); read the halves apart before
    any re-pricing. -/
theorem prop_28_ideasOfSingularThings (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (x : Thing) (_hx : ResSingularis x) :
    ∃ i : Thing, Idea i ∧ ideaOf i x ∧ InGod hexists i ∧ InGod hexists x := by
  obtain ⟨i, hIdea, hof, hInG⟩ := prop_23_ideasOfFollowers hexists hideaform x
  exact ⟨i, hIdea, hof, hInG, prop_15_omneInDeo hexists x⟩

/-! ## Propositio II.8, Corollarium & Scholium — quoted, not formalised

  Corollary (row 2p8c, deferred). LA (opening): *Hinc sequitur quod
  quamdiu res singulares non existunt nisi quatenus in Dei attributis
  comprehenduntur, earum esse objectivum sive ideæ non existunt nisi
  quatenus infinita Dei idea existit …* EN (Elwes): "Hence, so long as
  particular things do not exist, except in so far as they are
  comprehended in the attributes of God, their representations in
  thought or ideas do not exist, except in so far as the infinite idea
  of God exists; and when particular things are said to exist … their
  ideas will also involve existence, through which they are said to
  continue." The corollary turns on existence-in-duration ("quatenus
  … durare dicuntur") — D5's duration territory, no existence
  predicate at this layer; deferred.

  Scholium (row 2p8n, deferred). LA (opening): *Si quis ad uberiorem
  hujus rei explicationem exemplum desideret, nullum sane dare potero
  quod rem de qua hic loquor, utpote unicam adæquate explicet …*
  EN (Elwes): "If anyone desires an example to throw more light on
  this question, I shall, I fear, not be able to give him any, which
  adequately explains the thing of which I here speak, inasmuch as it
  is unique; …" — the circle-and-rectangles illustration (infinitely
  many equal rectangles contained in a circle, none existing except in
  so far as the circle exists). The illustration's own caveat ("nullum
  … adæquate explicet") marks it as analogical; the rectangle-in-circle
  structure needs geometric containment machinery the layer lacks;
  deferred (the 1p19n pattern). -/

end prop_28

/-! ### Propositio II.9 -/

section prop_29
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.9** — the idea of an individual thing actually existing
    is caused by God, not quatenus infinite, but quatenus affected by
    another idea of a thing actually existing, of which he is the
    cause quatenus affected by a third, and so on to infinity
    (registry row 2p9).

    LA: *Idea rei singularis actu existentis Deum pro causa habet non
    quatenus infinitus est sed quatenus alia rei singularis actu
    existentis idea affectus consideratur cujus etiam Deus est causa
    quatenus alia tertia affectus est et sic in infinitum.*
    EN (Elwes): "The idea of an individual thing actually existing is
    caused by God, not in so far as he is infinite, but in so far as
    he is considered as affected by another idea of a thing actually
    existing, of which he is the cause, in so far as he is affected by
    a third idea, and so on to infinity."

    Demonstratio (quoted, opening): *Idea rei singularis actu
    existentis modus singularis cogitandi est et a reliquis distinctus
    (per corollarium et scholium propositionis 8 hujus) adeoque (per
    propositionem 6 hujus) Deum quatenus est tantum res cogitans, pro
    causa habet.* — the mechanised half is exactly the caused-by-God
    conclusion the demonstratio's first step licenses (via 2p6's
    caused half): `Cause (god hexists) i`.

    Mechanisation: every idea — in particular the idea of an actually
    existing singular thing — is caused by God. The proof consumes the
    P29 machinery through the D10 hub (the 2p5/2p6 pattern: the
    caused-by-God route is P15 + the A31 field + A27 + the GAP-21
    `hbridge`, all visible in `prop_29_allDeterminedByDivineNature`'s
    body).

    **Demonstratio-route note**: the mechanised route is NOT the
    demonstratio's own quatenus-chain. The "quatenus" attribution —
    caused not quatenus infinite but quatenus affected by another idea,
    and so on to infinity — needs attribute-indexed/idea-indexed
    causal attribution (GAP-18's resolution path (b)) plus the idea /
    ideatum machinery (GAP-34); it is disclosed, not faked (the
    2p5/2p6 honest-labelling precedent). The infinite regress clause
    ("et sic in infinitum") additionally needs the 1p28 finite-mode
    chain lifted to ideas — row 2p9's own route territory, left open.

    The `Idea i`, `ideaOf i x` and `ResSingularis x` hypotheses are
    kept for textual fidelity to the statement's subject ("Idea rei
    singularis actu existentis") though the derivation holds of every
    thing (the kept-but-unused-hypothesis precedent). -/
theorem prop_29_ideaExistingCausedByGod (hexists : ∃ g : Thing, IsGod g)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      Cause (god hexists) x)
    (i x : Thing) (_hi : Idea i) (_hof : ideaOf i x)
    (_hx : ResSingularis x) : Cause (god hexists) i :=
  (prop_29_allDeterminedByDivineNature hexists hbridge i).2

/-- **Prop. II.9, Corollary** — whatsoever takes place in the object of
    any idea, the knowledge thereof is in God, in so far only as he
    has the idea of the object (registry row 2p9c).

    LA: *Quicquid in singulari cujuscunque ideæ objecto contingit, ejus
    datur in Deo cognitio quatenus tantum ejusdem objecti ideam habet.*
    EN (Elwes): "Whatsoever takes place in the individual object of any
    idea, the knowledge thereof is in God, in so far only as he has the
    idea of the object."

    Mechanisation (the in-God cognition half): for every thing `x`,
    there is in God an idea whose object is `x` — "cognitio in Deo"
    read as the idea God has of the object (D3's concept/idea
    vocabulary; the knowledge-as-idea identification is 2p42's
    territory, downstream). Derived, not priced: `hideaform` (2p3's
    §5 hypothesis) + the A31 field + P15 — the same hub-consumed route
    as prop_28.

    **Dead-antecedent absorption (disclosed, the P27/P30 precedent)**:
    the corollary scopes to "cujuscunque ideæ objecto" (the object of
    any idea) and its demonstratio runs through 2p9's quatenus chain;
    under P15 + the A31 field the scope is dead — every thing
    whatsoever has its idea in God. The theorem states the strongest
    licensed form unconditionally, with the corollary's own
    object-scoping carried as the kept-but-unused `_hobj` hypothesis
    (textual fidelity).

    NOT carried (disclosed): the "quatenus tantum ejusdem objecti
    ideam habet" attribution — God's cognition scoped to HIS HAVING
    the idea of THAT object — needs the quatenus attribution machinery
    (GAP-18(b) family + GAP-34), same pricing as 2p9's. -/
theorem prop_29c_objectCognition (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (x : Thing) (_hobj : ∃ i : Thing, Idea i ∧ ideaOf i x) :
    ∃ k : Thing, Idea k ∧ ideaOf k x ∧ InGod hexists k :=
  prop_23_ideasOfFollowers hexists hideaform x

end prop_29

/-! ### Propositio II.10 -/

section prop_210
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]
  [Pars2Axioms Thing]

/-- **Prop. II.10** — the being of substance does not appertain to the
    essence of man; substance does not constitute the form of man
    (registry row 2p10).

    LA: *Ad essentiam hominis non pertinet esse substantiæ sive
    substantia formam hominis non constituit.*
    EN (Elwes): "The being of substance does not appertain to the
    essence of man—in other words, substance does not constitute the
    actual being of man."

    Demonstratio (quoted): *Esse enim substantiæ involvit necessariam
    existentiam (per propositionem 7 partis I). Si igitur ad hominis
    essentiam pertineret esse substantiæ, data ergo substantia, daretur
    necessario homo (per definitionem 2 hujus) et consequenter homo
    necessario existeret, quod (per axioma 1 hujus) est absurdum.
    Ergo etc.* — the demonstratio's own route IS the contradiction
    chain mechanised here: substance-being involves necessary
    existence (P7 = A13's committed field); if it pertained to man's
    essence, man would exist necessarily — absurd by A1' (2a1, the
    committed field).

    Mechanisation: `∀ x, Homo x → ¬ Substance x` — the demonstratio's
    reductio delivered as the contrapositive pairing of the two
    committed fields (2a1 and A13; the same pairing
    `hub_substanceHomoContrast` documents — this theorem is that
    hub-bridge's consequence, proved here from the fields directly).

    **Flattening (disclosed)**: "esse substantiæ non pertinet ad
    essentiam hominis" is an essence-pertinence statement — but
    "esse substantiæ" (being-of-substance) is not a Thing, and
    `pertinetEssentiae` (D2) is a mode-of-constitution relation over
    thing-pairs (GAP-30's machinery note: essences are not Things).
    The mechanisable content is exactly the demonstratio's own
    consequence — no human is a substance — which the demonstratio
    itself derives; the essence-phrasing is quoted, not encoded.

    NOT carried (disclosed): the D2-biconditional route the
    demonstratio sketches ("data ergo substantia, daretur necessario
    homo (per definitionem 2 hujus)") — the given/removal clauses of
    D2 are priced at row 2d2 and not mechanised; the corollary
    ("essentiam hominis constitui a certis Dei attributorum
    modificationibus", row 2p10c below) carries the mechanisable
    consequence half. -/
theorem prop_210_substanceNotEssenceOfMan (x : Thing) (hx : Homo x) :
    ¬ Substance x :=
  fun hsub => Pars2Axioms.ax21_hominisEssentiaNonInvolvitExistentiam x hx
    (Pars1Axioms.ax_substance_involves_existence x hsub)

/-- **Prop. II.10, Corollary** — the essence of man is constituted by
    certain modifications of the attributes of God (registry row
    2p10c).

    LA: *Hinc sequitur essentiam hominis constitui a certis Dei
    attributorum modificationibus.*
    EN (Elwes): "Hence it follows, that the essence of man is
    constituted by certain modifications of the attributes of God."

    Demonstratio (quoted): *Nam esse substantiæ (per propositionem
    præcedentem) ad essentiam hominis non pertinet. Est ergo (per
    propositionem 15 partis I) aliquid quod in Deo est et quod sine
    Deo nec esse nec concipi potest sive (per corollarium
    propositionis 25 partis I) affectio sive modus qui Dei naturam
    certo et determinato modo exprimit.*

    Mechanisation: every human individual is a Mode (Def. V) and in
    God — both halves DERIVED: in-God is P15; the mode half is
    P15's disjunct elimination plus 2a1: if the human were the
    substance God himself, A13 would give him necessary existence,
    contradicting 2a1 (prop_210's own pairing), so he is *in alio*,
    and A9 (the committed in/conceived-through coextension) yields
    the conceived-through-another half of `Mode`.

    NOT carried (disclosed): the "constitui a certis … modificationibus"
    constitution phrasing — the essence-constituting modification
    being (textually) the man's own modes — needs the D2
    essence-pertinence applied to the constituent (the hconstituiturIdea
    machinery of 2p11, GAP-40); "certis" (certain/specific
    modifications) additionally needs the modification-identity
    machinery. Quoted, not encoded. -/
theorem prop_210c_homoIsModeInGod (hexists : ∃ g : Thing, IsGod g)
    (x : Thing) (hx : Homo x) : Mode x ∧ InGod hexists x := by
  have hinG : InGod hexists x := prop_15_omneInDeo hexists x
  rcases hinG with hother | heq
  · exact ⟨⟨hother,
      (Pars1Axioms.ax_inAnother_iff_conceivedThroughAnother x).mp hother⟩,
      Or.inl hother⟩
  · exact absurd
      (Pars1Axioms.ax_substance_involves_existence x
        (heq ▸ (god_isGod hexists).1))
      (Pars2Axioms.ax21_hominisEssentiaNonInvolvitExistentiam x hx)

/-! ## Propositio II.10, Scholia — quoted, not formalised

  Scholium (row 2p10n, deferred). LA (opening): *Demonstratur etiam
  hæc propositio ex propositione 5 partis I nempe quod duæ ejusdem
  naturæ substantiæ non dentur …* EN (Elwes): "This proposition may
  also be proved from I.v., in which it is shown that there cannot be
  two substances of the same nature; for as there may be many men, the
  being of substance is not that which constitutes the actual being of
  man." — the alternate route (P5) is mechanised at its Pars I row;
  the scholium adds no new content; deferred.

  Second scholium (row 2p10cn, deferred). LA (opening): *Omnes sane
  concedere debent nihil sine Deo esse neque concipi posse …* EN
  (Elwes): "Everyone must surely admit, that nothing can be or be
  conceived without God. …" — the D2-reading clarification ("I said
  that I considered as belonging to the essence of a thing that,
  which being given, the thing is necessarily given also …", II.
  Def. ii.); the mechanised P15 half is row 1p15b; the
  essence-belonging clarification is 2d2's priced territory;
  deferred. -/

end prop_210

/-! ### Propositio II.11 — the human-mind arc opens -/

section prop_211
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.11** — the first that constitutes the actual being of
    the human mind is the idea of a singular thing actually existing
    (registry row 2p11).

    LA: *Primum quod actuale mentis humanæ esse constituit, nihil
    aliud est quam idea rei alicujus singularis actu existentis.*
    EN (Elwes): "The first element, which constitutes the actual being
    of the human mind, is the idea of some particular thing actually
    existing."

    Demonstratio (quoted, opening): *Essentia hominis (per corollarium
    præcedentis propositionis) a certis Dei attributorum modis
    constituitur nempe (per axioma 2 hujus) a modis cogitandi quorum
    omnium (per axioma 3 hujus) idea natura prior est et ea data
    reliqui modi (quibus scilicet idea natura prior est) in eodem
    debent esse individuo (per axioma 3 hujus). Atque adeo idea primum
    est quod humanæ mentis esse constituit.* — then the two
    exclusions: not the idea of a non-existent thing (2p8c: the idea
    itself could not be said to exist), not of an infinite thing
    (P21/P22 of Pars I would make it necessarily always exist —
    absurd by A1').

    Mechanisation: for every human mind `m` there is an idea `i` of a
    singular thing `x` such that `i` pertains to the essence of `m`
    (D2's pertinence — "primum quod … esse constituit" as the
    constitution relation), with the in-God halves derived (P15).

    §5 hypothesis `hconstituiturIdea` (GAP-40): the demonstratio's
    leap — from "the essence of man is constituted by modes of
    thinking (A2'), of which the idea is prior in nature (A3')" to
    "the human mind's actual being is constituted BY an idea whose
    object is a singular thing" — needs the idea/ideatum machinery
    (GAP-34's family: the idea's object-directedness and the
    idea-priority step) plus the D2 constitution tie the register
    cannot derive (`pertinetEssentiae` is unconstrained vocabulary).
    The two exclusion steps ride 2p8c's duration machinery and the
    infinite-mode machinery respectively — also GAP-40's family.

    **The identity-vs-representation question, named (GAP-40)** —
    interpretive readings and kernel facts in separate sentences:
    (i) KERNEL FACT: the identity reading — the human mind IS the
    idea of the body — is not derivable from the register;
    kernel-witnessed by `pointwiseIdentityFails`
    (`Models/ParallelismBench.lean`: a full-register world where a
    thing and its idea are distinct).
    (ii) TEXTUAL FACT: the identity phrasing is NOT carried by the
    source files at 2p8–2p13 (verified: the string *"mens humana idea
    corporis humani est"* does not occur in `texts/ethica2_la.txt` at
    these markers; the nearest textual anchors of the identity claim
    are 2p7s' *"una eademque est res"* and the downstream 2p21–2p23
    idea-ideæ arc).
    (iii) ENCODED READING: what the demonstratio itself supports is
    the constitution/representation reading — the mind's actual being
    is constituted BY an idea of a singular existing thing, encoded
    via `pertinetEssentiae i m` (D2). This is the reading mechanised
    here; the identity reading is NOT encoded and travels as GAP-40's
    named open reading, awaiting the ideaOf-individuation machinery
    (GAP-34's family) that would be needed to state it as more than a
    hypothesis.

    Pricing options considered for the bridge (recorded per the
    pricing discipline):
    (a) *Identity encoding* (`∃ i x, m = i ∧ ideaOf i x ∧
        ResSingularis x`) — rejected: not supported by the
        demonstratio (the text concludes constitution, not identity)
        and not statable as anything but a priced hypothesis with
        the identity read into it.
    (b) *Constitution encoding via D2* (`pertinetEssentiae i m`) —
        CHOSEN: the demonstratio's own vocabulary ("esse constituit",
        2p10c's "constitui").
    (c) *Object-only encoding* (`ideaOf i x` without the pertinence
        tie) — rejected: under-delivers "primum quod … esse
        constituit" (the constitution half is the proposition's
        content, not the mere object-directedness).

    NOT carried (disclosed): "actu existentis" is carried by
    `ResSingularis` via D7's own "determinatam habent existentiam"
    clause (the D7 flattening disclosed at its row); the "nihil aliud
    est quam" strength is carried by the constitution tie, not by an
    identity. Scholium (row 2p11n) deferred: *"Hic sine dubio
    lectores hærebunt multaque comminiscentur …"* (Elwes: "Here, I
    doubt not, readers will come to a stand …") — the reader-patience
    note, nothing to formalise. -/
theorem prop_211_humanMindConstitutedByIdea (hexists : ∃ g : Thing, IsGod g)
    (hconstituiturIdea : ∀ m : Thing, Mens m →
      ∃ i x : Thing, Idea i ∧ ideaOf i x ∧ ResSingularis x ∧
        pertinetEssentiae i m)
    (m : Thing) (hm : Mens m) :
    InGod hexists m ∧
    ∃ i x : Thing, Idea i ∧ ideaOf i x ∧ ResSingularis x ∧
      pertinetEssentiae i m ∧ InGod hexists i ∧ InGod hexists x := by
  obtain ⟨i, x, hIdea, hof, hres, hper⟩ := hconstituiturIdea m hm
  exact ⟨prop_15_omneInDeo hexists m,
    ⟨i, x, hIdea, hof, hres, hper,
      prop_15_omneInDeo hexists i, prop_15_omneInDeo hexists x⟩⟩

/-- **Prop. II.11, Corollary** — the human mind is part of the infinite
    intellect of God (registry row 2p11c).

    LA: *Hinc sequitur mentem humanam partem esse infiniti intellectus
    Dei ac proinde cum dicimus mentem humanam hoc vel illud percipere,
    nihil aliud dicimus quam quod Deus non quatenus infinitus est sed
    quatenus per naturam humanæ mentis explicatur …*

    EN (Elwes): "Hence it follows, that the human mind is part of the
    infinite intellect of God; thus when we say, that the human mind
    perceives this or that, we make the assertion, that God has this
    or that idea, not in so far as he is infinite, but in so far as he
    is displayed through the nature of the human mind …"

    Mechanisation (the coverage half): every human mind falls within
    the infinite intellect's coverage — `caditIntellectumInfinitum m`.
    DERIVED: P15 (the mind is in God) + the A31 coverage field — the
    same two-step hub route as prop_23. The "pars infiniti
    intellectus" reading is flattened to the coverage predicate: A31's
    field is the register's only infinite-intellect machinery (GAP-24),
    and no part-whole relation over intellects exists at this layer
    (disclosed).

    NOT carried (disclosed): the adequate/inadequate perception halves
    ("quatenus humanæ mentis essentiam constituit … inadæquate
    percipere") — the adequacy machinery is D4/GAP-34's family; the
    quatenus attribution is GAP-18(b)'s. Quoted, not encoded. -/
theorem prop_211c_mindWithinInfiniteIntellect (hexists : ∃ g : Thing, IsGod g)
    (m : Thing) (_hm : Mens m) : caditIntellectumInfinitum m :=
  CausalAxioms.ax_inGod_under_infinite_intellect hexists m
    (prop_15_omneInDeo hexists m)

/-! ## Propositio II.11, Scholium — quoted, not formalised (row 2p11n)

  LA: *Hic sine dubio lectores hærebunt multaque comminiscentur quæ
  moram injiciant et hac de causa ipsos rogo ut lento gradu mecum
  pergant nec de his judicium ferant donec omnia perlegerint.*
  EN (Elwes): "Here, I doubt not, readers will come to a stand, and
  will call to mind many things which will cause them to hesitate; I
  therefore beg them to accompany me slowly, step by step, and not to
  pronounce on my statements, till they have read to the end."
  The reader-patience note — nothing to formalise (the 1p19n
  pattern). -/

end prop_211

/-! ### Propositio II.12 -/

section prop_212
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.12** — whatsoever comes to pass in the object of the
    idea constituting the human mind must be perceived by the human
    mind; if the object be a body, nothing can take place in that body
    without being perceived by the mind (registry row 2p12).

    LA: *Quicquid in objecto ideæ humanam mentem constituentis
    contingit, id ab humana mente debet percipi sive ejus rei dabitur
    in mente necessario idea hoc est si objectum ideæ humanam mentem
    constituentis sit corpus, nihil in eo corpore poterit contingere
    quod a mente non percipiatur.*
    EN (Elwes): "Whatsoever comes to pass in the object of the idea,
    which constitutes the human mind, must be perceived by the human
    mind, or there will necessarily be an idea in the human mind of
    the said occurrence.  That is, if the object of the idea
    constituting the human mind be a body, nothing can take place in
    that body without being perceived by the mind."

    Demonstratio (quoted): *Quicquid enim in objecto cujuscunque ideæ
    contingit, ejus rei datur necessario in Deo cognitio (per
    corollarium propositionis 9 hujus) quatenus ejusdem objecti idea
    affectus consideratur hoc est (per propositionem 11 hujus) quatenus
    mentem alicujus rei constituit … ejus rei cognitio erit necessario
    in mente sive mens id percipit.* — the demonstratio's route is
    2p9c + 2p11 + 2p11c: God's cognition of what happens in the
    object, scoped to HIS constituting the mind, IS the mind's
    perception.

    Mechanisation: for every human mind `m`, every affection `f` of a
    body `c` whose idea pertains to the essence of `m` is perceived —
    `percipitur f` — packaged with the derived halves: the affection
    is in God (P15) and has its idea in God (2p3's machinery through
    the hub).

    §5 hypothesis `hmindpercipit` (GAP-40): the demonstratio's final
    step — from "God's cognition quatenus constituting the mind" to
    "the mind perceives" — is the perceiver bridge, the exact
    idea/ideatum + perception-as-idea machinery GAP-34's family
    prices (the A4'' disclosure already named it: "the perceiver
    machinery … is 2p12–2p19 territory"). Priced here as the §5
    hypothesis of exactly the needed shape.

    Pricing options considered for the bridge (recorded per the
    pricing discipline):
    (a) *Derive from 2p7's bridges + 2p9c* — the demonstratio's own
        route; rejected as the encoding: it would additionally need
        the idea-side order lifted between ideas and affections and
        the idea/ideatum agreement (GAP-34) — machinery absent, so
        the "derivation" would be a priced bridge in hypothesis
        clothing.
    (b) *The perceiver bridge as one §5 hypothesis of the needed
        shape* — CHOSEN: minimal surface, the shortfall named at the
        typing point (the `hpersist`/`hideaObj` precedent).
    (c) *Section III axiom on `CausalAxioms`* — rejected on the
        A27-precedent test: not structural (the demonstratio's route
        is per-mind), and a class field would commit every causal
        world to the perception claim unconditionally.

    The `Corpus c` hypothesis is kept underscored for textual
    fidelity to the conditional ("si objectum … sit corpus") though
    the derivation does not use it (the kept-but-unused-hypothesis
    precedent; `afficitur c f` already fixes `c`'s body role
    contextually).

    Scholium (row 2p12n, deferred): *Hæc propositio patet etiam et
    clarius intelligitur ex scholio propositionis 7 hujus, quod vide.*
    (Elwes: "This proposition is also evident, and is more clearly to
    be understood from II. vii., which see.") — a cross-reference
    only; deferred. -/
theorem prop_212_objectPerceived (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (hmindpercipit : ∀ c f m : Thing, Mens m → afficitur c f →
      (∃ i : Thing, Idea i ∧ ideaOf i c ∧ pertinetEssentiae i m) →
      percipitur f)
    (c f m : Thing) (_hcorpus : Corpus c) (haff : afficitur c f)
    (hm : Mens m)
    (hconst : ∃ i : Thing, Idea i ∧ ideaOf i c ∧ pertinetEssentiae i m) :
    percipitur f ∧ InGod hexists f ∧
    ∃ k : Thing, Idea k ∧ ideaOf k f ∧ InGod hexists k :=
  ⟨hmindpercipit c f m hm haff hconst,
   prop_15_omneInDeo hexists f,
   prop_23_ideasOfFollowers hexists hideaform f⟩

end prop_212

/-! ### Propositio II.13 -/

section prop_213
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.13** — the object of the idea constituting the human
    mind is the body, a certain mode of extension actually existing,
    and nothing else (registry row 2p13).

    LA: *Objectum ideæ humanam mentem constituentis est corpus sive
    certus extensionis modus actu existens et nihil aliud.*
    EN (Elwes): "The object of the idea constituting the human mind is
    the body, in other words a certain mode of extension which
    actually exists, and nothing else."

    Demonstratio (quoted, opening): *Si enim corpus non esset humanæ
    mentis objectum, ideæ affectionum corporis non essent in Deo (per
    corollarium propositionis 9 hujus) quatenus mentem nostram sed
    quatenus alterius rei mentem constitueret … atqui (per axioma 4
    hujus) ideas affectionum corporis habemus. Ergo objectum ideæ
    humanam mentem constituentis est corpus idque (per propositionem
    11 hujus) actu existens.* — then the "nihil aliud" half: any other
    object would yield ideas of its effects in the mind (P36 route +
    2p12), but (A5') there is no such idea.

    Mechanisation: for every human mind `m` there is a body `b` — a
    singular thing (D7's "determinatam habent existentiam" carries the
    "actu existens" reading, the D7 flattening disclosed at its row) —
    such that the body is in God (derived, P15) and EVERY idea
    pertaining to the essence of `m` has that body as its object (the
    "nihil aliud" half as the uniqueness of the constituting object:
    no constituting idea with a different object).

    §5 hypothesis `hmindobject` (GAP-40, pricing GAP-34's family):
    the demonstratio's two steps both exceed the register: (i) the
    positive half ("the object is the body") needs the
    idea/ideatum machinery to fix WHICH body is the mind's object
    (the A4' datum "ideas affectionum corporis habemus" fixes it
    textually, but nothing in the register derives the tie);
    (ii) the negative half ("et nihil aliud") needs the P36-route +
    A5' chain lifted into the idea layer (the A5' datum is stated
    about our perceptions, not about the mind's constituting ideas).
    Priced as the §5 hypothesis of the needed shape: a body that is
    the object of every essence-pertaining idea of the mind.

    **The identity-vs-representation question, continued (GAP-40,
    named)** — interpretive readings and kernel facts in separate
    sentences: (i) KERNEL FACT: the identity reading — the mind IS
    the idea of this body — is not derivable from the register
    (kernel-witnessed: `pointwiseIdentityFails`,
    `Models/ParallelismBench.lean`). (ii) TEXTUAL FACT: 2p13 states
    the OBJECT relation ("objectum … est corpus"), not an identity;
    the demonstratio concludes object-hood both ways (positive and
    "nihil aliud"). (iii) ENCODED READING: the representation/constitution
    reading — the constituting idea's object is the body and nothing
    else; the identity reading is NOT encoded (GAP-40's named open
    reading, GAP-34's family the named prerequisite).

    NOT carried (disclosed): the corollary ("hominem mente et corpore
    constare", row 2p13c, deferred) — the composite-individuum
    machinery (D7's aggregate clause, deliberately unanalysed; Elwes
    omits this corollary, so the row carries the Latin anchor only);
    the scholium (row 2p13n, deferred) — the union explanation, the
    mind-superiority passage, and the transition into the physical
    interlude ("Eam autem hic explicare nec possum … Hoc tamen in
    genere dico quo corpus aliquod reliquis aptius est ad plura simul
    agendum vel patiendum, eo ejus mens reliquis aptior est ad plura
    simul percipiendum …") — the aptitude comparisons are
    reality-measure territory (row 1p9 / decision D5's family) and
    the body-nature machinery is the postulates' (GAP-41). -/
theorem prop_213_mindObjectIsBody (hexists : ∃ g : Thing, IsGod g)
    (hmindobject : ∀ m : Thing, Mens m →
      ∃ b : Thing, Corpus b ∧ ResSingularis b ∧
        ∀ i : Thing, Idea i → pertinetEssentiae i m → ideaOf i b)
    (m : Thing) (hm : Mens m) :
    ∃ b : Thing, Corpus b ∧ ResSingularis b ∧ InGod hexists b ∧
      ∀ i : Thing, Idea i → pertinetEssentiae i m → ideaOf i b := by
  obtain ⟨b, hcorp, hres, huniv⟩ := hmindobject m hm
  exact ⟨b, hcorp, hres, prop_15_omneInDeo hexists b, huniv⟩

/-! ## Propositio II.13, Corollarium & Scholium — quoted, not formalised

  Corollary (row 2p13c, deferred). LA: *Hinc sequitur hominem mente et
  corpore constare et corpus humanum prout ipsum sentimus existere.*
  EN: Elwes OMITS this corollary (his text runs from the Prop. XIII
  proof directly to the Note) — the row carries the Latin anchor only
  (the 2p1n precedent). "Consists of mind and body" needs the
  composite-individuum machinery (D7's aggregate clause, deliberately
  unanalysed) plus the mind-body co-individuation (`inEodemIndividuo`
  over the pair); deferred.

  Scholium (row 2p13n, deferred). LA (opening): *Ex his non tantum
  intelligimus mentem humanam unitam esse corpori sed etiam quid per
  mentis et corporis unionem intelligendum sit …* EN (Elwes): "We thus
  comprehend, not only that the human mind is united to the body, but
  also the nature of the union between mind and body. …" — the
  adequate-knowledge-of-the-body condition, the animation gradation
  ("omnia quamvis diversis gradibus animata tamen sunt"), and the
  aptitude comparisons (more fitted for acting/being affected ↔ more
  fitted for perceiving; depending on itself alone ↔ distinct
  comprehension) — the comparisons are reality-measure territory
  (row 1p9 / decision D5's family), the body-nature machinery is the
  postulates' (GAP-41); deferred (the 1p19n pattern). -/

end prop_213

/-! ### Propositio II.14 — the mind is apt to perceive very many things -/

section prop_214
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.14** — the human mind is apt to perceive very many
    things, and is the more apt the more its body can be disposed in
    many ways (registry row 2p14).

    LA: *Mens humana apta est ad plurima percipiendum et eo aptior quo
    ejus corpus pluribus modis disponi potest.*
    EN (Elwes): "The human mind is capable of perceiving a great number
    of things, and is so in proportion as its body is capable of
    receiving a great number of impressions."

    Demonstratio (quoted): *Corpus enim humanum (per postulata 3 et 6)
    plurimis modis a corporibus externis afficitur disponiturque ad
    corpora externa plurimis modis afficiendum. At omnia quæ in corpore
    humano contingunt (per propositionem 12 hujus) mens humana
    percipere debet; est ergo mens humana apta ad plurima percipiendum
    et eo aptior etc.*

    **PACKAGING+CONSUMES (dual label).** CONSUMES:
    `prop_212_objectPerceived` (real call, twice — *per propositionem 12
    hujus*), which supplies `percipitur f₁`, `InGod f₁` and the idea of
    `f₁` (and likewise for `f₂`) from 2p12's machinery. PRICED: §5
    bridge `hapta` (GAP-66) — when the body admits two distinct
    affections the mind is `aptaAdPluraPercipiendum`; "plurima" is
    carried by the two distinct witnesses `f₁ ≠ f₂` (the 2a4 "multis
    modis" two-witness precedent; no counting — GAP-8a's family). The
    demonstratio's own route (2p12's perception → aptitude) has no
    register step, so the bridge is the priced conclusion; option (b) of
    the 2p12 pricing pattern.
    **Postulates**: the demonstratio cites post. 3 and post. 6; the
    two-witness content of "plurimis modis … afficitur" IS the free
    hypotheses `haff₁`, `haff₂`, `hne` (afficitur c f₁ ∧ afficitur c f₂ ∧
    f₁ ≠ f₂). Post. 3's own `afficiturExterno` field and post. 6's
    `disponitPotest` are NOT called: neither is the relation 2p12's
    perception machinery runs on (`afficitur` is), and *disponitur ad* /
    *disponi potest* (passive) is not the active `disponitPotest`
    (disclosed; L5).
    **Not carried (disclosed, L7)**: the comparative clause *et eo
    aptior quo ejus corpus pluribus modis disponi potest* — no degree
    measure and no *quo … eo* correlative operator exist (the 2p13n
    aptitude-comparison note, row 1p9 / D5's family); the field
    `aptaAdPluraPercipiendum` carries the positive *apta ad plurima*
    limb only; the comparative is disclosed as unencoded.
    **VOCABULARY (L4)**: one new unary field `aptaAdPluraPercipiendum`,
    reconciled with Pars V's
    `aptiorAdResTertioCognitionisGenereIntelligendum` (P5p26) and Pars
    IV's `aptumRedditCorpusAdCorporaExternaPluribusModisAfficienda`
    (P4p38): distinct, no register tie.
    **NAME VS CONCLUSION (flagged, L11)**: the name states the aptitude;
    the conclusion conjoins the aptitude with the two perceived
    affections and the derived `InGod`/idea halves. No scholium or
    corollary at 2p14 (verified). Registry row 2p14. -/
theorem prop_214_mensAptaAdPluraPercipiendum
    (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (hmindpercipit : ∀ c f m : Thing, Mens m → afficitur c f →
      (∃ i : Thing, Idea i ∧ ideaOf i c ∧ pertinetEssentiae i m) →
      percipitur f)
    (hapta : ∀ m c : Thing, Mens m → CorpusHumanum c →
      (∃ f₁ f₂ : Thing, afficitur c f₁ ∧ afficitur c f₂ ∧ f₁ ≠ f₂) →
      aptaAdPluraPercipiendum m)
    (c f₁ f₂ m : Thing) (hc : Corpus c) (hhc : CorpusHumanum c) (hm : Mens m)
    (hconst : ∃ i : Thing, Idea i ∧ ideaOf i c ∧ pertinetEssentiae i m)
    (haff₁ : afficitur c f₁) (haff₂ : afficitur c f₂) (hne : f₁ ≠ f₂) :
    aptaAdPluraPercipiendum m ∧
      (percipitur f₁ ∧ InGod hexists f₁ ∧
        (∃ k : Thing, Idea k ∧ ideaOf k f₁ ∧ InGod hexists k)) ∧
      (percipitur f₂ ∧ InGod hexists f₂ ∧
        (∃ k : Thing, Idea k ∧ ideaOf k f₂ ∧ InGod hexists k)) := by
  obtain ⟨hp₁, hg₁, hk₁⟩ :=
    prop_212_objectPerceived hexists hideaform hmindpercipit c f₁ m hc haff₁ hm hconst
  obtain ⟨hp₂, hg₂, hk₂⟩ :=
    prop_212_objectPerceived hexists hideaform hmindpercipit c f₂ m hc haff₂ hm hconst
  exact ⟨hapta m c hm hhc ⟨f₁, f₂, haff₁, haff₂, hne⟩,
    ⟨hp₁, hg₁, hk₁⟩, ⟨hp₂, hg₂, hk₂⟩⟩

end prop_214

/-! ### Propositio II.15 — the idea of the mind is composite -/

section prop_215
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.15** — the idea which constitutes the formal being of the
    human mind is not simple, but composed of very many ideas (registry
    row 2p15).

    LA: *Idea quæ esse formale humanæ mentis constituit non est simplex
    sed ex plurimis ideis composita.*
    EN (Elwes): "The idea, which constitutes the actual being of the
    human mind, is not simple, but compounded of a great number of
    ideas."

    Demonstratio (quoted): *Idea quæ esse formale humanæ mentis
    constituit, est idea corporis (per propositionem 13 hujus) quod
    (per postulatum 1) ex plurimis valde compositis individuis
    componitur. At cujuscunque individui corpus componentis datur
    necessario (per corollarium propositionis 8 hujus) in Deo idea;
    ergo (per propositionem 7 hujus) idea corporis humani ex plurimis
    hisce partium componentium ideis est composita.*

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule
    8)**: no proposition is called. DERIVED: the constituting idea `i`
    with its object `x` (2p11's `hconstituiturIdea` shape, GAP-40
    pricing reused as hypothesis, with `CorpusHumanum x` — 2p13's body —
    the 2p15 bridge's premise); two distinct parts `p₁ ≠ p₂` of `x`
    (`hpartes` — post. 1's "plurimis individuis" lifted to the mind's
    object body, two-witness convention 2a4; post. 1's own
    `ax2post1_compositumExIndividuis` is not called: it speaks of a
    human body with two parts but does not tie that body to the mind's
    object `x`, so `hpartes` carries the tie, GAP-41); the idea of each
    part (2p8c's machinery: `hideaform` applied to `p₁`, `p₂` after the
    A31/P15 `caditIntellectumInfinitum` route, as at 2p3/2p22);
    `InGod i` (P15). PRICED: §5 bridge `hcomposita` (GAP-66) — the idea
    of the whole is `compositaExPluribusIdeis` when its object has the
    two parts and each part has its idea; 2p7/2p8c's composition step
    with no compositional primitive behind it.
    **Not carried (disclosed, L7)**: *non est simplex* — no simplicity
    predicate exists; the corrective *non simplex sed …* is read as the
    assertion of composition; post. 1's "valde compositum" (each part
    itself very composite) is unencoded (post 1's own disclosure,
    GAP-41); no part-of-idea relation exists (the composition is the
    unary field's reading, L8).
    **VOCABULARY (L4)**: one new unary field `compositaExPluribusIdeis`,
    distinct from `parsCorporis` (bodies only), `pertinetEssentiae` and
    `IdeaAdequata`: no register tie.
    **NAME VS CONCLUSION (flagged, L11)**: the name states the mind's
    idea is composite; the conclusion is the existential packaging with
    the part-ideas and the composition. No scholium or corollary at 2p15
    (verified). Registry row 2p15. -/
theorem prop_215_ideaMentisComposita
    (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (hconstituiturIdea : ∀ m : Thing, Mens m →
      ∃ i x : Thing, Idea i ∧ ideaOf i x ∧ CorpusHumanum x ∧
        pertinetEssentiae i m)
    (hpartes : ∀ x : Thing, CorpusHumanum x →
      ∃ p₁ p₂ : Thing, parsCorporis p₁ x ∧ parsCorporis p₂ x ∧ p₁ ≠ p₂)
    (hcomposita : ∀ i x p₁ p₂ j₁ j₂ : Thing, Idea i → ideaOf i x →
      parsCorporis p₁ x → parsCorporis p₂ x → p₁ ≠ p₂ →
      Idea j₁ → ideaOf j₁ p₁ → Idea j₂ → ideaOf j₂ p₂ →
      compositaExPluribusIdeis i)
    (m : Thing) (hm : Mens m) :
    ∃ i x p₁ p₂ j₁ j₂ : Thing,
      Idea i ∧ ideaOf i x ∧ CorpusHumanum x ∧ pertinetEssentiae i m ∧
      parsCorporis p₁ x ∧ parsCorporis p₂ x ∧ p₁ ≠ p₂ ∧
      Idea j₁ ∧ Idea j₂ ∧ ideaOf j₁ p₁ ∧ ideaOf j₂ p₂ ∧
      compositaExPluribusIdeis i ∧ InGod hexists i := by
  obtain ⟨i, x, hI, hof, hhc, hper⟩ := hconstituiturIdea m hm
  obtain ⟨p₁, p₂, hp₁, hp₂, hne⟩ := hpartes x hhc
  have hcad₁ : caditIntellectumInfinitum p₁ :=
    CausalAxioms.ax_inGod_under_infinite_intellect hexists p₁
      (prop_15_omneInDeo hexists p₁)
  obtain ⟨j₁, hj₁I, hj₁of⟩ := hideaform p₁ hcad₁
  have hcad₂ : caditIntellectumInfinitum p₂ :=
    CausalAxioms.ax_inGod_under_infinite_intellect hexists p₂
      (prop_15_omneInDeo hexists p₂)
  obtain ⟨j₂, hj₂I, hj₂of⟩ := hideaform p₂ hcad₂
  exact ⟨i, x, p₁, p₂, j₁, j₂, hI, hof, hhc, hper, hp₁, hp₂, hne,
    hj₁I, hj₂I, hj₁of, hj₂of,
    hcomposita i x p₁ p₂ j₁ j₂ hI hof hp₁ hp₂ hne hj₁I hj₁of hj₂I hj₂of,
    prop_15_omneInDeo hexists i⟩

end prop_215

/-! ### Propositio II.16 — the idea of a mode involves both natures -/

section prop_216
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.16** — the idea of every mode in which the human body is
    affected by external bodies must involve the nature of the human
    body and at the same time the nature of the external body (registry
    row 2p16).

    LA: *Idea cujuscunque modi quo corpus humanum a corporibus externis
    afficitur, involvere debet naturam corporis humani et simul
    naturam corporis externi.*
    EN (Elwes): "The idea of every mode, in which the human body is
    affected by external bodies, must involve the nature of the human
    body, and also the nature of the external body."

    Demonstratio (quoted): *Omnes enim modi quibus corpus aliquod
    afficitur ex natura corporis affecti et simul ex natura corporis
    afficientis sequuntur (per axioma 1 post corollarium lemmatis 3):
    quare eorum idea (per axioma 4 partis I) utriusque corporis
    naturam necessario involvet adeoque idea cujuscunque modi quo
    corpus humanum a corpore externo afficitur, corporis humani et
    corporis externi naturam involvit.*

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule
    8)**: the demonstratio's two steps are priced as two §5 bridges
    (GAP-66): `hinvolvitModus` — the mode `f` of an affected human body
    `c` (with external `y`) involves the nature of `c` and of `y` (the
    physical interlude's axiom 1 after lemma 3; the interlude's
    machinery is GAP-41's); `hinvolvitIdea` — the idea of a thing
    involves whatever the thing involves (Pars I A4's "cognitio
    effectus a causa dependet" step, Pars I row 1a4; not derivable from
    the register). DERIVED alongside: the idea `i` of `f` exists
    (`hideaform`, 2p3's machinery through the A31/P15 route); `InGod`
    of `f` and of `i` (P15); the two nature-involvements are the bridge
    instances.
    **Not carried (disclosed)**: *sequuntur … ex natura* (the modes'
    following-from both natures) has no consequence-relation slot at
    this layer and is carried by `hinvolvitModus`; the *simul* (at the
    same time) is the conjunction of the two natures, folded into the
    relation's reading (L7).
    **VOCABULARY (L4)**: one new binary field `involvitNaturam`
    (subject-first: the involving thing, then the nature involved),
    reconciled with `involvitEssentiamDei` (unary, 2p45),
    `involvitAffirmationem` (2p49) and `involvesExistence` (Pars I
    Def. I): distinct, no register tie — the relation inventory's
    PARTIAL *involvit* entry now has its nature-slot form (GAP-34's
    family carries the involvement's content).
    **NAME VS CONCLUSION (flagged, L11)**: the name states the idea's
    involvement of both natures; the conclusion is the existential
    packaging. Corollaries 2p16c1 and 2p16c2 deferred rows (quoted); no
    scholium at 2p16. Registry row 2p16. -/
theorem prop_216_ideaInvolvitNaturamUtriusque
    (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (hinvolvitModus : ∀ c f y : Thing, CorpusHumanum c → afficitur c f →
      ExternumAd y c → involvitNaturam f c ∧ involvitNaturam f y)
    (hinvolvitIdea : ∀ i f : Thing, Idea i → ideaOf i f →
      ∀ x : Thing, involvitNaturam f x → involvitNaturam i x)
    (c f y : Thing) (hc : CorpusHumanum c) (haff : afficitur c f)
    (hy : ExternumAd y c) :
    ∃ i : Thing, Idea i ∧ ideaOf i f ∧ involvitNaturam i c ∧
      involvitNaturam i y ∧ InGod hexists f ∧ InGod hexists i := by
  obtain ⟨hfc, hfy⟩ := hinvolvitModus c f y hc haff hy
  have hcad : caditIntellectumInfinitum f :=
    CausalAxioms.ax_inGod_under_infinite_intellect hexists f
      (prop_15_omneInDeo hexists f)
  obtain ⟨i, hIi, hofi⟩ := hideaform f hcad
  exact ⟨i, hIi, hofi,
    hinvolvitIdea i f hIi hofi c hfc, hinvolvitIdea i f hIi hofi y hfy,
    prop_15_omneInDeo hexists f, prop_15_omneInDeo hexists i⟩

end prop_216

/-! ## Propositio II.16, Corollaria — quoted, not formalised

  Corollary I (row 2p16c1, deferred). LA: *Hinc sequitur primo mentem
  humanam plurimorum corporum naturam una cum sui corporis natura
  percipere.* — deferred: the "plurimorum corporum … percipere"
  generalisation needs the collective route (GAP-42's family) and the
  per-mode idea-possession step; the mechanised 2p16 gives the
  single-mode involvement only.

  Corollary II (row 2p16c2, deferred). LA (opening): *Sequitur secundo
  quod ideæ quas corporum externorum habemus, magis nostri corporis
  constitutionem quam corporum externorum naturam indicant …* —
  deferred: the comparative *magis … quam* has no measure (GAP-66; the
  2p13n reality-measure note); the reference to the appendix of Part I
  is Part I's unmechanised appendix. -/

/-! ### Propositio II.17 — the external body is contemplated as present -/

section prop_217
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.17** — if the human body is affected in a way which
    involves the nature of some external body, the human mind will
    contemplate that external body as actually existing, or as present
    to itself, until the body is affected by an affection which excludes
    the existence or presence of that body (registry row 2p17).

    LA: *Si humanum corpus affectum est modo qui naturam corporis
    alicujus externi involvit, mens humana idem corpus externum ut actu
    existens vel ut sibi præsens contemplabitur donec corpus afficiatur
    affectu qui ejusdem corporis existentiam vel præsentiam secludat.*
    EN (Elwes): "If the human body is affected in a manner which involves
    the nature of any external body, the human mind will regard the said
    external body as actually existing, or as present to itself, until
    the human body be affected in such a way, as to exclude the existence
    or the presence of the said external body."

    Demonstratio (quoted): *Patet. Nam quamdiu corpus humanum sic
    affectum est tamdiu mens humana (per propositionem 12 hujus) hanc
    corporis affectionem contemplabitur hoc est (per propositionem
    præcedentem) ideam habebit modi actu existentis quæ naturam corporis
    externi involvit … adeoque mens (per corollarium I præcedentis)
    corpus externum ut actu existens vel ut præsens contemplabitur
    donec afficiatur etc.*

    **PACKAGING+CONSUMES (dual label).** CONSUMES:
    `prop_216_ideaInvolvitNaturamUtriusque` (real call — *per
    propositionem præcedentem*), whose conclusion supplies the idea `i`
    of the mode and `involvitNaturam i y` (derived from 2p16's two
    bridges). PRICED: §5 bridge `hcontemplatur` (GAP-66) — when the
    mind's body is affected by a mode whose idea involves `y`'s nature,
    and no affection of the body yet excludes `y`'s existence, the mind
    contemplates `y` as present (`utPraesensContemplatur m y`); 2p16's
    two bridges and `hideaform` pass through.
    **Not carried (disclosed)**: the *donec* as a temporal
    until/transition — no temporal operator and no state-change
    semantics (the 3p12/3p13 *donec* precedent); the negative condition
    "no excluding affection yet" is the *donec* content as a boundary
    condition `hseclud`, load-bearing in the bridge's shape (L7). *ut
    actu existens vel ut sibi præsens* — one regard
    (`utPraesensContemplatur`; Elwes "as actually existing, or as
    present to itself"); the "actu existens" half is the D7/
    `ResSingularis` flattening of 2p13 (disclosed, L8). 2p12 is
    mechanised (`prop_212_objectPerceived`) but NOT called: the
    demonstratio's 2p12 step is folded into `hcontemplatur`'s antecedent
    (the mind's perceiving of the affection is what the bridge asserts)
    (L5).
    **VOCABULARY (L4)**: one new binary field `utPraesensContemplatur`
    (subject-first), reconciled with `necessarioContemplatur` /
    `contingenterContemplatur` (2p44) and `subSpecieAeternitatis`
    (2p44c2): same contemplation family, distinct modes, no register
    tie. HOIST: `secluditExistentiam` moves from `Pars3World` to
    `Pars2World` (D26's rule — the word occurs in Pars II 2p17 and in
    Pars III 3p10/3p13; Pars III extends Pars II, so every Pars III
    consumer still resolves the field; row `ont3-secluditExistentiam`
    keeps its id with the lean ref now `Ethica.Pars2.secluditExistentiam`).
    **NAME VS CONCLUSION (flagged, L11)**: the name states the
    regarding-as-present; the conclusion conjoins it with the derived
    `InGod` halves. Corollary 2p17c and Scholium 2p17n deferred rows
    (quoted). Registry row 2p17. -/
theorem prop_217_contemplaturUtPraesens
    (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (hinvolvitModus : ∀ c f y : Thing, CorpusHumanum c → afficitur c f →
      ExternumAd y c → involvitNaturam f c ∧ involvitNaturam f y)
    (hinvolvitIdea : ∀ i f : Thing, Idea i → ideaOf i f →
      ∀ x : Thing, involvitNaturam f x → involvitNaturam i x)
    (hcontemplatur : ∀ c f y m i : Thing, Mens m → ExternumAd y c →
      Idea i → ideaOf i f → involvitNaturam i y →
      (∃ j : Thing, Idea j ∧ ideaOf j c ∧ pertinetEssentiae j m) →
      ¬ (∃ g : Thing, afficitur c g ∧ secluditExistentiam g y) →
      utPraesensContemplatur m y)
    (c f y m : Thing) (hc : CorpusHumanum c) (hm : Mens m)
    (hy : ExternumAd y c) (haff : afficitur c f)
    (hconst : ∃ j : Thing, Idea j ∧ ideaOf j c ∧ pertinetEssentiae j m)
    (hseclud : ¬ ∃ g : Thing, afficitur c g ∧ secluditExistentiam g y) :
    utPraesensContemplatur m y ∧ InGod hexists y ∧ InGod hexists f := by
  obtain ⟨i, hIi, hofi, _, hiy, _, _⟩ :=
    prop_216_ideaInvolvitNaturamUtriusque hexists hideaform hinvolvitModus
      hinvolvitIdea c f y hc haff hy
  exact ⟨hcontemplatur c f y m i hm hy hIi hofi hiy hconst hseclud,
    prop_15_omneInDeo hexists y, prop_15_omneInDeo hexists f⟩

end prop_217

/-! ## Propositio II.17, Corollarium & Scholium — quoted, not formalised

  Corollary (row 2p17c, deferred). LA (opening): *Mens corpora externa a
  quibus corpus humanum semel affectum fuit, quamvis non existant nec
  præsentia sint, contemplari tamen poterit velut præsentia essent.* —
  deferred: the trace / surface-change machinery (post. 5, GAP-41) and
  the repetition structure (*quoties … quoties*) are unencoded.

  Scholium (row 2p17n, deferred). LA (opening): *Videmus itaque qui
  fieri potest ut ea quæ non sunt veluti præsentia contemplemur, ut sæpe
  fit …* — the methodological note on the postulates and experience;
  quoted, not formalised (the 1p19n pattern). -/

/-! ### Propositio II.18 — imagining one, the mind recalls the other -/

section prop_218
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.18** — if the human body has once been affected by two or
    more bodies at the same time, when the mind afterwards imagines any
    of them it will straightway remember the others also (registry row
    2p18).

    LA: *Si corpus humanum a duobus vel pluribus corporibus simul
    affectum fuerit semel, ubi mens postea eorum aliquod imaginabitur,
    statim et aliorum recordabitur.*
    EN (Elwes): "If the human body has once been affected by two or more
    bodies at the same time, when the mind afterwards imagines any of
    them, it will straightway remember the others also."

    Demonstratio (quoted): *Mens (per corollarium præcedentis) corpus
    aliquod ea de causa imaginatur quia scilicet humanum corpus a
    corporis externi vestigiis eodem modo afficitur disponiturque ac
    affectum est cum quædam ejus partes ab ipso corpore externo fuerunt
    impulsæ sed (per hypothesin) corpus tum ita fuit dispositum ut mens
    duo simul corpora imaginaretur; ergo jam etiam duo simul
    imaginabitur atque mens ubi alterutrum imaginabitur, statim et
    alterius recordabitur.*

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule
    8)**: one §5 bridge, `hrecordatio` (GAP-66), carrying the
    association the demonstratio extracts from the hypothesis: after the
    body has once been affected by two bodies together, imagining either
    straightway recalls the other — both directions
    (*alterutrum … alterius*), so the conclusion is the pair of
    implications (imaginatur m y₁ → recordatur m y₂) ∧
    (imaginatur m y₂ → recordatur m y₁). DERIVED alongside: `InGod` of
    `y₁` and `y₂` (P15).
    **Not carried (disclosed, L7)**: *statim* (straightway) — no temporal
    operator (the `recordatur` field doc's own disclosure); *postea*
    (afterwards) is the second occurrence, a separate premise; *duobus
    vel pluribus* → two distinct witnesses `y₁ ≠ y₂` (the 2a4
    precedent); the *vestigia* / "eodem modo afficitur disponiturque"
    trace-machinery (post. 5, GAP-41) is inside the bridge. 2p17c (the
    corollary the demonstratio cites) is a deferred row, not mechanised:
    its conclusion (the formerly affecting bodies regarded as present)
    is not this theorem's associational step, so nothing is consumed
    (L5).
    **VOCABULARY (L4)**: one new three-place field `simulAffectumSemel`
    — body `c`, the two bodies `y₁`, `y₂` — with the temporal markers
    (*simul*, *semel*) carried in the name (the `simulAffecta`
    precedent); reconciled with Pars III's `simulAffecta m a b` (mind
    and affects; 3p14): distinct relations, no tie, and `simulAffecta`
    is NOT hoisted. HOIST: `imaginatur` and `recordatur` move from
    `Pars3World` to `Pars2World` (D26's rule — both occur in Pars II
    2p17s/2p18 and throughout Pars III; Pars III extends Pars II so every
    Pars III consumer still resolves them; rows ont3-imaginatur /
    ont3-recordatur keep their ids with lean refs now
    `Ethica.Pars2.imaginatur` / `Ethica.Pars2.recordatur`).
    *imaginatur*'s image-vs-content disclosure (Pars III row) stands.
    **NAME VS CONCLUSION (flagged, L11)**: the name states the
    imagination-then-recall pair; the conclusion is the two-directional
    implication pair plus the derived `InGod` halves. Scholium 2p18n
    (memory) deferred row (quoted). Registry row 2p18. -/
theorem prop_218_imaginaturDuoRecordatur
    (hexists : ∃ g : Thing, IsGod g)
    (hrecordatio : ∀ c m y₁ y₂ : Thing, Mens m → CorpusHumanum c →
      simulAffectumSemel c y₁ y₂ → y₁ ≠ y₂ →
      (imaginatur m y₁ → recordatur m y₂) ∧
      (imaginatur m y₂ → recordatur m y₁))
    (c m y₁ y₂ : Thing) (hc : CorpusHumanum c) (hm : Mens m)
    (hsim : simulAffectumSemel c y₁ y₂) (hne : y₁ ≠ y₂) :
    (imaginatur m y₁ → recordatur m y₂) ∧
      (imaginatur m y₂ → recordatur m y₁) ∧
      InGod hexists y₁ ∧ InGod hexists y₂ := by
  obtain ⟨h12, h21⟩ := hrecordatio c m y₁ y₂ hm hc hsim hne
  exact ⟨h12, h21, prop_15_omneInDeo hexists y₁, prop_15_omneInDeo hexists y₂⟩

end prop_218

/-! ## Propositio II.18, Scholium — quoted, not formalised

  Scholium (row 2p18n, deferred). LA (opening): *Hinc clare intelligimus
  quid sit memoria. Est enim nihil aliud quam quædam concatenatio
  idearum naturam rerum quæ extra corpus humanum sunt involventium quæ
  in mente fit secundum ordinem et concatenationem affectionum corporis
  humani …* — the definition of memory and the association's order
  (*secundum ordinem et concatenationem affectionum corporis humani*)
  exceed the layer: no memory relation, no ordering machinery; quoted
  (the 1p19n pattern). -/

/-! ### Propositio II.19 — the mind knows the body only through
           the ideas of the body's affections -/

section prop_219
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.19** — the human mind does not know the human body, and
    does not know it to exist, except through the ideas of the
    modifications whereby the body is affected (registry row 2p19).

    LA: *Mens humana ipsum humanum corpus non cognoscit nec ipsum
    existere scit nisi per ideas affectionum quibus corpus afficitur.*
    EN (Elwes): "The human mind has no knowledge of the body, and does
    not know it to exist, save through the ideas of the modifications
    whereby the body is affected."

    Demonstratio (quoted, opening and close): *Mens enim humana est
    ipsa idea sive cognitio corporis humani (per propositionem 13
    hujus) quæ (per propositionem 9 hujus) in Deo quidem est quatenus
    alia rei singularis idea affectus consideratur … At ideæ
    affectionum corporis in Deo sunt quatenus humanæ mentis naturam
    constituit sive mens humana easdem affectiones percipit (per
    propositionem 12 hujus) et consequenter (per propositionem 16
    hujus) ipsum corpus humanum idque (per propositionem 17 hujus) ut
    actu existens; percipit ergo eatenus tantum mens humana ipsum
    humanum corpus.*

    TEXTUAL FACT, then KERNEL FACT, in separate sentences (the P2p7
    lesson): (i) this demonstratio is the first marker downstream of
    the 2p8–2p13 arc carrying the identity phrasing verbatim — *mens
    humana est ipsa idea sive cognitio corporis humani* (Elwes: "the
    human mind is the very idea or knowledge of the human body"),
    attributed to 2p13; GAP-40's textual survey covered only 2p8–2p13,
    where the phrasing is indeed absent. (ii) The identity is NOT
    derivable from the register — kernel-witnessed by
    `pointwiseIdentityFails` (`Models/ParallelismBench.lean`); it
    travels as GAP-40's named open reading (GAP-34's family the
    prerequisite), NOT as an encoding, and the mechanisation below
    consumes only the perception machinery.

    Mechanisation: the mind's perceptual access to its object body is
    EXACTLY the affection route — the two directions of "nisi per
    ideas affectionum":
    - the perception half (DERIVED): every affection of the object
      body is perceived — 2p12's machinery (`hmindpercipit`, GAP-40's
      pricing reused), with the in-God and idea-in-God halves (P15 +
      2p3's machinery through the hub);
    - the only-through half (§5 `hmediata`, GAP-42): the mind's
      perception of the body itself routes through a perceived
      affection — the demonstratio's "percipit ergo eatenus tantum"
      boundary, read as the biconditional
      `percipitur c ↔ ∃ f, afficitur c f ∧ percipitur f`; the
      biconditional's instance in the conclusion is the priced half,
      packaged with the derived halves (the 2p11 packaging precedent).

    Flattening (disclosed): "mens … corpus cognoscit" (the mind KNOWS
    the body) is read in the `percipitur` vocabulary — `percipitur c`,
    the body's being perceived: the register has no binary
    knows-predicate, and the A4'/A5' perceiver scope ("we perceive",
    2a4/2a5) IS the human mind's perceiving on the 2p12–2p19 reading —
    the same felt-perception primitive 2a4/2a5 disclose. The
    ONE-affection existential flattens "per ideas affectionum" (through
    the affection-IDEAS, collectively — the idea-indexed collective
    route is GAP-42's resolution path). "Nec ipsum existere scit" (nor
    does it know it to exist) is unstatable — no existence predicate
    (2p8's precedent, disclosed).

    §5 hypothesis `hmediata` (GAP-42, pricing options):
    (a) *Derive from 2p7's bridges + 2p9* — the demonstratio's own
        route; rejected: it needs the idea/ideatum agreement (GAP-34)
        to read the idea-side order between the body-idea and the
        affection-ideas, so the "derivation" would be a priced bridge
        in hypothesis clothing (the 2p12 option-(a) precedent).
    (b) *The mediation biconditional as one §5 hypothesis of the
        demonstratio's own "eatenus tantum" shape* — CHOSEN.
    (c) *Section III axiom on `CausalAxioms`* — rejected on the
        A27-precedent test (per-mind, not structural; would commit
        every causal world unconditionally).

    NOT carried (disclosed): the demonstratio's 2p9 quatenus-chain and
    its postulate-4 citation enter only through the priced bridge;
    2p16/2p17 (the affection-idea's involving the body's nature as
    actually existing) are downstream rows, not consumed here. -/
theorem prop_219_mindKnowsBodyOnlyThroughAffections
    (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (hmindpercipit : ∀ c f m : Thing, Mens m → afficitur c f →
      (∃ i : Thing, Idea i ∧ ideaOf i c ∧ pertinetEssentiae i m) →
      percipitur f)
    (hmediata : ∀ c m : Thing, Mens m →
      (∃ i : Thing, Idea i ∧ ideaOf i c ∧ pertinetEssentiae i m) →
      (percipitur c ↔ ∃ f : Thing, afficitur c f ∧ percipitur f))
    (c f m : Thing) (_hcorpus : Corpus c) (haff : afficitur c f)
    (hm : Mens m)
    (hconst : ∃ i : Thing, Idea i ∧ ideaOf i c ∧ pertinetEssentiae i m) :
    percipitur f ∧ InGod hexists f ∧
    (∃ k : Thing, Idea k ∧ ideaOf k f ∧ InGod hexists k) ∧
    (percipitur c ↔ ∃ f' : Thing, afficitur c f' ∧ percipitur f') :=
  ⟨hmindpercipit c f m hm haff hconst,
   prop_15_omneInDeo hexists f,
   prop_23_ideasOfFollowers hexists hideaform f,
   hmediata c m hm hconst⟩

end prop_219

/-! ### Propositio II.20 — the idea of the mind is in God -/

section prop_220
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.20** — the idea or knowledge of the human mind is also
    in God, following and referred to God in the same manner as the
    idea or knowledge of the human body (registry row 2p20).

    LA: *Mentis humanæ datur etiam in Deo idea sive cognitio quæ in Deo
    eodem modo sequitur et ad Deum eodem modo refertur ac idea sive
    cognitio corporis humani.*
    EN (Elwes): "The idea or knowledge of the human mind is also in
    God, following in God in the same manner, and being referred to
    God in the same manner, as the idea or knowledge of the human
    body."

    Demonstratio (quoted, opening): *Cogitatio attributum Dei est (per
    propositionem 1 hujus) adeoque (per propositionem 3 hujus) tam ejus
    quam omnium ejus affectionum et consequenter (per propositionem 11
    hujus) mentis etiam humanæ debet necessario in Deo dari idea.*

    Mechanisation: for every mind `m` there is in God an idea whose
    object is `m` — the IDEA-IDEÆ machinery (2p21n's "idea ideæ"
    territory) — packaged with the mind itself in God and BOTH the
    mind-idea and the mind caused by God.

    DERIVED, not priced: the idea-of-the-mind is 2p3's machinery
    applied to the mind itself — the mind is a Thing, in God (P15) and
    within the infinite intellect's sphere (the A31 field), so
    `hideaform` yields its idea (the dead-antecedent absorption
    precedent: the demonstratio's "consequenter (per propositionem 11
    hujus)" routes through the mind's being a mode of thought, which
    the coverage subsumes). The caused halves are the P29 machinery
    (2p9's own theorem shape).

    NOT carried (disclosed): the "eodem modo … sequitur et refertur"
    clause as a relation BETWEEN the two ideas' modes of reference —
    the attribute/idea-indexed causal attribution is GAP-18(b)'s plus
    GAP-34's machinery; the shared-cause half (both caused by God) is
    what the register delivers. -/
theorem prop_220_ideaOfMindInGod
    (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      Cause (god hexists) x)
    (m : Thing) (_hm : Mens m) :
    InGod hexists m ∧
    ∃ i : Thing, Idea i ∧ ideaOf i m ∧ InGod hexists i ∧
      Cause (god hexists) i ∧ Cause (god hexists) m := by
  obtain ⟨i, hIdea, hof, hInG⟩ := prop_23_ideasOfFollowers hexists hideaform m
  exact ⟨prop_15_omneInDeo hexists m,
    ⟨i, hIdea, hof, hInG,
      (prop_29_allDeterminedByDivineNature hexists hbridge i).2,
      (prop_29_allDeterminedByDivineNature hexists hbridge m).2⟩⟩

end prop_220

/-! ### Propositio II.21 — the idea of the mind united to the mind -/

section prop_221
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.21** — the idea of the mind is united to the mind in the
    same way as the mind is united to the body (registry row 2p21).

    LA: *Hæc mentis idea eodem modo unita est menti ac ipsa mens unita
    est corpori.*
    EN (Elwes): "This idea of the mind is united to the mind in the
    same way as the mind is united to the body."

    Demonstratio (quoted): *Mentem unitam esse corpori ex eo ostendimus
    quod scilicet corpus mentis sit objectum (vide propositiones 12 et
    13 hujus) adeoque per eandem illam rationem idea mentis cum suo
    objecto hoc est cum ipsa mente eodem modo unita esse debet ac ipsa
    mens unita est corpori.*

    Mechanisation: the UNION relation IS the object-relation — the
    demonstratio's own identification ("mentem unitam esse corpori ex
    eo … quod corpus mentis sit objectum"). The theorem juxtaposes the
    two unions: the mind's constituting idea pertains to `m` with the
    body as its object (2p11's `hconstituiturIdea` + 2p13's
    `hmindobject` pricings, GAP-40, reused), and the idea OF the mind
    has the mind as its object (DERIVED — 2p20's machinery applied to
    `m`, the idea-ideæ level). The "eodem modo" is carried by the
    shared relation shape, not by a new commitment.

    NOT carried (disclosed): the "eodem modo" as a relation BETWEEN the
    two unions (whatever further identity the two unions might share)
    is not mechanisable beyond the object-tie reading — the union is
    the object tie itself; the scholium's identity claim (*mentis idea
    et ipsa mens una eademque est res*) is quoted-not-formalised (row
    2p21n) — kernel fact, separate sentence: the identity is not
    derivable from the register (`pointwiseIdentityFails`,
    `Models/ParallelismBench.lean`); the scholium's regress ("simulac
    enim quis aliquid scit … et sic in infinitum") is the idea-ideæ
    regress, derivable level-by-level from 2p20's machinery and not
    stated here. -/
theorem prop_221_ideaOfMindUnitedToMind
    (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (hconstituiturIdea : ∀ m : Thing, Mens m →
      ∃ i x : Thing, Idea i ∧ ideaOf i x ∧ ResSingularis x ∧
        pertinetEssentiae i m)
    (hmindobject : ∀ m : Thing, Mens m →
      ∃ b : Thing, Corpus b ∧ ResSingularis b ∧
        ∀ i : Thing, Idea i → pertinetEssentiae i m → ideaOf i b)
    (m : Thing) (hm : Mens m) :
    ∃ i j b : Thing, Idea i ∧ Idea j ∧ pertinetEssentiae i m ∧
      ideaOf i b ∧ ideaOf j m ∧
      Corpus b ∧ ResSingularis b ∧
      InGod hexists i ∧ InGod hexists j ∧ InGod hexists b := by
  obtain ⟨i, _x, hIdea, _hofx, _hresx, hper⟩ := hconstituiturIdea m hm
  obtain ⟨b, hcorp, hres, huniv⟩ := hmindobject m hm
  obtain ⟨j, hIdeaJ, hofJ, hInGJ⟩ := prop_23_ideasOfFollowers hexists hideaform m
  exact ⟨i, j, b, hIdea, hIdeaJ, hper, huniv i hIdea hper, hofJ,
    hcorp, hres, prop_15_omneInDeo hexists i, hInGJ,
    prop_15_omneInDeo hexists b⟩

/-! ## Propositio II.21, Scholium — quoted, not formalised (row 2p21n)

  LA (opening): *Hæc propositio longe clarius intelligitur ex dictis in
  scholio propositionis 7 hujus; ibi enim ostendimus corporis ideam et
  corpus hoc est (per propositionem 13 hujus) mentem et corpus unum et
  idem esse individuum quod jam sub cogitationis jam sub extensionis
  attributo concipitur; quare mentis idea et ipsa mens una eademque
  est res quæ sub uno eodemque attributo nempe cogitationis
  concipitur.*
  EN (Elwes): "This proposition is comprehended much more clearly from
  what we have said in the note to II. vii. We there showed that the
  idea of body and body, that is, mind and body, are one and the same
  individual conceived now under the attribute of thought, now under
  the attribute of extension; wherefore the idea of the mind and the
  mind itself are one and the same thing, which is conceived under one
  and the same attribute, namely, thought."

  Structure (the 1p19n pattern — quoted, not formalised): the
  scholium's identity claim — the idea of the mind and the mind itself
  are one and the same thing — is the pointwise identity reading at
  the idea-ideæ level. Kernel fact, separate sentence: not derivable
  from the register (`pointwiseIdentityFails`,
  `Models/ParallelismBench.lean` — a full-register world where a thing
  and its idea are distinct); the identity is GAP-40's named open
  reading, GAP-34's family the named prerequisite. The scholium's
  regress ("et sic in infinitum") is the idea-ideæ regress — derivable
  level-by-level from 2p20's machinery, not stated; "Sed de his
  postea" marks the deferral Spinoza himself makes. -/

end prop_221

/-! ### Propositio II.22 — the mind perceives the ideas of
           the modifications -/

section prop_222
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.22** — the human mind perceives not only the
    modifications of the body, but also the ideas of such
    modifications (registry row 2p22).

    LA: *Mens humana non tantum corporis affectiones sed etiam harum
    affectionum ideas percipit.*
    EN (Elwes): "The human mind perceives not only the modifications
    of the body, but also the ideas of such modifications."

    Demonstratio (quoted, opening): *Affectionum idearum ideæ in Deo
    eodem modo sequuntur et ad Deum eodem modo referuntur ac ipsæ
    affectionum ideæ; quod eodem modo demonstratur ac propositio 20
    hujus. At ideæ affectionum corporis in mente humana sunt (per
    propositionem 12 hujus) hoc est (per corollarium propositionis 11
    hujus) in Deo quatenus humanæ mentis essentiam constituit; ergo
    harum idearum ideæ in Deo erunt quatenus humanæ mentis cognitionem
    sive ideam habet hoc est (per propositionem 21 hujus) in ipsa
    mente humana …*

    Mechanisation: for every affection `f` of the object body `c`, the
    mind perceives `f` (DERIVED — 2p12's machinery, GAP-40's pricing
    reused) AND perceives the IDEA of `f` (§5 `hmindpercipitIdeas`):
    there is an idea `k'` of `f` (derived — 2p3's machinery applied to
    the affection) and an idea-of-idea `k''` of `k'` (derived — the
    same machinery one level up, 2p21n's "idea ideæ" regress
    territory; the regress is derivable level-by-level, two levels
    stated), both in God, and `k'` is perceived.

    §5 hypothesis `hmindpercipitIdeas` (GAP-42, pricing options):
    (a) *Derive from 2p21's union + 2p20's same-manner clause* — the
        demonstratio's own route; rejected: it needs the idea/ideatum
        agreement (GAP-34) to read "the ideas of these ideas in God
        quatenus he has the idea of the human mind" as "in the mind
        itself, perceived" — a priced bridge in hypothesis clothing
        (the 2p12 option-(a) precedent).
    (b) *The idea-ideæ perceiver bridge as one §5 hypothesis of the
        needed shape* — CHOSEN.
    (c) *Section III axiom on `CausalAxioms`* — rejected on the
        A27-precedent test (per-mind, not structural).

    Flattening (disclosed): "in ipsa mente" (in the mind itself) is
    read as the mind PERCEIVING the idea (`percipitur k'`) — the
    proposition's own verb ("percipit"); the `pertinetEssentiae`
    reading of idea-membership is GAP-42's resolution-path
    alternative. -/
theorem prop_222_mindPerceivesAffectionIdeas
    (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (hmindpercipit : ∀ c f m : Thing, Mens m → afficitur c f →
      (∃ i : Thing, Idea i ∧ ideaOf i c ∧ pertinetEssentiae i m) →
      percipitur f)
    (hmindpercipitIdeas : ∀ c f k m : Thing, Mens m → afficitur c f →
      Idea k → ideaOf k f →
      (∃ i : Thing, Idea i ∧ ideaOf i c ∧ pertinetEssentiae i m) →
      percipitur k)
    (c f m : Thing) (_hcorpus : Corpus c) (haff : afficitur c f)
    (hm : Mens m)
    (hconst : ∃ i : Thing, Idea i ∧ ideaOf i c ∧ pertinetEssentiae i m) :
    percipitur f ∧ InGod hexists f ∧
    ∃ k' k'' : Thing, Idea k' ∧ Idea k'' ∧ ideaOf k' f ∧ ideaOf k'' k' ∧
      InGod hexists k' ∧ InGod hexists k'' ∧ percipitur k' := by
  have hpercF : percipitur f := hmindpercipit c f m hm haff hconst
  have hcaditF : caditIntellectumInfinitum f :=
    CausalAxioms.ax_inGod_under_infinite_intellect hexists f
      (prop_15_omneInDeo hexists f)
  obtain ⟨k', hIk', hof'⟩ := hideaform f hcaditF
  have hcaditK' : caditIntellectumInfinitum k' :=
    CausalAxioms.ax_inGod_under_infinite_intellect hexists k'
      (prop_15_omneInDeo hexists k')
  obtain ⟨k'', hIk'', hof''⟩ := hideaform k' hcaditK'
  exact ⟨hpercF, prop_15_omneInDeo hexists f,
    ⟨k', k'', hIk', hIk'', hof', hof'',
      prop_15_omneInDeo hexists k', prop_15_omneInDeo hexists k'',
      hmindpercipitIdeas c f k' m hm haff hIk' hof' hconst⟩⟩

end prop_222

/-! ### Propositio II.23 — the mind knows itself only through
           the ideas of the modifications -/

section prop_223
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.23** — the mind does not know itself, except in so far
    as it perceives the ideas of the modifications of the body
    (registry row 2p23).

    LA: *Mens se ipsam non cognoscit nisi quatenus corporis affectionum
    ideas percipit.*
    EN (Elwes): "The mind does not know itself, except in so far as it
    perceives the ideas of the modifications of the body."

    Demonstratio (quoted, close): *Deinde affectionum quibus corpus
    afficitur ideæ naturam ipsius corporis humani involvunt (per
    propositionem 16 hujus) hoc est (per propositionem 13 hujus) cum
    natura mentis conveniunt; quare harum idearum cognitio cognitionem
    mentis necessario involvet; at (per propositionem præcedentem)
    harum idearum cognitio in ipsa humana mente est; ergo mens humana
    eatenus tantum se ipsam novit.*

    Mechanisation: the mind's self-perception is EXACTLY the
    affection-idea perception — the two directions of "nisi":
    - the positive half: from a perceived affection-idea of the object
      body the mind perceives ITSELF — and the perceived witness `k'`
      is DERIVED (2p22's machinery: `hideaform` yields the idea of the
      affection; the idea-ideæ perceiver bridge yields its being
      perceived), not merely assumed;
    - the only-through half: the mind's self-perception routes through
      a perceived affection-idea — the priced bridge's forward
      direction, packaged with the derived halves (the 2p11 packaging
      precedent).
    Derived halves throughout: the mind in God (P15); the idea of the
    mind in God (2p20's machinery — the idea-ideæ level) and caused by
    God (the P29 route).

    §5 hypothesis `hselfpercipit` (GAP-42, pricing options):
    (a) *Derive from 2p20's same-manner clause + 2p19's mediation* —
        the demonstratio's own route; rejected: it needs the
        idea-of-mind / idea-of-body parallelism read as agreement
        (GAP-34's machinery) and 2p16's nature-involving step (a
        downstream row, not mechanised) — a priced bridge in
        hypothesis clothing (the 2p12 option-(a) precedent).
    (b) *The self-perception biconditional as one §5 hypothesis* —
        CHOSEN.
    (c) *Section III axiom on `CausalAxioms`* — rejected on the
        A27-precedent test (per-mind, not structural).

    The `hmindpercipit` hypothesis (2p12's perceiver bridge) is kept
    underscored for textual fidelity to the demonstratio's route (2p12
    feeds 2p22's machinery, which this theorem consumes) though the
    proof uses only the idea-ideæ bridge — the kept-but-unused
    hypothesis precedent.

    Flattening (disclosed): "mens se ipsam cognoscit" (the mind knows
    ITSELF) is read as `percipitur m` — the same felt-perception
    flattening as 2p19's, one level up. The demonstratio's negative
    half (the mind's own knowledge NOT referred to God quatenus
    constituting the mind's essence) is the unstatable quatenus
    attribution (GAP-18(b)), carried only through the bridge's shape.

    NOT carried (disclosed): 2p16's "affectionum ideæ naturam corporis
    involvunt" (the ideas of the affections involve the body's nature —
    the agreement-with-the-mind's-nature step via 2p13) is downstream
    territory, consumed only through the priced bridge; 2p21n's
    identity claim is quoted-not-formalised (row 2p21n) with the
    kernel fact (`pointwiseIdentityFails`) — GAP-40's named open
    reading. -/
theorem prop_223_mindKnowsItselfThroughAffectionIdeas
    (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      Cause (god hexists) x)
    (_hmindpercipit : ∀ c f m : Thing, Mens m → afficitur c f →
      (∃ i : Thing, Idea i ∧ ideaOf i c ∧ pertinetEssentiae i m) →
      percipitur f)
    (hmindpercipitIdeas : ∀ c f k m : Thing, Mens m → afficitur c f →
      Idea k → ideaOf k f →
      (∃ i : Thing, Idea i ∧ ideaOf i c ∧ pertinetEssentiae i m) →
      percipitur k)
    (hselfpercipit : ∀ c m : Thing, Mens m →
      (∃ i : Thing, Idea i ∧ ideaOf i c ∧ pertinetEssentiae i m) →
      (percipitur m ↔ ∃ f k' : Thing, afficitur c f ∧ Idea k' ∧
        ideaOf k' f ∧ percipitur k'))
    (c f m : Thing) (_hcorpus : Corpus c) (haff : afficitur c f)
    (hm : Mens m)
    (hconst : ∃ i : Thing, Idea i ∧ ideaOf i c ∧ pertinetEssentiae i m) :
    percipitur m ∧ InGod hexists m ∧
    ∃ j : Thing, Idea j ∧ ideaOf j m ∧ InGod hexists j ∧
      Cause (god hexists) j ∧
      (percipitur m → ∃ f' k'' : Thing, afficitur c f' ∧ Idea k'' ∧
        ideaOf k'' f' ∧ percipitur k'') := by
  have hcaditF : caditIntellectumInfinitum f :=
    CausalAxioms.ax_inGod_under_infinite_intellect hexists f
      (prop_15_omneInDeo hexists f)
  obtain ⟨k', hIk', hof'⟩ := hideaform f hcaditF
  have hpercK' : percipitur k' :=
    hmindpercipitIdeas c f k' m hm haff hIk' hof' hconst
  have hpercM : percipitur m :=
    (hselfpercipit c m hm hconst).mpr ⟨f, k', haff, hIk', hof', hpercK'⟩
  obtain ⟨j, hIdeaJ, hofJ, hInGJ⟩ := prop_23_ideasOfFollowers hexists hideaform m
  exact ⟨hpercM, prop_15_omneInDeo hexists m,
    ⟨j, hIdeaJ, hofJ, hInGJ,
      (prop_29_allDeterminedByDivineNature hexists hbridge j).2,
      fun _ => (hselfpercipit c m hm hconst).mp hpercM⟩⟩

end prop_223

/-! ### Propositio II.24 — the mind does not involve adequate knowledge of the body's parts -/

section prop_224
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.24** — the human mind does not involve an adequate
    knowledge of the parts composing the human body (registry row 2p24).

    LA: *Mens humana partium corpus humanum componentium adæquatam
    cognitionem non involvit.*
    EN (Elwes): "The human mind does not involve an adequate knowledge of
    the parts composing the human body."

    Demonstratio (quoted, close): *… adeoque cujuscunque partis corpus
    humanum componentis cognitio in Deo est quatenus plurimis rerum
    ideis affectus est et non quatenus corporis humani tantum habet
    ideam hoc est (per propositionem 13 hujus) ideam quæ humanæ mentis
    naturam constituit atque adeo (per corollarium propositionis 11
    hujus) humana mens partium corpus humanum componentium adæquatam
    cognitionem non involvit.*

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule
    8)**: the demonstratio is a *quatenus* argument (God's cognition of a
    part obtains quatenus God is affected by many ideas, not quatenus He
    has the idea of the human body) — GAP-18(b)'s respect vocabulary does
    not exist, so the negative conclusion is priced as a single §5
    bridge `hinadequata` (GAP-66): no part of a human body is an object of
    adequate cognition involved by the mind. The proof is the bridge's
    instance; no derived limb besides.
    The demonstratio's citations — lemma 4 (parts separable), 2p3, 2p9,
    2p7, 2p13, 2p11c — are downstream rows / forward references: none is
    the theorem's conclusion, so none is called (2p13 and 2p11c are
    mechanised but their conclusions do not contain the negative claim)
    (L5).
    **VOCABULARY (L4)**: one new binary field
    `involvitCognitionemAdequatam` — deliberately NOT a `def` over
    `IdeaAdequata`/`ideaOf` (that would make the negative proposition
    true by abbreviation); reconciled with `involvitNaturam` (2p16),
    `involvitEssentiamDei` (2p45), `involvitAffirmationem` (2p49):
    distinct, no tie. **Not carried (disclosed)**: *partium* plural is
    the universal over parts (`parsCorporis p c`); the "certa quadam
    ratione invicem communicant" of lemma 3's definition is GAP-41's.
    **NAME VS CONCLUSION (flagged, L11)**: the name states the
    non-involvement; the conclusion is its negated relation at `(m, p)`.
    No scholium or corollary at 2p24 (verified). Registry row 2p24. -/
theorem prop_224_mensNonInvolvitCognitionemAdequatamPartium
    (m c p : Thing) (hm : Mens m) (hc : CorpusHumanum c)
    (hp : parsCorporis p c)
    (hinadequata : ∀ m c p : Thing, Mens m → CorpusHumanum c →
      parsCorporis p c → ¬ involvitCognitionemAdequatam m p) :
    ¬ involvitCognitionemAdequatam m p :=
  hinadequata m c p hm hc hp

end prop_224

/-! ### Propositio II.25 — the idea of an affection does not involve adequate
           knowledge of the external body -/

section prop_225
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.25** — the idea of any affection of the human body does
    not involve an adequate knowledge of the external body (registry row
    2p25).

    LA: *Idea cujuscunque affectionis corporis humani adæquatam corporis
    externi cognitionem non involvit.*
    EN (Elwes): "The idea of each modification of the human body does not
    involve an adequate knowledge of the external body."

    Demonstratio (quoted): *Ideam affectionis corporis humani eatenus
    corporis externi naturam involvere ostendimus (vide propositionem 16
    hujus) quatenus externum ipsum humanum corpus certo quodam modo
    determinat. At quatenus externum corpus individuum est quod ad
    corpus humanum non refertur, ejus idea sive cognitio in Deo est (per
    propositionem 9 hujus) quatenus Deus affectus consideratur alterius
    rei idea quæ (per propositionem 7 hujus) ipso corpore externo prior
    est natura. Quare corporis externi adæquata cognitio in Deo non est
    quatenus ideam affectionis humani corporis habet sive idea
    affectionis corporis humani adæquatam corporis externi cognitionem
    non involvit.*

    **PACKAGING+CONSUMES (dual label).** CONSUMES:
    `prop_216_ideaInvolvitNaturamUtriusque` (real call — *vide
    propositionem 16 hujus*), which supplies the idea `i'` of the
    affection with `involvitNaturam i' y`; with `[Pars2Individuation
    Thing]` (A46, one idea per ideatum) `i' = i` for any idea `i` with
    `ideaOf i f`, so `involvitNaturam i y` is DERIVED. PRICED: §5 bridge
    `hinadequata` (GAP-66) — the idea of an affection does not involve an
    adequate cognition of the external body (the demonstratio's quatenus
    step, GAP-18(b)). Conclusion: `involvitNaturam i y ∧
    ¬ involvitCognitionemAdequatam i y`.
    **Not carried (disclosed)**: the quatenus respect (*quatenus externum
    corpus individuum est quod ad corpus humanum non refertur*) —
    GAP-18(b); 2p9's ordered-regress clause and 2p7's priority — downstream
    rows, not called (L5). **VOCABULARY**: reuses `involvitNaturam` and
    `involvitCognitionemAdequatam`; no new field.
    **NAME VS CONCLUSION (flagged, L11)**: the name states the
    non-involvement of adequate cognition of the external body; the
    conclusion conjoins it with the derived nature-involvement. No
    scholium or corollary at 2p25 (verified). Registry row 2p25. -/
theorem prop_225_ideaNonInvolvitAdequatamExterni
    [Pars2Individuation Thing]
    (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (hinvolvitModus : ∀ c f y : Thing, CorpusHumanum c → afficitur c f →
      ExternumAd y c → involvitNaturam f c ∧ involvitNaturam f y)
    (hinvolvitIdea : ∀ i f : Thing, Idea i → ideaOf i f →
      ∀ x : Thing, involvitNaturam f x → involvitNaturam i x)
    (hinadequata : ∀ i f c y : Thing, Idea i → ideaOf i f →
      afficitur c f → ExternumAd y c →
      ¬ involvitCognitionemAdequatam i y)
    (i f c y : Thing) (hIi : Idea i) (hof : ideaOf i f)
    (hc : CorpusHumanum c) (haff : afficitur c f) (hy : ExternumAd y c) :
    involvitNaturam i y ∧ ¬ involvitCognitionemAdequatam i y := by
  obtain ⟨i', hIi', hofi', _, hiy', _, _⟩ :=
    prop_216_ideaInvolvitNaturamUtriusque hexists hideaform hinvolvitModus
      hinvolvitIdea c f y hc haff hy
  have heq : i' = i :=
    Pars2Individuation.ax46_ideaIndividuatur i' i f hIi' hIi hofi' hof
  rw [← heq]
  exact ⟨hiy', hinadequata i' f c y hIi' hofi' haff hy⟩

end prop_225

/-! ### Propositio II.26 — no external body is perceived except through the
           affections of one's own body -/

section prop_226
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.26** — the human mind does not perceive any external body
    as actually existing, except through the ideas of the affections of
    its own body (registry row 2p26).

    LA: *Mens humana nullum corpus externum ut actu existens percipit
    nisi per ideas affectionum sui corporis.*
    EN (Elwes): "The human mind does not perceive any external body as
    actually existing, except through the ideas of the modifications of
    its own body."

    Demonstratio (quoted): *Si a corpore aliquo externo corpus humanum
    nullo modo affectum est, ergo (per propositionem 7 hujus) nec idea
    corporis humani hoc est (per propositionem 13 hujus) nec mens humana
    idea existentiæ illius corporis ullo etiam modo affecta est sive
    existentiam illius corporis externi ullo modo percipit. At quatenus
    corpus humanum a corpore aliquo externo aliquo modo afficitur
    eatenus (per propositionem 16 hujus cum corollario I ejusdem) corpus
    externum percipit.*

    **PACKAGING (near-trivial, labelled as such per TRANSPARENCY rule
    8)**: the only-through claim is priced as one §5 bridge `hnisi`
    (GAP-66), the biconditional `percipitur y ↔ ∃ f, afficitur c f ∧
    percipitur f` — the same "per ideas affectionum" flattening as
    2p19's `hmediata` (one-affection existential; the idea-indexed
    collective route is GAP-42's disclosed flattening). DERIVED
    alongside: `InGod y` (P15).
    **Not carried (disclosed, L7)**: "ut actu existens" is the
    D7/`ResSingularis` flattening of 2p13 (`hres` is the premise; the
    field `ResSingularis y` carries the qualifier) — disclosed; the
    *quatenus* clauses (GAP-18(b)); the demonstratio's 2p7/2p13 step and
    the 2p16 c1 step are inside the bridge and are not called (2p7c not
    mechanised; 2p16 is mechanised in this commit — its conclusion is
    the idea-side nature-involvement, not the perception claim; 2p16c1
    is a deferred row) (L5). **VOCABULARY**: no new field beyond the
    block's `involvitCognitionemAdequatam`; `percipitur`, `afficitur`,
    `ExternumAd`, `ResSingularis` reused.
    **NAME VS CONCLUSION (flagged, L11)**: the name states the
    only-through claim; the conclusion is the biconditional plus the
    derived `InGod`. Corollary 2p26c deferred row (quoted); no scholium
    at 2p26. Registry row 2p26. -/
theorem prop_226_nullumCorpusNisiPerAffectiones
    (hexists : ∃ g : Thing, IsGod g)
    (hnisi : ∀ c m y : Thing, Mens m → CorpusHumanum c → ExternumAd y c →
      ResSingularis y →
      (percipitur y ↔ ∃ f : Thing, afficitur c f ∧ percipitur f))
    (c m y : Thing) (hm : Mens m) (hc : CorpusHumanum c)
    (hy : ExternumAd y c) (hres : ResSingularis y) :
    (percipitur y ↔ ∃ f : Thing, afficitur c f ∧ percipitur f) ∧
      InGod hexists y :=
  ⟨hnisi c m y hm hc hy hres, prop_15_omneInDeo hexists y⟩

end prop_226

/-! ## Propositio II.26, Corollarium — quoted, not formalised

  Corollary (row 2p26c, deferred). LA: *Quatenus mens humana corpus
  externum imaginatur eatenus adæquatam ejus cognitionem non habet.* —
  deferred: *quatenus … eatenus* (GAP-18(b)) and the identification
  "imaginatur" ↔ "per ideas affectionum corporis contemplatur" (the
  2p17n scholium's *vide scholium propositionis 17 hujus*) are not
  statable at this layer; the mechanised 2p25/2p27 block is the
  adequate-knowledge side. -/

/-! ### Propositio II.27 — the idea of an affection does not involve adequate
           knowledge of the human body itself -/

section prop_227
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.27** — the idea of any affection of the human body does
    not involve an adequate knowledge of the human body itself (registry
    row 2p27).

    LA: *Idea cujuscunque affectionis corporis humani adæquatam ipsius
    humani corporis cognitionem non involvit.*
    EN (Elwes): "The idea of each modification of the human body does not
    involve an adequate knowledge of the human body itself."

    Demonstratio (quoted): *Quælibet idea cujuscunque affectionis humani
    corporis eatenus naturam corporis humani involvit quatenus ipsum
    humanum corpus certo quodam modo affici consideratur (vide
    propositionem 16 hujus). At quatenus corpus humanum individuum est
    quod multis aliis modis affici potest, ejus idea etc. Vide
    demonstrationem propositionis 25 hujus.*

    **PACKAGING+CONSUMES (dual label).** CONSUMES:
    `prop_216_ideaInvolvitNaturamUtriusque` (real call — *vide
    propositionem 16 hujus*), giving `involvitNaturam i c` for the idea
    `i` of an affection of `c` (again via A46 as at 2p25). CROSS-
    REFERENCE (L5): the demonstratio's *Vide demonstrationem
    propositionis 25 hujus* is the same priced step as 2p25's bridge,
    here with the object slot on the human body `c` itself;
    `prop_225_…`'s bridge is NOT called because its object slot is the
    external body (`ExternumAd y c` scoping), while 2p27's demonstratio
    asks about the body's OWN adequate cognition — disclosed. PRICED:
    §5 bridge `hinadequata`, object the human body `c`:
    `¬ involvitCognitionemAdequatam i c`. Conclusion: `involvitNaturam i c ∧
    ¬ involvitCognitionemAdequatam i c`.
    **Not carried (disclosed)**: "quatenus … ut multis aliis modis affici
    potest" is GAP-18(b)'s respect; no new vocabulary (reuses the two
    `involvit*` fields). **NAME VS CONCLUSION (flagged, L11)**: the name
    states non-involvement of adequate cognition of the human body; the
    conclusion conjoins it with the derived nature-involvement. No
    scholium or corollary at 2p27 (verified). Registry row 2p27. -/
theorem prop_227_ideaNonInvolvitAdequatamCorporis
    [Pars2Individuation Thing]
    (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (hinvolvitModus : ∀ c f y : Thing, CorpusHumanum c → afficitur c f →
      ExternumAd y c → involvitNaturam f c ∧ involvitNaturam f y)
    (hinvolvitIdea : ∀ i f : Thing, Idea i → ideaOf i f →
      ∀ x : Thing, involvitNaturam f x → involvitNaturam i x)
    (hinadequata : ∀ i c : Thing, Idea i → CorpusHumanum c →
      ¬ involvitCognitionemAdequatam i c)
    (i f c y : Thing) (hIi : Idea i) (hof : ideaOf i f)
    (hc : CorpusHumanum c) (haff : afficitur c f) (hy : ExternumAd y c) :
    involvitNaturam i c ∧ ¬ involvitCognitionemAdequatam i c := by
  obtain ⟨i', hIi', hofi', hic', _, _, _⟩ :=
    prop_216_ideaInvolvitNaturamUtriusque hexists hideaform hinvolvitModus
      hinvolvitIdea c f y hc haff hy
  have heq : i' = i :=
    Pars2Individuation.ax46_ideaIndividuatur i' i f hIi' hIi hofi' hof
  rw [← heq]
  exact ⟨hic', hinadequata i' c hIi' hc⟩

end prop_227

/-! ### Propositio II.28 — the ideas of the affections, referred to the mind alone, are confused -/

section prop_228
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.28** — the ideas of the affections of the human body, in so
    far as they are referred to the human mind only, are not clear and
    distinct but confused (registry row 2p28).

    LA (verbatim, `texts/ethica2_la.txt`): *Ideæ affectionum corporis
    humani quatenus ad humanam mentem tantum referuntur, non sunt claræ
    et distinctæ sed confusæ.*
    EN (Elwes): "The ideas of the modifications of the human body, in so
    far as they have reference only to the human mind, are not clear and
    distinct, but confused."

    Demonstratio (quoted): *Ideæ enim affectionum corporis humani tam
    corporum externorum quam ipsius humani corporis naturam involvunt
    (per propositionem 16 hujus) nec tantum corporis humani sed ejus
    etiam partium naturam involvere debent … At (per propositiones 24 et
    25 hujus) corporum externorum adæquata cognitio ut et partium corpus
    humanum componentium in Deo non est quatenus humana mente sed
    quatenus aliis ideis affectus consideratur. Sunt ergo hæ affectionum
    ideæ quatenus ad solam humanam mentem referuntur, veluti consequentiæ
    absque præmissis hoc est (ut per se notum) ideæ confusæ.*

    **PACKAGING+CONSUMES (dual label).** CONSUMES
    `prop_225_ideaNonInvolvitAdequatamExterni` (real call — the
    demonstratio's *per propositiones 24 et 25 hujus*), which supplies
    `¬ involvitCognitionemAdequatam i y` for the idea `i` of an affection
    `f` of the body `c` with an external body `y`; PRICED: §5 bridge
    `hconfusa` (*non-involvement of adequate cognition of the external
    body ⇒ the idea, referred to the mind, is not clear and distinct and
    is confused* — the demonstratio's *veluti consequentiae absque
    præmissis* step, GAP-67). CROSS-REFERENCE (L5): 2p24 is cited too
    (*per propositiones 24 et 25*) but its mechanised conclusion,
    `prop_224_…`, has the MIND as subject (`¬ involvitCognitionemAdequatam
    m p`, adequate cognition of the parts) — not the idea `i` — so it is
    NOT called; 2p16's machinery is inside `prop_225`'s call, not called
    directly here.

    **The `quatenus ad humanam mentem tantum referuntur` clause.** The
    target slot of `refertur` is a MIND here (not God) — the occurrence
    GAP-18's M3 note recorded as the reason `refertur` is not defined from
    `InGod`. The clause travels as the premise `href : refertur i m`
    (base-layer `EthicaWorld` field, row `ont-refertur`); its *tantum*
    (ONLY the mind) is an exclusivity condition with no slot in a binary
    relation and is **not carried** (GAP-18(b)'s family) — disclosed.

    **NOT carried (disclosed).** The `quatenus` respect (GAP-18(b)); the
    *claræ et distinctæ* is read as `IdeaAdequata`'s negation — the
    equivalence is 2p36's own *adæquatæ sive claræ ac distinctæ ideæ* and
    D4's EXPLICATIO, a disclosed reading, not a definitional tie (L8);
    the demonstratio's 2p16 citation (the ideas of affections involve the
    nature of the external body and of the parts) is inside `prop_225`'s
    bridge; *ut per se notum* is the priced `hconfusa` bridge itself.
    **VOCABULARY (L4)**: `confusa` is the new `Pars2World` field (row
    `ont2-confusa`); read against `IdeaAdequata` (distinct, no tie),
    `intrinsecasVeraeIdeae`, and the three `cognitio…Generis` kinds.
    **NAME VS CONCLUSION (L11)**: the name states the confusion of the
    ideas; the conclusion conjoins it with the negated adequacy
    (`¬ IdeaAdequata i ∧ confusa i`). Scholium row `2p28n` deferred.
    Registry row 2p28. -/
theorem prop_228_ideaeConfusae
    [Pars2Individuation Thing]
    (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (hinvolvitModus : ∀ c f y : Thing, CorpusHumanum c → afficitur c f →
      ExternumAd y c → involvitNaturam f c ∧ involvitNaturam f y)
    (hinvolvitIdea : ∀ i f : Thing, Idea i → ideaOf i f →
      ∀ x : Thing, involvitNaturam f x → involvitNaturam i x)
    (hinadequata : ∀ i f c y : Thing, Idea i → ideaOf i f →
      afficitur c f → ExternumAd y c →
      ¬ involvitCognitionemAdequatam i y)
    (hconfusa : ∀ i y m : Thing, Idea i → Mens m → refertur i m →
      ¬ involvitCognitionemAdequatam i y → ¬ IdeaAdequata i ∧ confusa i)
    (i f c y m : Thing) (hIi : Idea i) (hof : ideaOf i f)
    (hc : CorpusHumanum c) (haff : afficitur c f) (hy : ExternumAd y c)
    (hm : Mens m) (href : refertur i m) :
    ¬ IdeaAdequata i ∧ confusa i := by
  obtain ⟨_, hinv⟩ :=
    prop_225_ideaNonInvolvitAdequatamExterni hexists hideaform hinvolvitModus
      hinvolvitIdea hinadequata i f c y hIi hof hc haff hy
  exact hconfusa i y m hIi hm href hinv

end prop_228

/-! ### Propositio II.29 — the idea of the idea of an affection does not involve adequate cognition of the mind -/

section prop_229
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.29** — the idea of the idea of each affection of the human
    body does not involve an adequate knowledge of the human mind
    (registry row 2p29).

    LA (verbatim): *Idea ideæ cujuscunque affectionis corporis humani
    adæquatam humanæ mentis cognitionem non involvit.*
    EN (Elwes): "The idea of the idea of each modification of the human
    body does not involve an adequate knowledge of the human mind."

    Demonstratio (quoted): *Idea enim affectionis corporis humani (per
    propositionem 27 hujus) adæquatam ipsius corporis cognitionem non
    involvit sive ejus naturam adæquate non exprimit hoc est (per
    propositionem 13 hujus) cum natura mentis non convenit adæquate
    adeoque (per axioma 6 partis I) hujus ideæ idea adæquate humanæ mentis
    naturam non exprimit sive adæquatam ejus cognitionem non involvit.*

    **PACKAGING+CONSUMES (dual label).** CONSUMES
    `prop_227_ideaNonInvolvitAdequatamCorporis` (real call, *per
    propositionem 27 hujus*), giving `¬ involvitCognitionemAdequatam i c`
    for the idea `i` of the affection; PRICED: §5 bridge `hadaequatIdea`
    (the 2p13 + 2p27 → A6 step: the idea of the idea `j` does not express
    the mind's nature adequately, so it does not involve adequate
    cognition of the mind `m` — the demonstratio's *cum natura mentis non
    convenit adæquate … per axioma 6*, GAP-67). The 2p27 call carries
    2p27's own premises (`haff`, `hy`) along (L5: 2p27's mechanisation is
    stated with the affection and external-body slots; 2p16's route is
    inside that call).

    **NOT carried (disclosed).** 2p13's citation (*per propositionem 13*)
    is the identification of the mind's object with `c` (the body), which
    the bridge assumes via the `CorpusHumanum c`/`Mens m` premises — the
    mechanised `prop_213_mindObjectIsBody` is NOT called (its conclusion
    is an existential over the object body, not the cognition claim); the
    *naturam adæquate exprimit* wording has no `exprimit`-on-ideas field
    (it is `involvitCognitionemAdequatam`'s reading, disclosed); A6's
    agreement is the A45 biconditional (its *adequate* form is not
    encodable — D4's EXPLICATIO excludes agreement from the intrinsic
    denominations, the 2p38 precedent). **VOCABULARY**: no new field
    (reuses `involvitCognitionemAdequatam`). **NAME VS CONCLUSION (L11)**:
    the name states the non-involvement of adequate cognition of the mind;
    the conclusion is that negated relation at `(j, m)`.
    Corollary `2p29c` and Scholium `2p29n` deferred. Registry row 2p29. -/
theorem prop_229_ideaIdeaeNonInvolvitMentem
    [Pars2Individuation Thing]
    (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (hinvolvitModus : ∀ c f y : Thing, CorpusHumanum c → afficitur c f →
      ExternumAd y c → involvitNaturam f c ∧ involvitNaturam f y)
    (hinvolvitIdea : ∀ i f : Thing, Idea i → ideaOf i f →
      ∀ x : Thing, involvitNaturam f x → involvitNaturam i x)
    (hinadequataCorporis : ∀ i c : Thing, Idea i → CorpusHumanum c →
      ¬ involvitCognitionemAdequatam i c)
    (hadaequatIdea : ∀ i j c m : Thing, Idea i → Idea j → ideaOf j i →
      CorpusHumanum c → Mens m → ¬ involvitCognitionemAdequatam i c →
      ¬ involvitCognitionemAdequatam j m)
    (i j f c y m : Thing) (hIi : Idea i) (hof : ideaOf i f)
    (hIj : Idea j) (hoj : ideaOf j i) (hc : CorpusHumanum c)
    (haff : afficitur c f) (hy : ExternumAd y c) (hm : Mens m) :
    ¬ involvitCognitionemAdequatam j m := by
  obtain ⟨_, hinv⟩ :=
    prop_227_ideaNonInvolvitAdequatamCorporis hexists hideaform hinvolvitModus
      hinvolvitIdea hinadequataCorporis i f c y hIi hof hc haff hy
  exact hadaequatIdea i j c m hIi hIj hoj hc hm hinv

end prop_229

/-! ### Propositio II.30 — the duration of our body is known only inadequately -/

section prop_230
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.30** — we can have no knowledge of the duration of our body
    except a very inadequate one (registry row 2p30).

    LA (verbatim): *Nos de duratione nostri corporis nullam nisi admodum
    inadæquatam cognitionem habere possumus.*
    EN (Elwes): "We can only have a very inadequate knowledge of the
    duration of our body."

    Demonstratio (quoted, close): *Nostri igitur corporis duratio a
    communi naturæ ordine et rerum constitutione pendet. Qua autem ratione
    constitutæ sint, ejus rei adæquata cognitio datur in Deo quatenus
    earum omnium ideas et non quatenus tantum humani corporis ideam habet
    (per corollarium propositionis 9 hujus); quare cognitio durationis
    nostri corporis est in Deo admodum inadæquata quatenus tantum naturam
    mentis humanæ constituere consideratur hoc est (per corollarium
    propositionis 11 hujus) hæc cognitio est in nostra mente admodum
    inadæquata.*

    **PACKAGING (near-trivial, TRANSPARENCY rule 8).** (The proof calls `prop_15_omneInDeo`, but a P15-only call does not trigger the dual PACKAGING+CONSUMES label — the GAP-66 convention, as at 2p15/2p18/2p26; disclosed.) PRICED: the single
    §5 bridge `hduratio` (GAP-67) — every cognition of the duration of the
    human body is inadequate, the demonstratio's *admodum inadæquata*
    conclusion; the proof is the bridge's instance at a given cognition
    (the universality is in the conclusion, *nullam nisi admodum
    inadæquatam*). DERIVED: `InGod hexists c` (P15, `prop_15_omneInDeo`,
    the demonstratio's *cognitio … est in Deo* framing). The demonstratio's
    route is A1' (essence does not involve necessary existence), 1p21,
    1p28's regress, 2p9c and 2p11c — all inside the bridge: 1p21/1p28 are
    Pars I machinery giving the *communi naturæ ordine* (the regime where a
    thing's duration is determined by other things), 2p9c/2p11c are the
    *quatenus* clauses GAP-18(b) cannot state (L5: `prop_211c_…` is
    mechanised but its conclusion is the mind-within-intellect claim, not
    the inadequacy claim, so it is not called). **NOT carried
    (disclosed)**: *admodum* (the very-inadequate degree — no degree
    measure, the 1p9/2p13n reality-measure territory); the `quatenus`
    respects (GAP-18(b)); the causal-chain reading itself (1p28).
    **VOCABULARY (L4)**: `cognitioDurationis` (row `ont2-cognitioDurationis`,
    binary: the cognition `i`, the thing `c` whose duration is cognised) —
    distinct from `duratioIndefinita` (D5's property of the thing) and
    from the unary `cognitioEssentiaeDei`/`cognitio…Generis` predicates.
    **NAME VS CONCLUSION (L11)**: the name states the inadequacy of the
    duration cognition; the conclusion is the universal inadequacy claim
    conjoined with `InGod hexists c`. No scholium or corollary at 2p30
    (verified). Registry row 2p30. -/
theorem prop_230_durationisCorporisInadaequata
    (hexists : ∃ g : Thing, IsGod g)
    (hduratio : ∀ i c : Thing, Idea i → CorpusHumanum c →
      cognitioDurationis i c → ¬ IdeaAdequata i)
    (c : Thing) (hc : CorpusHumanum c) :
    (∀ i : Thing, Idea i → cognitioDurationis i c → ¬ IdeaAdequata i) ∧
      InGod hexists c :=
  ⟨fun i hi hcog => hduratio i c hi hc hcog, prop_15_omneInDeo hexists c⟩

end prop_230

/-! ### Propositio II.31 — the duration of singular things outside us is known only inadequately -/

section prop_231
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.31** — we can have no knowledge of the duration of singular
    things which are outside us except a very inadequate one (registry row
    2p31).

    LA (verbatim): *Nos de duratione rerum singularium quæ extra nos sunt,
    nullam nisi admodum inadæquatam cognitionem habere possumus.*
    EN (Elwes): "We can only have a very inadequate knowledge of the
    duration of particular things external to ourselves."

    Demonstratio (quoted): *Unaquæque enim res singularis sicuti humanum
    corpus ab alia re singulari determinari debet ad existendum et
    operandum certa ac determinata ratione et hæc iterum ab alia et sic in
    infinitum (per propositionem 28 partis I). Cum autem ex hac communi
    rerum singularium proprietate in præcedenti propositione demonstravimus
    nos de duratione nostri corporis non nisi admodum inadæquatam
    cognitionem habere, ergo hoc idem de rerum singularium duratione erit
    concludendum …*

    **PACKAGING+CONSUMES (dual label).** CONSUMES
    `prop_230_durationisCorporisInadaequata` (real call, *in præcedenti
    propositione demonstravimus*), whose universal conclusion is the
    premise of the priced bridge; PRICED: §5 bridge `hcommunis` (the
    *communi rerum singularium proprietate* transfer: 1p28's
    determination-regress is the common property that carries 2p30's
    result from the body to any singular thing outside us, GAP-67).
    DERIVED: `InGod hexists x` (P15). The 1p28 citation is Pars I's
    *unaquæque res singularis ab alia determinatur* — mechanised as
    `prop_28_regress`/1p28's own row, NOT called (its conclusion is the
    regress, not the duration claim; L5).

    **NOT carried (disclosed).** *admodum* (degree); 1p28's regress as a
    chain (the bridge carries the transfer, not the chain); the
    *quatenus* clauses (GAP-18(b)). **VOCABULARY**: no new field (reuses
    `cognitioDurationis`, `ResSingularis` (D7), `ExternumAd` for *quæ
    extra nos sunt*). **NAME VS CONCLUSION (L11)**: the name states the
    inadequacy for singular things outside us; the conclusion is the
    universal inadequacy claim at `x` conjoined with `InGod hexists x`.
    Corollary `2p31c` (all particular things are contingent and
    corruptible) deferred; no scholium at 2p31 (verified). Registry row
    2p31. -/
theorem prop_231_durationisRerumSingulariumInadaequata
    (hexists : ∃ g : Thing, IsGod g)
    (hduratio : ∀ i c : Thing, Idea i → CorpusHumanum c →
      cognitioDurationis i c → ¬ IdeaAdequata i)
    (hcommunis : ∀ x c : Thing, ResSingularis x → CorpusHumanum c →
      ExternumAd x c →
      (∀ i : Thing, Idea i → cognitioDurationis i c → ¬ IdeaAdequata i) →
      ∀ i : Thing, Idea i → cognitioDurationis i x → ¬ IdeaAdequata i)
    (x c : Thing) (hx : ResSingularis x) (hc : CorpusHumanum c)
    (hext : ExternumAd x c) :
    (∀ i : Thing, Idea i → cognitioDurationis i x → ¬ IdeaAdequata i) ∧
      InGod hexists x :=
  ⟨hcommunis x c hx hc hext
      (prop_230_durationisCorporisInadaequata hexists hduratio c hc).1,
    prop_15_omneInDeo hexists x⟩

end prop_231

/-! ### Propositio II.32 — ideas referred to God are true (the paradigm case of `refertur`) -/

section prop_232
variable {Thing : Type u} [Pars2World Thing] [Pars1Axioms Thing]
  [Pars2Comprehension Thing]

/-- **Prop. II.32** — all ideas, in so far as they are referred to God,
    are true (registry row 2p32). The paradigm text for the `refertur`
    relation (row `ont-refertur`), and the one theorem that consumes it.

    LA (verbatim, `texts/ethica2_la.txt`): *Omnes ideæ quatenus ad Deum
    referuntur, veræ sunt.*
    EN (Elwes): "All ideas, in so far as they are referred to God, are
    true."

    Demonstratio (quoted): *Omnes enim ideæ quæ in Deo sunt, cum suis
    ideatis omnino conveniunt (per corollarium propositionis 7 hujus)
    adeoque (per axioma 6 partis I) omnes veræ sunt.*

    **What the proof itself says about the `quatenus` clause.** The
    demonstratio does not argue FOR the restriction: it replaces *"omnes
    ideæ quatenus ad Deum referuntur"* with *"omnes ideæ quæ in Deo
    sunt"* and concludes. That is the reading the encoding takes —
    referred-to-God read as in-God (the idea's being referred to the
    divine intellect). The alternative reading, where `quatenus` names
    the *respect* under which the reference holds (2p11c: *"Deus non
    quatenus infinitus est sed quatenus per naturam humanæ mentis
    explicatur sive quatenus humanæ mentis essentiam constituit, hanc
    vel illam habet ideam"*; 2p43: *"At idea A ad Deum referri supponitur
    quatenus per naturam mentis humanæ explicatur"*), is disclosed as NOT
    encoded: a respect is a third parameter no `Thing → Thing → Prop`
    carries, and the register has no vocabulary for the respects
    (GAP-18(b), GAP-16's `hasAttribute`). See the field doc in
    `Ethica/Pars1/Definitions.lean`.

    **The mechanism, and the leap priced per GAP-46's rule.** The
    conclusion is the statement's three parts: the truth of `i`, its
    being in God, and its agreement with its ideatum (the demonstratio's
    own middle term, *"cum suis ideatis omnino conveniunt"*).

    - `hrefertur : ∀ i g, IsGod g → refertur i g → InGod hexists i` —
      the former §5 hypothesis that read "referred to God" as "in
      God"; **DISCHARGED in the §5 sweep** (see below). Its content
      is now obtained from `prop_15_omneInDeo`; `refertur` stays
      unconstrained (not a `def` over `InGod`, so 2p28's reference to
      a *mind* is unaffected).
    - `hveritas : ∀ i, Idea i → InGod hexists i →
      (∀ x, objContinetur i x ↔ ideaOf i x) → Vera i` — the
      demonstratio's "adeoque (per axioma 6 partis I) omnes veræ sunt".
      `Vera i` is the NEW Pars II vocabulary (row `ont2-Vera`; the
      register had no truth predicate — GAP-34/GAP-43 disclose the
      absence), kept apart from `intrinsecasVeraeIdeae` / `IdeaAdequata`
      (D4's EXPLICATIO excludes the agreement from the intrinsic
      denominations, so identifying truth with adequacy here would assert
      2p34, which was not mechanised when this doc was written — now
      mechanised as the priced bridge of `prop_234_omnisIdeaAdequataVera`,
      GAP-67; still no register tie is added). Scoped to `InGod` deliberately: an
      unscoped "agrees ⇒ true" would make every idea true, because A45
      makes the agreement hold of every idea — that conflicts with
      2p35's falsity. The text's own restriction ("quæ in Deo sunt") is
      the scope kept in the bridge.

      **The 2p7c citation, disclosed as not carried by this proof.** The
      demonstratio grounds the agreement in 2p7c (*"per corollarium
      propositionis 7 hujus"*). In the register the agreement
      `∀ x, objContinetur i x ↔ ideaOf i x` is an immediate instance of
      A45 (`Pars2Comprehension.ax6_ideaAgreesWithIdeatum`), whose
      biconditional is stated over **every** idea — so the agreement
      premise is DERIVED from A45 and 2p7c's own machinery is not
      consumed here. That is a fact about A45's encoding (its
      biconditional is unconditional; GAP-34's "discharged by every
      model" note), disclosed rather than dressed up as a 2p7c
      derivation: the agreement is free for every idea, which is exactly
      why the `hveritas` bridge must carry the `InGod` scope.

    **Hypothesis-free content**: none of the three conjuncts is assumed
    as a package. `InGod hexists i` is proved from `prop_15_omneInDeo`
    (the discharged `hrefertur`), the agreement is an A45 instance, and
    `Vera i` is the `hveritas` consequent. Be precise about what this
    theorem IS: a **near-trivial PACKAGING** (labelled as such,
    TRANSPARENCY rule 8). Each conjunct is an instance: `InGod` from
    P15, the agreement from A45 (free for every idea), `Vera` from
    `hveritas`. Nothing new is established beyond instantiating those;
    what the theorem provides is a formal home for 2p32's sentence, and
    a visible record at the signature that it rests on reading (A) and
    on `hveritas`.

    **Satisfiability / non-vacuity (GAP-46's relation rule)**:
    `Ethica/Pars2/Models/ReferturWitness.lean` — a world where
    `refertur` is INHABITED, both hypotheses are discharged with real
    witnesses (not `False.elim`), and this theorem fires with its
    conclusion inhabited. Disclosed there: the witness world is built so
    that `refertur` is total on its target (`refertur _ y := y = god`);
    the relation's content is not tested by it (a world may make the
    relation empty too — every other instance does).

    **Not carried (disclosed)**: the *quatenus* respect (above);
    *"eodem modo refertur"*'s manner-comparison (2p20/2p22/2p43); and the
    scholium's *"veritas norma sui et falsi est"* (row 2p43n).

    **§5-DISCHARGE (sweep).** `hrefertur : ∀ i g, IsGod g →
    refertur i g → InGod hexists i` is **DISCHARGED**: its conclusion
    is unconditional `InGod hexists i`, which is `prop_15_omneInDeo`
    under `[Pars1Axioms Thing]`. It is proved inline and removed from
    the signature. **Cost disclosed**: `[Pars1Axioms Thing]` is added
    to the section (no causal layer needed), so the theorem is no
    longer at bare `[Pars2World Thing]`; `g`, `hg`, `href` remain as
    the textual "referred to God" premises (now underscore-marked as
    unused in the proof). The remaining priced bridge is `hveritas`
    (`Vera` is an unconstrained `Pars2World` field). No field, axiom
    or register tie is added.

    Strength: stated at `[Pars2World Thing] [Pars1Axioms Thing]
    [Pars2Comprehension Thing]` — the causal layer is not needed
    (2p32's demonstratio cites 2p7c and A6, both outside it);
    `[Pars1Axioms Thing]` is the cost of the discharged `hrefertur`
    (P15). -/
theorem prop_232_omnesIdeaeVerae
    (hexists : ∃ g : Thing, IsGod g)
    (hveritas : ∀ i : Thing, Idea i → InGod hexists i →
      (∀ x : Thing, objContinetur i x ↔ ideaOf i x) → Vera i)
    (i g : Thing) (_hg : IsGod g) (hi : Idea i) (_href : refertur i g) :
    Vera i ∧ InGod hexists i ∧
      (∀ x : Thing, objContinetur i x ↔ ideaOf i x) := by
  have hin : InGod hexists i := prop_15_omneInDeo hexists i
  have hagree : ∀ x : Thing, objContinetur i x ↔ ideaOf i x :=
    fun x => Pars2Comprehension.ax6_ideaAgreesWithIdeatum i x hi
  exact ⟨hveritas i hi hin hagree, hin, hagree⟩

end prop_232

section prop_233
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]
  [Pars2Comprehension Thing]

/-- **Prop. II.33** — there is nothing positive in ideas on account of
    which they are called false (registry row 2p33).

    LA (verbatim, `texts/ethica2_la.txt`): *Nihil in ideis positivum est
    propter quod falsæ dicuntur.*
    EN (Elwes): "There is nothing positive in ideas, which causes them to
    be called false."

    Demonstratio (quoted): *Si negas, concipe si fieri potest, modum
    positivum cogitandi qui formam erroris sive falsitatis constituat. Hic
    cogitandi modus non potest esse in Deo (per propositionem præcedentem);
    extra Deum autem etiam nec esse nec concipi potest (per propositionem
    15 partis I). Atque adeo nihil potest dari positivum in ideis propter
    quod falsæ dicuntur.*

    **PACKAGING+CONSUMES (dual label).** The demonstratio is a reductio:
    suppose `e` is a positive mode of thinking constituting the form of
    error (*modum positivum cogitandi qui formam erroris sive falsitatis
    constituat* → the new field `formaFalsitatis e`, row
    `ont2-formaFalsitatis`). Then `e` is an idea (the proposition's own
    sort, *nihil … in ideis*), hence in God by 1p15 — CONSUMES
    `prop_15_omneInDeo` (real call, *per propositionem 15 partis I*) —
    hence true by 2p32's bridge (`hveritas`, the same bridge shape
    `prop_232_omnesIdeaeVerae` prices; the agreement premise is DERIVED
    from A45, `Pars2Comprehension.ax6_ideaAgreesWithIdeatum`), which
    contradicts `hcontra` (that what constitutes the form of falsity is
    not true). **CROSS-REFERENCE (L5)**: 2p32 is cited (*per propositionem
    præcedentem*); `prop_232_omnesIdeaeVerae` is NOT called, because its
    conclusion needs `refertur i g` — 2p33 quantifies over any mode of
    thinking, not over ideas referred to God, and the bridge `hrefertur`
    is not available for it; the *same* `hveritas` bridge is therefore
    re-priced here at prop_232's own shape and scope (`InGod`).

    **NOT carried (disclosed).** 1p15's *nec esse nec concipi potest*
    (*extra Deum*) clause — the reductio runs entirely on the in-God
    limb; the *positive* character of the supposed mode (that it is a
    *positivum*) is carried by `formaFalsitatis`'s reading only (no
    positivity predicate); the *form of error* vs *form of falsity* pair
    is one predicate (*sive*); the demonstratio's *si negas, concipe si
    fieri potest* is the reductio's negation. **VOCABULARY (L4)**:
    `formaFalsitatis` (constituting predicate of 2p33's demonstratio) and
    `ModusCogitandi` (A3''s genus, reused) — reconciled with `Falsa`
    (2p35), `Vera` (2p32), `ModusCogitandi`: distinct, no register tie.
    **NAME VS CONCLUSION (L11)**: the name states the non-positivity; the
    conclusion is the refuted existential over the proposition's own sort
    (`Idea e ∧ ModusCogitandi e ∧ formaFalsitatis e`). No scholium or
    corollary at 2p33 (verified). Registry row 2p33. -/
theorem prop_233_nihilPositivumFalsitatis
    (hexists : ∃ g : Thing, IsGod g)
    (hveritas : ∀ i : Thing, Idea i → InGod hexists i →
      (∀ x : Thing, objContinetur i x ↔ ideaOf i x) → Vera i)
    (hcontra : ∀ e : Thing, Idea e → formaFalsitatis e → ¬ Vera e) :
    ¬ ∃ e : Thing, Idea e ∧ ModusCogitandi e ∧ formaFalsitatis e := by
  rintro ⟨e, hIe, _hmod, hform⟩
  have hin : InGod hexists e := prop_15_omneInDeo hexists e
  have hagree : ∀ x : Thing, objContinetur e x ↔ ideaOf e x :=
    fun x => Pars2Comprehension.ax6_ideaAgreesWithIdeatum e x hIe
  exact hcontra e hIe hform (hveritas e hIe hin hagree)

end prop_233

/-! ### Propositio II.34 — every adequate idea in us is true -/

section prop_234
variable {Thing : Type u} [Pars2World Thing] [Pars1Axioms Thing]
  [Pars2Comprehension Thing]

/-- **Prop. II.34** — every idea which in us is absolute, or adequate and
    perfect, is true (registry row 2p34).

    LA (verbatim): *Omnis idea quæ in nobis est absoluta sive adæquata et
    perfecta, vera est.*
    EN (Elwes): "Every idea, which in us is absolute or adequate and
    perfect, is true."

    Demonstratio (quoted): *Cum dicimus dari in nobis ideam adæquatam et
    perfectam, nihil aliud dicimus (per corollarium propositionis 11 hujus)
    quam quod in Deo quatenus nostræ mentis essentiam constituit, detur
    idea adæquata et perfecta et consequenter (per propositionem 32 hujus)
    nihil aliud dicimus quam quod talis idea sit vera.*

    **PACKAGING+CONSUMES (dual label).** CONSUMES
    `prop_232_omnesIdeaeVerae` (real call, *per propositionem 32 hujus*):
    the adequate idea `i` is referred to God — the 2p11c step priced as
    `hadeqRefertur : Idea i → IdeaAdequata i → refertur i (god hexists)`
    (the demonstratio's *in Deo quatenus nostræ mentis essentiam
    constituit*) — and prop_232 then supplies `Vera i`; its conclusion is
    the theorem's whole conclusion, so this is a near-trivial packaging of
    the 2p32 machinery (labelled per TRANSPARENCY rule 8). This is the
    step GAP-34's own note recorded as *unmechanised* (the `Vera` field
    doc's *identifying truth with adequacy here would assert 2p34, which
    is not mechanised*): 2p34 is now mechanised — as the priced
    `hadeqRefertur` + the A45-derived agreement inside `prop_232`, NOT as
    a register tie between `Vera` and `IdeaAdequata`.

    **§5-DISCHARGE (GAP-67 falsity cluster, P2p33–P2p36).** The
    `hrefertur` bridge
    (`∀ i g, IsGod g → refertur i g → InGod hexists i`) is **DISCHARGED**:
    its conclusion is unconditional `InGod hexists i`, which is
    `prop_15_omneInDeo` (`Ethica/Pars1/Propositions2.lean`) under
    `[Pars1Axioms Thing]` — so the bridge is proved inline
    (`fun _ _ _ _ => prop_15_omneInDeo hexists _`) and removed from the
    signature. **Cost disclosed**: `[Pars1Axioms Thing]` is added to the
    section (the causal layer is still NOT needed: `CausalAxioms` is not
    required), so the theorem is no longer stated at bare
    `[Pars2World Thing]`; the class-context restriction is the price of
    using P15. The remaining bridges are `hveritas` (the truth predicate
    `Vera` is an unconstrained `Pars2World` field) and `hadeqRefertur`
    (the relation `refertur` is an unconstrained `EthicaWorld` field);
    both stay priced. **NOT a promotion**: no field, no axiom, no register
    tie is added — only an existing earlier theorem is called.

    **NOT carried (disclosed).** *absoluta sive adæquata et perfecta* is
    ONE apposition (sive): D4's EXPLICATIO says the adequate idea is
    considered *in se sine relatione ad objectum* (the *absoluta*) and has
    all the intrinsic denominations of a true idea (the *perfecta*, D6's
    *perfectio* = *realitas*); both are carried by `IdeaAdequata`'s
    reading (D4) — `Perfectio` is NOT conjoined as a separate premise
    (that would be an inert premise, L3) and the *perfecta* is disclosed,
    not separately encoded. The 2p11c citation is the priced
    `hadeqRefertur`; `prop_211c_mindWithinInfiniteIntellect` is NOT called
    (its conclusion is the mind-within-intellect claim, not the
    reference of the idea to God; L5).
    **NAME VS CONCLUSION (L11)**: the name states that every adequate idea
    is true; the conclusion is `Vera i`. **Strength**: stated at
    `[Pars2World Thing] [Pars1Axioms Thing] [Pars2Comprehension Thing]` —
    as 2p32, the causal layer is not needed; `[Pars1Axioms Thing]` is
    required because `prop_232`'s discharged `hrefertur` calls P15
    inside. No scholium or
    corollary at 2p34 (verified). Registry row 2p34. -/
theorem prop_234_omnisIdeaAdequataVera
    (hexists : ∃ g : Thing, IsGod g)
    (hveritas : ∀ i : Thing, Idea i → InGod hexists i →
      (∀ x : Thing, objContinetur i x ↔ ideaOf i x) → Vera i)
    (hadeqRefertur : ∀ i : Thing, Idea i → IdeaAdequata i →
      refertur i (god hexists))
    (i : Thing) (hi : Idea i) (hAd : IdeaAdequata i) :
    Vera i :=
  (prop_232_omnesIdeaeVerae hexists
    hveritas i (god hexists)
    (god_isGod hexists) hi (hadeqRefertur i hi hAd)).1

end prop_234

/-! ### Propositio II.35 — falsity is the privation of cognition which inadequate ideas involve -/

section prop_235
variable {Thing : Type u} [Pars2World Thing]

/-- **Prop. II.35** — falsity consists in the privation of knowledge which
    inadequate, mutilated or confused ideas involve (registry row 2p35).

    LA (verbatim): *Falsitas consistit in cognitionis privatione quam ideæ
    inadæquatæ sive mutilatæ et confusæ involvunt.*
    EN (Elwes): "Falsity consists in the privation of knowledge, which
    inadequate, fragmentary, or confused ideas involve."

    Demonstratio (quoted): *Nihil in ideis positivum datur quod falsitatis
    formam constituat (per propositionem 33 hujus); at falsitas in absoluta
    privatione consistere nequit (mentes enim, non corpora errare nec
    falli dicuntur) neque etiam in absoluta ignorantia; diversa enim sunt
    ignorare et errare; quare in cognitionis privatione quam rerum
    inadæquata cognitio sive ideæ inadæquatæ et confusæ involvunt,
    consistit.*

    **PACKAGING (near-trivial, TRANSPARENCY rule 8).** PRICED: the single
    §5 bridge `hprivatio` (GAP-67), which states 2p35's own equivalence:
    for an idea, being false IS being inadequate — the privation of
    cognition which inadequate ideas involve (the register has no
    privation predicate and no tie between `Falsa` and `IdeaAdequata`, so
    the equivalence is priced, not a `def`). The proof is the bridge's
    instance at a given idea; no derived limb. **CROSS-REFERENCE (L5)**:
    2p33 is cited (*per propositionem 33 hujus*) as the negative limb
    (*nihil in ideis positivum*); `prop_233_nihilPositivumFalsitatis` is
    NOT called — its conclusion refutes a positive form of falsity and
    does not entail the equivalence (no register statement relates
    `formaFalsitatis` to `Falsa`); its `hcontra` bridge is a different
    claim. The demonstratio's contrast *mentes enim, non corpora errare
    nec falli dicuntur* and the *ignorare ≠ errare* distinction are NOT
    carried (no mind/body or ignorance vocabulary at this layer) —
    disclosed. *Mutilatæ* is folded into the inadequate-and-confused
    description of the ideas whose privation falsity is (no third status
    field; `confusa` is the 2p28/2p36 field, no tie to `Falsa` or
    `IdeaAdequata`).

    **NAME VS CONCLUSION (L11)**: the name states that falsity consists
    in privation; the conclusion is the priced equivalence
    `Falsa i ↔ ¬ IdeaAdequata i`. **Strength**: stated at
    `[Pars2World Thing]` only — neither the causal layer nor A45 is
    needed. Scholium row `2p35n` deferred; no corollary at 2p35 (verified).
    Registry row 2p35. -/
theorem prop_235_falsitasInPrivatione
    (hprivatio : ∀ i : Thing, Idea i → (Falsa i ↔ ¬ IdeaAdequata i))
    (i : Thing) (hi : Idea i) :
    Falsa i ↔ ¬ IdeaAdequata i :=
  hprivatio i hi

end prop_235

/-! ### Propositio II.36 — inadequate ideas follow by the same necessity -/

section prop_236
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]
  [Pars2Comprehension Thing]

/-- **Prop. II.36** — inadequate and confused ideas follow by the same
    necessity as adequate, or clear and distinct, ideas (registry row
    2p36).

    LA (verbatim): *Ideæ inadæquatæ et confusæ eadem necessitate
    consequuntur ac adæquatæ sive claræ ac distinctæ ideæ.*
    EN (Elwes): "Inadequate and confused ideas follow by the same
    necessity, as adequate or clear and distinct ideas."

    Demonstratio (quoted): *Ideæ omnes in Deo sunt (per propositionem 15
    partis I) et quatenus ad Deum referuntur, sunt veræ (per propositionem
    32 hujus) et (per corollarium propositionis 7 hujus) adæquatæ adeoque
    nullæ inadæquatæ nec confusæ sunt nisi quatenus ad singularem alicujus
    mentis referuntur (qua de re vide propositiones 24 et 28 hujus) adeoque
    omnes tam adæquatæ quam inadæquatæ eadem necessitate (per corollarium
    propositionis 6 hujus) consequuntur.*

    **PACKAGING+CONSUMES (dual label).** CONSUMES
    `prop_15_omneInDeo` (real call, *per propositionem 15 partis I*) for
    `InGod` and `prop_29_allDeterminedByDivineNature` (real call, the P29
    route — 2p36's own *eadem necessitate*: everything fathomable follows
    from the absolute divine nature, A27), giving `sequiturAbsolutaNatura
    i` and `Cause (god hexists) i`; PRICED: `hveritas`, the **same**
    bridge shape `prop_232_omnesIdeaeVerae` prices (with the agreement
    premise DERIVED from A45), for the demonstratio's *quatenus ad Deum
    referuntur, sunt veræ*; plus prop_29's own bridge `hbridge`.
    **CROSS-REFERENCE (L5)**: 2p32 is cited (*per propositionem 32
    hujus*); `prop_232_omnesIdeaeVerae` is NOT called — its conclusion
    needs `refertur i g` and the demonstratio's *quatenus ad Deum
    referuntur* is the respect GAP-18(b) cannot state; 2p7c (*per
    corollarium propositionis 7*) is cited and **not mechanised** (row
    2p7c deferred); 2p6c (*per corollarium propositionis 6*) is the
    deferred row `2p6c`; 2p24 and 2p28 are cited (*vide propositiones 24
    et 28 hujus*) to locate the inadequacy in the mind-reference —
    `prop_228_ideaeConfusae` is NOT called (its premise `refertur i m`
    for a singular mind is not supplied by 2p36, which speaks of ideas in
    God). 1p15's *ideæ omnes in Deo sunt* is consumed.

    **The *eadem necessitate … ac* comparison — read as the uniform
    universal (disclosed).** The conclusion holds of an arbitrary idea
    `i` (`Idea i`), adequate or inadequate alike: no adequacy condition
    sits in any premise, which is what "the SAME necessity" amounts to
    (both sorts follow from the absolute divine nature). A two-place
    comparator between an adequate and an inadequate idea, or a
    disjunction over the adequacy status, is NOT encoded (no comparator
    vocabulary; adequacy-branch premises would be inert, L3) — disclosed.
    Note that in this register the necessity is in any case uniform for
    every thing (A27 via `prop_29`), so the contrast has no further
    formal bite; the text's *inadæquatæ et confusæ* qualifier survives in
    `confusa` (row `ont2-confusa`) but is not conjoined to the conclusion
    (L7: restriction dropped, disclosed).

    **NOT carried (disclosed).** The *ac*-comparison; the *singularem
    alicujus mentis* location of inadequacy (GAP-18(b)'s respect); 2p7c
    and 2p6c (deferred rows). **VOCABULARY**: no new field.
    **NAME VS CONCLUSION (L11)**: the name states the same-necessity
    claim; the conclusion is `Cause (god hexists) i ∧ sequiturAbsolutaNatura
    i ∧ Vera i ∧ InGod hexists i` for an arbitrary idea. No scholium or
    corollary at 2p36 (verified). Registry row 2p36. -/
theorem prop_236_ideaeInadaequataeEademNecessitate
    (hexists : ∃ g : Thing, IsGod g)
    (hveritas : ∀ i : Thing, Idea i → InGod hexists i →
      (∀ x : Thing, objContinetur i x ↔ ideaOf i x) → Vera i)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x → Cause (god hexists) x)
    (i : Thing) (hi : Idea i) :
    Cause (god hexists) i ∧ sequiturAbsolutaNatura i ∧ Vera i ∧
      InGod hexists i := by
  have hin : InGod hexists i := prop_15_omneInDeo hexists i
  have hV : Vera i :=
    hveritas i hi hin
      (fun x => Pars2Comprehension.ax6_ideaAgreesWithIdeatum i x hi)
  obtain ⟨hseq, hcause⟩ :=
    prop_29_allDeterminedByDivineNature hexists hbridge i
  exact ⟨hcause, hseq, hV, hin⟩

end prop_236

/-! ### Propositio II.37 — the common property does not constitute any essence -/

section prop_237
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.37** — that which is common to all (lemma 2) and equally in
    a part and in the whole does not constitute the essence of any
    singular thing (registry row 2p37).

    LA (verbatim): *Id quod omnibus commune (de his vide supra lemma 2)
    quodque æque in parte ac in toto est, nullius rei singularis essentiam
    constituit.*
    EN (Elwes): "That which is common to all (cf. Lemma II., above), and
    which is equally in a part and in the whole, does not constitute the
    essence of any particular thing."

    Demonstratio (quoted): *Si negas, concipe si fieri potest, id
    essentiam alicujus rei singularis constituere nempe essentiam B. Ergo
    (per definitionem 2 hujus) id sine B non poterit esse neque concipi;
    atqui hoc est contra hypothesin : ergo id ad essentiam B non pertinet
    nec alterius rei singularis essentiam constituit.*

    **PACKAGING (near-trivial, TRANSPARENCY rule 8).** (The proof calls `prop_15_omneInDeo`, but a P15-only call does not trigger the dual PACKAGING+CONSUMES label — the GAP-66 convention, as at 2p15/2p18/2p26; disclosed.) PRICED: the single
    §5 bridge `hD2` (GAP-67) — the D2 step turned to the conflict with the
    hypothesis: if `A` belongs to the essence of the singular thing `B`,
    then (D2, *quo dato res necessario ponitur et quo sublato res
    necessario tollitur*) `A` cannot be common to all (*atqui hoc est
    contra hypothesin*: what is common is in other things, so it does not
    require `B`). DERIVED: `InGod hexists A` (P15, *prop_15_omneInDeo*).
    The reductio's shape is the bridge's instance: `hcomm` + `hD2` give
    `¬ pertinetEssentiae A B` for arbitrary singular `B`, hence the
    demonstratio's *nec alterius rei singularis essentiam constituit*
    (the universal in the conclusion). **CROSS-REFERENCE (L5)**: D2 is
    cited (*per definitionem 2 hujus*); the register's `pertinetEssentiae`
    is the D2 primitive (its doc carries D2), but D2 carries no
    dependency content in the register (no `sine B esse` relation), so the
    citation is priced in `hD2`, not derived. Lemma 2 (*de his vide supra
    lemma 2*) is the source of the subject term: mechanised as
    `communeOmnibusPartiToti` (2p38's field, row ont2-communeOmnibusPartiToti)
    — the lemma's own derivation is the physical interlude, GAP-41's
    family, not called.

    **NOT carried (disclosed).** *essentiam constituit* vs *ad essentiam
    pertinet* — the text itself uses both (the demonstratio's premise and
    conclusion) for one relation, `pertinetEssentiae` (D2's field);
    *sine B nec esse nec concipi potest* (D2's inconceivability clause) is
    inside `hD2`, no dependency vocabulary. **VOCABULARY**: no new field
    (reuses `communeOmnibusPartiToti`, `pertinetEssentiae`,
    `ResSingularis`). **NAME VS CONCLUSION (L11)**: the name states that
    the common property constitutes no singular essence; the conclusion
    conjoins the derived `InGod hexists A` with the universal
    `∀ B, ResSingularis B → ¬ pertinetEssentiae A B`. No scholium or
    corollary at 2p37 (verified). Registry row 2p37. -/
theorem prop_237_communeNonConstituitEssentiam
    (hexists : ∃ g : Thing, IsGod g)
    (hD2 : ∀ A B : Thing, communeOmnibusPartiToti A → ResSingularis B →
      pertinetEssentiae A B → False)
    (A : Thing) (hcomm : communeOmnibusPartiToti A) :
    InGod hexists A ∧ ∀ B : Thing, ResSingularis B → ¬ pertinetEssentiae A B := by
  refine ⟨prop_15_omneInDeo hexists A, fun B hB hpert => ?_⟩
  exact hD2 A B hcomm hB hpert

end prop_237

/-! ### Propositio II.38 — the common notions -/

section prop_238
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]
  [Pars2Comprehension Thing]

/-- **Prop. II.38** — those things which are common to all, and which
    are equally in a part and in the whole, cannot be conceived except
    adequately (registry row 2p38).

    LA: *Illa quæ omnibus communia quæque æque in parte ac in toto
    sunt, non possunt concipi nisi adæquate.*
    EN (Elwes): "Those things, which are common to all, and which are
    equally in a part and in the whole, cannot be conceived except
    adequately."

    Demonstratio (quoted, opening and close, verified at the
    PROPOSITIO XXXVIII marker of `texts/ethica2_la.txt`): *Sit A
    aliquid quod omnibus corporibus commune quodque æque in parte
    cujuscunque corporis ac in toto est. Dico A non posse concipi nisi
    adæquate. Nam ejus idea (per corollarium propositionis 7 hujus)
    erit necessario in Deo adæquata tam quatenus ideam corporis humani
    quam quatenus ideas habet ejusdem affectionum … mens igitur (per
    corollarium propositionis 11 hujus) A necessario adæquate percipit
    idque tam quatenus se quam quatenus suum vel quodcunque externum
    corpus percipit nec A alio modo potest concipi.*

    Mechanisation: for a common property `A` (`communeOmnibusPartiToti`,
    the 2p38 vocabulary) and a human mind `m` with an idea of `A`
    pertaining to its essence, the mind PERCEIVES `A` (`percipitur A`,
    the felt-perception flattening, the 2p19 precedent) and `A`'s
    pertaining idea is ADEQUATE (`IdeaAdequata`, assembled in-proof from
    `Idea` + the intrinsic-denomination step) — the positive content of
    "cannot be conceived except adequately" — packaged with the in-God
    halves (P15 for `A` and for the idea) and with `objContinetur i A`,
    the objective-containment fact A6 supplies (DERIVED, see below).

    ## M3 Task 1 (D15) — the 2p7c + 2p11c re-route: what it delivers
    ## and the exact step it does not

    The §5 bridge `hcommAdequata` of M2 priced the whole conclusion in
    one hypothesis. Retried now against the *demonstratio's own* route,
    the bridge splits into two steps with different fates:

    (i) **The 2p7c step — mechanised, but weaker than the demonstratio
        needs.** 2p7's corollary is NOT yet another row to build:
        `prop_27c_objectiveSequence` already mechanises it (row 2p7c)
        and gives, for a caused pair, ideas of both things in God with
        the idea-side connection. The corollary's Latin is
        *"quicquid ex infinita Dei natura sequitur formaliter, id omne
        ex Dei idea eodem ordine eademque connexione sequitur in Deo
        objective"* — a formal→objective ORDER claim. The *demonstratio*
        of 2p38 cites it for a stronger claim, *"ejus idea … erit
        necessario in Deo **adæquata**"* (the idea will be adequate in
        God). **That adequacy is not in the corollary's text**: the
        corollary says the objective sequence mirrors the formal one;
        it never says the mirrored ideas are *adequate*. So the
        demonstratio's citation leap is Spinoza's, not the register's,
        and mechanising 2p7c (done) does not close it.

    (ii) **The adequacy step — blocked by D4's own definition, not by
        missing machinery.** With A6 in place (A45) we can now DERIVE
        the comprehension half this theorem needs: `objContinetur i A`
        follows from `ideaOf i A` by
        `Pars2Comprehension.ax6_ideaAgreesWithIdeatum`. What A6 cannot
        deliver is adequacy, and the reason is textual and exact — D4's
        EXPLICATIO (`texts/ethica2_la.txt`, DEFINITIONES IV): *"Dico
        intrinsecas ut illam secludam quæ extrinseca est nempe
        convenientiam ideæ cum suo ideato."* Adequacy is defined as the
        idea's INTRINSIC denominations **with the agreement-of-idea-with-
        ideatum — precisely A6's content — explicitly excluded**. An
        axiom about the extrinsic agreement therefore cannot, by the
        text's own definitional stipulation, yield adequacy; a field
        that did would be contradicting D4, not formalising A6.
        The genuine ground of 2p38's adequacy is the *commonness* of `A`
        (equally in part and whole), which is `communeOmnibusPartiToti`'s
        content and no axiom's — exactly the per-property step the
        demonstratio's *"tam quatenus ideam corporis humani quam
        quatenus ideas habet ejusdem affectionum"* spells out.

    (iii) **The 2p11c step (perception)** — unchanged: `percipitur` is
        positive vocabulary (2p8-scope precedent) and the mind-side
        transfer rides GAP-40's `hmindpercipit` territory.

    **Net effect of the re-route** (honest accounting): the single M2
    bridge is REPLACED by two strictly narrower §5 hypotheses —
    `hcommIntrinseca` (the intrinsic-denomination step that D4 isolates)
    and `hcommPercipitur` (the perception step) — and the conclusion
    gains the derived conjunct `objContinetur i A`. What is no longer
    assumed: the *existence*, *idea-hood* and *ideatum* of the adequate
    idea (now read off the call-site `hconst`) and its agreement with
    `A` (now A6's). What remains assumed is exactly the step D4 forbids
    A6 to supply, named once instead of bundled.

    NOT carried (disclosed): the negative half (*"nec A alio modo potest
    concipi"* — A cannot be conceived INADEQUATELY) is unstatable (no
    inadequate-conception predicate; `percipitur` is positive — the
    2p8-scope precedent); the corollary's common-notion EXISTENCE half
    (*"dari quasdam ideas sive notiones omnibus hominibus communes"*)
    rides Lemma 2 of the physical interlude, not mechanised (GAP-41's
    family) — quoted, row 2p38c deferred. -/
theorem prop_238_commonNotionsAdequate
    (hexists : ∃ g : Thing, IsGod g)
    (hcommIntrinseca : ∀ A : Thing, communeOmnibusPartiToti A →
      ∀ i : Thing, Idea i → ideaOf i A → intrinsecasVeraeIdeae i)
    (hcommPercipitur : ∀ A : Thing, communeOmnibusPartiToti A →
      percipitur A)
    (A m : Thing) (hcomm : communeOmnibusPartiToti A) (_hm : Mens m)
    (hconst : ∃ i : Thing, Idea i ∧ ideaOf i A ∧ pertinetEssentiae i m) :
    percipitur A ∧ InGod hexists A ∧
    ∃ i : Thing, Idea i ∧ ideaOf i A ∧ IdeaAdequata i ∧ InGod hexists i ∧
      objContinetur i A := by
  obtain ⟨i, hIdea, hof, _hper⟩ := hconst
  have hAd : IdeaAdequata i := ⟨hIdea, hcommIntrinseca A hcomm i hIdea hof⟩
  exact ⟨hcommPercipitur A hcomm, prop_15_omneInDeo hexists A,
    ⟨i, hIdea, hof, hAd, prop_15_omneInDeo hexists i,
      (Pars2Comprehension.ax6_ideaAgreesWithIdeatum i A hIdea).mpr hof⟩⟩

end prop_238

/-! ### Propositio II.39 — the common and proper to the human body -/

section prop_239
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.39** — that which is common to and a property of the
    human body and such other bodies as are wont to affect the human
    body, and which is present equally in each part of either or in
    the whole, will be represented by an adequate idea in the mind
    (registry row 2p39).

    LA: *Id quod corpori humano et quibusdam corporibus externis a
    quibus corpus humanum affici solet, commune est et proprium
    quodque in cujuscunque horum parte æque ac in toto est, ejus etiam
    idea erit in mente adæquata.*
    EN (Elwes): "That, which is common to and a property of the human
    body and such other bodies as are wont to affect the human body,
    and which is present equally in each part of either, or in the
    whole, will be represented by an adequate idea in the mind."

    Demonstratio (quoted, close): *… idea hujus affectionis
    proprietatem A involvet (per propositionem 16 hujus) atque adeo …
    idea hujus affectionis quatenus proprietatem A involvit, erit in
    Deo adæquata quatenus idea corporis humani affectus est hoc est
    (per propositionem 13 hujus) quatenus mentis humanæ naturam
    constituit adeoque (per corollarium propositionis 11 hujus) hæc
    idea est etiam in mente humana adæquata.*

    Mechanisation: for a human mind `m` with object body `c` (the 2p13
    `hconst` pattern), an external body `e` afflicting `c`
    (`afficiturExterno`, the post. 3 vocabulary), and a common property
    `A` (`communeHumanoExterno`), there is an idea of `A` that is
    ADEQUATE and pertains to the mind's essence — the *"in mente
    adæquata"* half read via `pertinetEssentiae` (the 2p11 constitution
    encoding; the 2p22 percipitur alternative disclosed at GAP-40's
    named reading territory), packaged with the in-God halves (P15 for
    `A` and for the idea).

    §5 hypothesis `hcommHumAdequata` (GAP-43, pricing GAP-34): the
    demonstratio's own route is 2p7c's adequacy + 2p16's
    property-involving (*"idea hujus affectionis proprietatem A
    involvet"*) — both downstream rows, not mechanised; the bridge
    travels as one §5 hypothesis of the needed shape.

    Pricing options considered for the bridge (recorded per the
    pricing discipline):
    (a) *Derive from 2p7's bridges + 2p13's constitution* — the
        demonstratio's own route; rejected: it needs 2p7c's adequacy
        and 2p16's involvement (GAP-34's territory — a priced bridge
        in hypothesis clothing, the 2p12 option-(a) precedent).
    (b) *The adequacy bridge as one §5 hypothesis of the needed
        shape* — CHOSEN.
    (c) *Section III axiom on `CausalAxioms`* — rejected on the
        A27-precedent test (per-property content, not structural).

    NOT carried (disclosed): the corollary's aptitude comparison
    (*"mens eo aptior est ad plura adæquate percipiendum quo ejus
    corpus plura habet cum aliis corporibus communia"*) is
    reality-measure territory (the 2p13n precedent, row 1p9 / D5's
    family) — row 2p39c deferred. -/
theorem prop_239_commonHumanBodyAdequate
    (hexists : ∃ g : Thing, IsGod g)
    (hcommHumAdequata : ∀ A c e m : Thing, communeHumanoExterno A →
      Corpus c → afficiturExterno c e → Mens m →
      (∃ i : Thing, Idea i ∧ ideaOf i c ∧ pertinetEssentiae i m) →
      ∃ i : Thing, Idea i ∧ ideaOf i A ∧ IdeaAdequata i ∧
        pertinetEssentiae i m)
    (A c e m : Thing) (hcomm : communeHumanoExterno A)
    (_hcorpus : Corpus c) (haff : afficiturExterno c e) (hm : Mens m)
    (hconst : ∃ i : Thing, Idea i ∧ ideaOf i c ∧ pertinetEssentiae i m) :
    ∃ i : Thing, Idea i ∧ ideaOf i A ∧ IdeaAdequata i ∧
      pertinetEssentiae i m ∧ InGod hexists A ∧ InGod hexists i := by
  obtain ⟨i, hIdea, hof, hAd, hper⟩ :=
    hcommHumAdequata A c e m hcomm _hcorpus haff hm hconst
  exact ⟨i, hIdea, hof, hAd, hper,
    prop_15_omneInDeo hexists A, prop_15_omneInDeo hexists i⟩

end prop_239

/-! ### Propositio II.40 — the adequate followers -/

section prop_240
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.40** — whatsoever ideas in the mind follow from ideas
    which are therein adequate, are also themselves adequate (registry
    row 2p40).

    LA: *Quæcunque ideæ in mente sequuntur ex ideis quæ in ipsa sunt
    adæquatæ, sunt etiam adæquatæ.*
    EN (Elwes): "Whatsoever ideas in the mind follow from ideas which
    are therein adequate, are also themselves adequate."

    Demonstratio (quoted): *Patet. Nam cum dicimus in mente humana
    ideam sequi ex ideis quæ in ipsa sunt adæquatæ, nihil aliud dicimus
    (per corollarium propositionis 11 hujus) quam quod in ipso divino
    intellectu detur idea cujus Deus est causa, non quatenus infinitus
    est nec quatenus plurimarum rerum singularium ideis affectus est
    sed quatenus tantum humanæ mentis essentiam constituit.*

    Mechanisation: an adequate idea `k` pertaining to the mind's
    essence (the *"in ipsa"* reading via `pertinetEssentiae`, the 2p11
    constitution encoding — the 2p22 percipitur alternative disclosed)
    has a follower `j` (`sequiturExIdea`, the new 2p40 vocabulary) which
    is ITSELF adequate, packaged with the derived halves: `j` in God
    (P15), the idea OF `j` in God (2p3's machinery through the hub),
    and `j` caused by God (the P29 route — the demonstratio's *"idea
    cujus Deus est causa"* clause; its quatenus-constituting half is
    the unstatable quatenus attribution, GAP-18(b)).

    §5 hypothesis `hadequatSequuntur` (GAP-43, pricing GAP-34): the
    demonstratio is *"Patet"* — compressed; the adequacy-preservation
    across the follow-relation is exactly the idea/ideatum machinery
    GAP-34's family prices (nothing in the register forces a
    follow-relation on ideas to preserve adequacy — the relation is
    unconstrained vocabulary by design).

    Pricing options considered for the bridge (recorded per the
    pricing discipline):
    (a) *Derive from the idea-ideæ machinery (2p20's) + the adequacy
        definition* — rejected: the follow-relation is unconstrained;
        any "derivation" would re-read the adequacy agreement into it —
        a priced bridge in hypothesis clothing (the 2p12 option-(a)
        precedent).
    (b) *The adequacy-preservation bridge as one §5 hypothesis of the
        needed shape* — CHOSEN.
    (c) *Section III axiom on `CausalAxioms`* — rejected on the
        A27-precedent test (per-relation content, not structural).

    NOT carried (disclosed): the demonstratio's negative quatenus
    exclusions (*"non quatenus infinitus est nec quatenus … ideis
    affectus est"*) are the GAP-18(b) territory. Scholium I (row
    2p40n1) and scholium II (row 2p40n2) — the latter's definitional
    content IS the three-kinds vocabulary (rows
    ont2-cognitioPrimiGeneris / ont2-cognitioSecundiGeneris /
    ont2-cognitioTertiiGeneris, the NaturaNaturans precedent); the
    scholia themselves are quoted, not formalised. -/
theorem prop_240_adequateFollowers
    (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      Cause (god hexists) x)
    (hadequatSequuntur : ∀ m k j : Thing, Mens m → Idea k →
      IdeaAdequata k → pertinetEssentiae k m → Idea j →
      sequiturExIdea j k → IdeaAdequata j)
    (m k j : Thing) (hm : Mens m) (hIdeaK : Idea k) (hAdK : IdeaAdequata k)
    (hperK : pertinetEssentiae k m) (hIdeaJ : Idea j)
    (hseq : sequiturExIdea j k) :
    IdeaAdequata j ∧ InGod hexists j ∧
    ∃ i : Thing, Idea i ∧ ideaOf i j ∧ InGod hexists i ∧
      Cause (god hexists) j := by
  have hAdJ : IdeaAdequata j :=
    hadequatSequuntur m k j hm hIdeaK hAdK hperK hIdeaJ hseq
  obtain ⟨i, hIdea, hof, hInG⟩ := prop_23_ideasOfFollowers hexists hideaform j
  exact ⟨hAdJ, prop_15_omneInDeo hexists j,
    ⟨i, hIdea, hof, hInG,
      (prop_29_allDeterminedByDivineNature hexists hbridge j).2⟩⟩

end prop_240

/-! ### Propositio II.41 — the kinds, falsity and verity -/

section prop_241
variable {Thing : Type u} [Pars2CausalWorld Thing]

/-- **Prop. II.41** — knowledge of the first kind is the only source of
    falsity; knowledge of the second and third kinds is necessarily
    true (registry row 2p41).

    LA: *Cognitio primi generis unica est falsitatis causa, secundi
    autem et tertii est necessario vera.*
    EN (Elwes): "Knowledge of the first kind is the only source of
    falsity, knowledge of the second and third kinds is necessarily
    true."

    Demonstratio (quoted): *Ad primi generis cognitionem illas omnes
    ideas diximus in præcedenti scholio pertinere quæ sunt inadæquatæ
    et confusæ atque adeo (per propositionem 35 hujus) hæc cognitio
    unica est falsitatis causa. Deinde ad cognitionem secundi et tertii
    illas pertinere diximus quæ sunt adæquatæ adeoque (per propositionem
    34 hujus) est necessario vera.*

    Mechanisation (the CLASSIFICATION packaging — labelled near-trivial
    packaging per rule 8 of docs/TRANSPARENCY.md): first-kind knowledge
    is an idea that is NOT adequate; knowledge of the second and third
    kinds is an adequate idea. The theorem packages the two
    classification bridges at the universal level.

    §5 hypotheses `hkindsPrimi` / `hkindsSecTert` (GAP-43, pricing
    GAP-34): the demonstratio's own definitional move — from the
    2p40-scholium-II source-definitions of the kinds to their adequacy
    statuses — needs the idea/ideatum machinery (2p35's falsity = the
    inadequate idea; 2p34's truth = agreement with the ideatum, A6's
    territory); the two bridges travel as separate hypotheses per the
    `hpersist`/`hpersistMed` precedent.

    NOT faked (disclosed): *"unica falsitatis causa"* and *"necessario
    vera"* are NOT encoded — no falsity or verity predicate exists at
    this layer (2p34/2p35 were downstream rows riding A6, GAP-34 — now
    mechanised as priced bridges in GAP-67, still without a register tie); the
    classification of the kinds is what the demonstratio's own move
    licenses, and the falsity/verity readings are the resolution-path
    alternative. -/
theorem prop_241_kindsFalsityVerity
    (hkindsPrimi : ∀ x : Thing, cognitioPrimiGeneris x →
      Idea x ∧ ¬ IdeaAdequata x)
    (hkindsSecTert : ∀ x : Thing, (cognitioSecundiGeneris x ∨
      cognitioTertiiGeneris x) → Idea x ∧ IdeaAdequata x)
    (x : Thing) :
    (cognitioPrimiGeneris x → Idea x ∧ ¬ IdeaAdequata x) ∧
    ((cognitioSecundiGeneris x ∨ cognitioTertiiGeneris x) →
      Idea x ∧ IdeaAdequata x) :=
  ⟨hkindsPrimi x, hkindsSecTert x⟩

end prop_241

section prop_242
variable {Thing : Type u} [Pars2CausalWorld Thing]

/-- **Prop. II.42** — knowledge of the second and third kinds, and not of
    the first kind, teaches us to distinguish the true from the false
    (registry row 2p42).

    LA (verbatim, `texts/ethica2_la.txt`): *Secundi et tertii et non primi
    generis cognitio docet nos verum a falso distinguere.*
    EN (Elwes): "Knowledge of the second and third kinds, not knowledge of
    the first kind, teaches us to distinguish the true from the false."

    Demonstratio (quoted): *Hæc propositio per se patet. Qui enim inter
    verum et falsum scit distinguere, debet adæquatam veri et falsi habere
    ideam hoc est (per II scholium propositionis 40 hujus) verum et falsum
    secundo aut tertio cognitionis genere cognoscere.*

    **PACKAGING+CONSUMES (dual label).** CONSUMES
    `prop_241_kindsFalsityVerity` (real call — the *per II scholium
    propositionis 40 hujus* classification: first-kind items are ideas and
    not adequate, second/third-kind items are ideas and adequate),
    relaying 2p41's own two bridges `hkindsPrimi` / `hkindsSecTert`; the
    theorem then applies its two priced §5 bridges: `hdocent`
    (*adequate idea ⇒ teaches us to distinguish true from false* — the
    demonstratio's *debet adæquatam veri et falsi habere ideam*) and
    `hprimi` (*inadequate idea ⇒ does not*). The *et non primi* limb is
    DERIVED: from `hx` a second/third-kind item is adequate, and if it
    were first-kind it would be inadequate (2p41's classification) yet
    `hdocent` says it distinguishes — contradicting `hprimi`; so
    `¬ cognitioPrimiGeneris x`. **CROSS-REFERENCE (L5)**: 2p40s2 is cited
    (*per II scholium propositionis 40 hujus*) as the definitional source
    of the three kinds — quoted, row `2p40n2`; not a proposition to call.
    2p41 is the mechanised form of what the demonstratio uses, and IS
    called.

    **NOT carried (disclosed).** *docet nos* — the "us" (the human mind as
    subject) is folded into `distinguitVerumAFalso`'s reading (no mind
    slot); *per se patet* is the pricing; *veri et falsi* — the adequate
    idea OF true and OF false is not separately encoded (one predicate,
    2p42's *verum a falso distinguere*); the exclusivity between the three
    kinds is not a register axiom (the kinds are unconstrained fields) —
    the derivation uses 2p41's classification bridges as hypotheses and
    `hprimi`'s asymmetry, disclosed. **VOCABULARY (L4)**:
    `distinguitVerumAFalso` (row `ont2-distinguitVerumAFalso`) — distinct
    from `Vera`/`Falsa`, from the three kind predicates, and from Pars
    IV/V's `intelligit`. **NAME VS CONCLUSION (L11)**: the name states the
    kind-to-distinguishing claim; the conclusion is
    `distinguitVerumAFalso x ∧ ¬ cognitioPrimiGeneris x` for a
    second/third-kind item `x`. No scholium or corollary at 2p42
    (verified). Registry row 2p42. -/
theorem prop_242_kindsVerumAFalso
    (hkindsPrimi : ∀ x : Thing, cognitioPrimiGeneris x →
      Idea x ∧ ¬ IdeaAdequata x)
    (hkindsSecTert : ∀ x : Thing, (cognitioSecundiGeneris x ∨
      cognitioTertiiGeneris x) → Idea x ∧ IdeaAdequata x)
    (hdocent : ∀ x : Thing, Idea x → IdeaAdequata x →
      distinguitVerumAFalso x)
    (hprimi : ∀ x : Thing, Idea x → ¬ IdeaAdequata x →
      ¬ distinguitVerumAFalso x)
    (x : Thing) (hx : cognitioSecundiGeneris x ∨ cognitioTertiiGeneris x) :
    distinguitVerumAFalso x ∧ ¬ cognitioPrimiGeneris x := by
  have h241 := prop_241_kindsFalsityVerity hkindsPrimi hkindsSecTert x
  have h2 : Idea x ∧ IdeaAdequata x := h241.2 hx
  have hd : distinguitVerumAFalso x := hdocent x h2.1 h2.2
  exact ⟨hd, fun hp => hprimi x (h241.1 hp).1 (h241.1 hp).2 hd⟩

end prop_242

/-! ### Propositio II.43 — who has a true idea knows that he has it -/

section prop_243
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]
  [Pars2Comprehension Thing]

/-- **Prop. II.43** — he who has a true idea simultaneously knows that
    he has a true idea, and cannot doubt of the truth of the thing
    perceived (registry row 2p43).

    LA: *Qui veram habet ideam, simul scit se veram habere ideam nec
    de rei veritate potest dubitare.*
    EN (Elwes): "He, who has a true idea, simultaneously knows that he
    has a true idea, and cannot doubt of the truth of the thing
    perceived."

    Demonstratio (quoted, opening, verified at the PROPOSITIO XLIII
    marker of `texts/ethica2_la.txt`): *Idea vera in nobis est illa quæ
    in Deo quatenus per naturam mentis humanæ explicatur, est adæquata
    (per corollarium propositionis 11 hujus). Ponamus itaque dari in
    Deo quatenus per naturam mentis humanæ explicatur, ideam adæquatam
    A. Hujus ideæ debet necessario dari etiam in Deo idea quæ ad Deum
    eodem modo refertur ac idea A (per propositionem 20 hujus cujus
    demonstratio universalis est). At idea A ad Deum referri supponitur
    quatenus per naturam mentis humanæ explicatur; ergo etiam idea ideæ
    A ad Deum eodem modo debet referri hoc est (per idem corollarium
    propositionis 11 hujus) hæc adæquata idea ideæ A erit in ipsa mente
    quæ ideam adæquatam A habet.*

    Mechanisation (the idea-of-idea LOOP): from an adequate idea `i`
    pertaining to a human mind `m`, produce an idea `j` OF `i` that is
    itself adequate and pertains to the same mind — the *"simul scit se
    veram habere ideam"* half read at the idea-level.

    ## M3 Task 1 (D15) — the 2p20 re-route: three of five conjuncts now
    ## DERIVED, the other two still priced

    **Derived** (2p3's idea-forming route through
    `prop_23_ideasOfFollowers`, the machinery `prop_220_ideaOfMindInGod`
    runs on — the demonstratio's *"hujus ideæ debet necessario dari
    etiam in Deo idea … cujus demonstratio universalis est"*): the
    idea-of-idea's EXISTENCE (`Idea j`), its ideatum (`ideaOf j i`), its
    in-God reference (`InGod j`, P15), and — new with A6 (A45) — its
    objective-content fact `objContinetur j i`
    (`Pars2Comprehension.ax6_ideaAgreesWithIdeatum`). The §5 idea-forming
    bridge `hideaform` (GAP-38) travels here, as it does in every Pars II
    theorem that needs an idea to exist.

    **Still priced**, in one narrowed hypothesis `htransfer`: (1) the
    adequacy of `j` (*"hæc adæquata idea ideæ A"*) and (2) its belonging
    to the same mind (*"erit in ipsa mente quæ ideam adæquatam A
    habet"*) — kept as ONE hypothesis because the demonstratio does not
    separate them: both are carried by the single 2p11c move (*"ad Deum
    eodem modo referri … per idem corollarium propositionis 11"*), and
    splitting them would price one textual step twice (the `hpersist`
    inverse).

    **Why A6 does not close the adequacy step** (the honest blocking
    step, with its text): A6 supplies *agreement of idea with ideatum*,
    and D4's EXPLICATIO defines adequate ideas as having the intrinsic
    denominations **with that very agreement excluded** — *"Dico
    intrinsecas ut illam secludam quæ extrinseca est nempe
    convenientiam ideæ cum suo ideato"* (`texts/ethica2_la.txt`,
    DEFINITIONES IV). So the transfer of ADEQUACY is not an A6 theorem;
    it is the 2p11c reference-transfer claim (God refers the idea-of-
    idea the same way he refers the idea), which the register has only
    as `pertinetEssentiae` vocabulary and no rule transporting. The
    re-route therefore narrows the price — it does not retire it.

    Pricing options considered for `htransfer` (recorded per the pricing
    discipline):
    (a) *Derive from 2p20's universal proof plus 2p11c* — the
        demonstratio's own route; PARTIALLY TAKEN (above): the existence
        half now derives, the 2p11c reference-transfer half has no
        register rule (the `pertinetEssentiae` transport is unconstrained
        vocabulary, GAP-40's family).
    (b) *The remaining transfer as one §5 hypothesis* — CHOSEN, narrowed
        to the two claims the 2p11c move carries, existence no longer
        among them.
    (c) *Section III axiom on `CausalAxioms`* — rejected on the
        A27-precedent test: the self-adequacy of ideas is per-idea
        epistemic content, not structural causal machinery.

    NOT faked (disclosed): *"nec de rei veritate potest dubitare"* —
    there is no doubt predicate at this layer (`dubitatio` is 2p49n's
    *"certitudo … non vero dubitationis privatio"* territory); the
    statement's negative half is quoted in the scholium block below and
    NOT encoded. The scholium's *"veritas norma sui et falsi est"* is
    quoted-not-formalised (row 2p43n, the 1p19n pattern). -/
theorem prop_243_trueIdeaKnowsItself
    (hexists : ∃ g : Thing, IsGod g)
    (hideaform : ∀ x : Thing, caditIntellectumInfinitum x →
      ∃ i : Thing, Idea i ∧ ideaOf i x)
    (htransfer : ∀ m i j : Thing, Mens m → IdeaAdequata i →
      pertinetEssentiae i m → Idea j → ideaOf j i →
      IdeaAdequata j ∧ pertinetEssentiae j m)
    (m i : Thing) (hm : Mens m) (hAd : IdeaAdequata i)
    (hper : pertinetEssentiae i m) :
    ∃ j : Thing, Idea j ∧ ideaOf j i ∧ IdeaAdequata j ∧
      pertinetEssentiae j m ∧ InGod hexists i ∧ InGod hexists j ∧
      objContinetur j i := by
  obtain ⟨j, hIj, hofj, _hInG⟩ := prop_23_ideasOfFollowers hexists hideaform i
  obtain ⟨hAdj, hperj⟩ := htransfer m i j hm hAd hper hIj hofj
  exact ⟨j, hIj, hofj, hAdj, hperj,
    prop_15_omneInDeo hexists i, prop_15_omneInDeo hexists j,
    (Pars2Comprehension.ax6_ideaAgreesWithIdeatum j i hIj).mpr hofj⟩

end prop_243

/-! ### Propositio II.44 — reason contemplates things as necessary -/

section prop_244
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.44** — it is not in the nature of reason to regard
    things as contingent, but as necessary (registry row 2p44).

    LA: *De natura rationis non est res ut contingentes sed ut
    necessarias contemplari.*
    EN (Elwes): "It is not in the nature of reason to regard things as
    contingent, but as necessary."

    Demonstratio (quoted): *De natura rationis est res vere percipere
    (per propositionem 41 hujus) nempe (per axioma 6 partis I) ut in se
    sunt hoc est (per propositionem 29 partis I) non ut contingentes
    sed ut necessarias.*

    Mechanisation: for a reason-idea `r` (`cognitioSecundiGeneris r`,
    the 2p40-scholium-II vocabulary) of a thing `x`, `r` regards `x` as
    necessary and does NOT regard it as contingent — the two halves
    priced SEPARATELY as `hrationeNecessario` / `hrationeNonContingens`
    (the `hpersist`/`hpersistMed` precedent: a caller believing only
    one need not pay for the other), with the in-God halves derived
    (P15). This is a labelled *bridge packaging* (rule 8): the
    demonstratio's chain (2p41 → A6 → P29) is entirely
    idea/ideatum-and-modal territory the register lacks.

    Pricing options considered (recorded per the pricing discipline):
    (a) *Derive from 2p41 + Pars I A6 + 1p29* — the demonstratio's own
        route; rejected: 2p41's mechanisation is itself the
        classification packaging (GAP-43) and A6's agreement is
        GAP-34's blocked territory; 1p29's determinism half is
        mechanised but speaks of things, not of how an idea regards
        them — the "ut … contemplari" operator is the missing piece.
    (b) *The two contemplation bridges as separate §5 hypotheses* —
        CHOSEN (GAP-44; the modal reading is GAP-33's family, whose
        `Contingens` predicate lives on the Pars I MODAL layer and is
        not available under the D10 hub — the hub carries no world
        parameter).
    (c) *Fetch the modal layer's `Contingens` into Pars II* — rejected
        for now: it would require a `ModalPars2World` hub (world-indexed
        Pars II vocabulary), a structural extension priced in GAP-33's
        and GAP-37's families rather than a per-theorem bridge.

    NOT carried (disclosed): *"contemplari"/"regard"* is carried by the
    unary-object predicate `necessarioContemplatur r x` (new vocabulary,
    Ontology.lean) — the regarding-act itself has no decomposition. -/
theorem prop_244_reasonNecessity
    (hexists : ∃ g : Thing, IsGod g)
    (hrationeNecessario : ∀ r x : Thing, cognitioSecundiGeneris r →
      ideaOf r x → necessarioContemplatur r x)
    (hrationeNonContingens : ∀ r x : Thing, cognitioSecundiGeneris r →
      Idea r → ideaOf r x → ¬ contingenterContemplatur r x)
    (r x : Thing) (hsec : cognitioSecundiGeneris r) (hIdea : Idea r)
    (hof : ideaOf r x) :
    necessarioContemplatur r x ∧ ¬ contingenterContemplatur r x ∧
      InGod hexists r ∧ InGod hexists x :=
  ⟨hrationeNecessario r x hsec hof,
   hrationeNonContingens r x hsec hIdea hof,
   prop_15_omneInDeo hexists r, prop_15_omneInDeo hexists x⟩


/-- **Prop. II.44, Corollary II** — it is in the nature of reason to
    perceive things under a certain form of eternity (registry row
    2p44c2).

    LA: *De natura rationis est res sub quadam æternitatis specie
    percipere.*
    EN (Elwes): "It is in the nature of reason to perceive things
    under a certain form of eternity (*sub quâdam æternitatis
    specie*)."

    Demonstratio (quoted, close): *… Sed (per propositionem 16 partis
    I) hæc rerum necessitas est ipsa Dei æternæ naturæ necessitas; ergo
    de natura rationis est res sub hac æternitatis specie contemplari.
    Adde quod fundamenta rationis notiones sint (per propositionem 38
    hujus) quæ illa explicant quæ omnibus communia sunt …*

    Mechanisation: for a reason-idea `r` of `x`, `r` perceives `x`
    under a form of eternity (`subSpecieAeternitatis`, new vocabulary,
    Ontology.lean) — one §5 hypothesis `haeternitatisSpecies`, with the
    in-God halves derived (P15).

    Pricing — the honest reading (GAP-44; the "eternity species" phrase
    is NEW §5 territory, not a mechanised Pars I notion):
    (a) *Derive from 2p44 + 1p16 + 2p38* — the demonstratio's own chain;
        rejected: 1p16's necessity-of-God is mechanised only as A27's
        coverage shape (`prop_16_exNecessitateDivinae`), which says
        nothing about a form of CONCEPTION; 2p38's common notions are
        `communeOmnibusPartiToti` vocabulary with no time-relation
        clause. The "species" is a mode of regarding — the same gap
        that blocks 2p44's two halves.
    (b) *The one §5 bridge* — CHOSEN.
    (c) *Identify `subSpecieAeternitatis r x` with `necessarioContemplatur
        r x` by definition* — REJECTED: the corollary draws a
        consequence (P44 → c2) and its demonstratio works to connect
        necessity with God's eternal nature; defining the two predicates
        equal would make the corollary true by abbreviation, erasing the
        very step Spinoza demonstrates (and pre-empting the
        fifth-part use of the phrase, which the scholium flags).
    (d) *A fresh Section III axiom on eternity-species* — rejected: the
        A27-precedent test (per-regarding content), and the phrase is
        Spinoza's own label for the intellectual love arc of Pars V,
        where its home is. -/
theorem prop_244c2_subSpecieAeternitatis
    (hexists : ∃ g : Thing, IsGod g)
    (haeternitatisSpecies : ∀ r x : Thing, cognitioSecundiGeneris r →
      Idea r → ideaOf r x → subSpecieAeternitatis r x)
    (r x : Thing) (hsec : cognitioSecundiGeneris r) (hIdea : Idea r)
    (hof : ideaOf r x) :
    subSpecieAeternitatis r x ∧ InGod hexists r ∧ InGod hexists x :=
  ⟨haeternitatisSpecies r x hsec hIdea hof,
   prop_15_omneInDeo hexists r, prop_15_omneInDeo hexists x⟩

/-! ## Propositio II.44, Scholium — quoted, not formalised (row 2p44n)

  LA (opening): *Qua autem ratione hoc fiat paucis explicabo. Ostendimus
  supra (propositione 17 hujus cum ejus corollario) mentem, quamvis res
  non existant, eas tamen semper ut sibi præsentes imaginari nisi causæ
  occurrant quæ earum præsentem existentiam secludant.*
  EN (Elwes): "How this way of looking at things arises, I will briefly
  explain.  We have shown above (II. xvii. and Coroll.) that the mind
  always regards things as present to itself, even though they be not
  in existence, until some causes arise which exclude their existence
  and presence."

  The scholium is the imagination's contingency-via-time account and is
  quoted whole, not formalised (the 1p19n pattern): its machinery is
  2p17 (the mind imagines things as present) and 2p18 (the association
  of simultaneous affections) — both unmechanised rows (2p17/2p18 are
  not in this development) — plus an imagination-of-TIME the register
  cannot express at all ("nemo dubitat quin etiam tempus imaginemur
  nempe ex eo quod corpora alia aliis tardius vel celerius … moveri
  imaginemur").

  ANCHOR (verbatim, the child Peter/Paul/Simeon example): LA *Ponamus
  itaque puerum qui heri prima vice hora matutina viderit Petrum,
  meridiana autem Paulum et vespertina Simeonem atque hodie iterum
  matutina hora Petrum.* EN (Elwes): "Thus, let us suppose that a child
  yesterday saw Peter for the first time in the morning, Paul at noon,
  and Simon in the evening ; then, that today he again sees Peter in
  the morning." The example's conclusion — the wavering imagination
  ("Fluctuabitur itaque ejus imaginatio … utrumque contingenter futurum
  contemplabitur") — is the contingency-via-time phenomenon the
  corollary denies of reason; the quotation, not a theorem, is what
  this development can honestly carry. -/

end prop_244

/-! The 2p44 Corollary I theorem takes no axiom stack (its bridge is
  vocabulary-only) — kept in its own section so `prop_244`'s
  `CausalAxioms` variable is not silently carried. -/

section prop_244c1
variable {Thing : Type u} [Pars2World Thing]

/-- **Prop. II.44, Corollary I** — hence it follows that it is only
    through the imagination that we consider things, whether in respect
    to the future or the past, as contingent (registry row 2p44c1).

    LA: *Hinc sequitur a sola imaginatione pendere quod res tam
    respectu præteriti quam futuri ut contingentes contemplemur.*
    EN (Elwes): "Hence it follows, that it is only through our
    imagination that we consider things, whether in respect to the
    future or the past, as contingent."

    Mechanisation: if `r` regards `x` as contingent, then `r` is an
    idea and first-kind knowledge (`cognitioPrimiGeneris` — opinion or
    imagination, the 2p40-scholium-II vocabulary), and NOT second-kind:
    the *"a sola imaginatione"* exclusivity read as the two claims in
    one §5 bridge `himagContingens` (GAP-44, over GAP-33's family —
    contingency's epistemic home is the imagination, which is why the
    modal layer's `Contingens` cannot supply it: the corollary is about
    a *way of regarding*, not about existence-at-a-world).

    Pricing options considered: (a) derive from 2p44 + the kinds
    vocabulary — rejected: 2p44 gives reason's necessity, not the
    converse implication toward imagination; the demonstratio's implied
    "everything else is imagination" is the classification bridge
    GAP-43's 2p41 already prices, instantiated here; (b) the one §5
    bridge — CHOSEN; (c) Section III axiom — rejected on the
    A27-precedent test (per-regarding content). -/
theorem prop_244c1_imaginationContingency
    (himagContingens : ∀ r x : Thing, contingenterContemplatur r x →
      Idea r ∧ cognitioPrimiGeneris r ∧ ¬ cognitioSecundiGeneris r)
    (r x : Thing) (hcont : contingenterContemplatur r x) :
    Idea r ∧ cognitioPrimiGeneris r ∧ ¬ cognitioSecundiGeneris r :=
  himagContingens r x hcont

end prop_244c1

/-! ### Propositio II.45 — every idea involves God's essence -/

section prop_245
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.45** — every idea of every body, or of every particular
    thing actually existing, necessarily involves the eternal and
    infinite essence of God (registry row 2p45).

    LA: *Unaquæque cujuscunque corporis vel rei singularis actu
    existentis idea Dei æternam et infinitam essentiam necessario
    involvit.*
    EN (Elwes): "Every idea of every body, or of every particular thing
    actually existing, necessarily involves the eternal and infinite
    essence of God."

    Demonstratio (quoted): *Idea rei singularis actu existentis ipsius
    rei tam essentiam quam existentiam necessario involvit (per
    corollarium propositionis 8 hujus). At res singulares (per
    propositionem 15 partis I) non possunt sine Deo concipi sed quia
    (per propositionem 6 hujus) Deum pro causa habent quatenus sub
    attributo consideratur cujus res ipsæ modi sunt, debent necessario
    earum ideæ (per axioma 4 partis I) ipsarum attributi conceptum hoc
    est (per definitionem 6 partis I) Dei æternam et infinitam
    essentiam involvere.*

    Mechanisation: for an idea `i` of a particular thing `x`
    (`ResSingularis x`), `i` involves God's essence
    (`involvitEssentiamDei`, new vocabulary) — one §5 hypothesis
    `hideaInvolvit`, with the in-God halves derived (P15).

    Pricing (GAP-44 — over GAP-34's A6/involvement family; the
    demonstratio's four cited steps are each downstream):
    2p8c's essence-and-existence involvement is a quoted, deferred row
    (2p8c); P15 and 2p6 are mechanised as coverage results but say
    nothing about ideas; A4 of Pars I (`ax4_effectIntelligibleThrough
    Cause`) is an epistemic-dependence axiom, not an involvement
    calculus; and Def. VI of Pars I gives the attribute-essence identity
    only for substances. The step "ideas must involve the conception of
    the attribute" is exactly the comprehension bridge A6's family
    prices — priced here as the one §5 hypothesis (options (a) derive,
    rejected: it re-reads the involvement into the coverage results; (b)
    one bridge, chosen; (c) Section III axiom on `CausalAxioms`,
    rejected on the A27-precedent test — per-idea content).

    NOT carried (disclosed): *"actu existentis"* — the layer's things
    are all actual (no existence predicate to qualify), so
    `ResSingularis x` is the kept textual qualifier (the 2p8
    kept-but-unused precedent is the mirror case: there the non-existent
    scope was unexpressible, here the actual one is vacuous); the 2p45
    SCHOLIUM (*"Hic per existentiam non intelligo durationem …"*) is
    quoted in the row's notes — D5's duration contrast is
    `duratioIndefinita`'s territory, not encoded. -/
theorem prop_245_ideaInvolvesDeiEssentia
    (hexists : ∃ g : Thing, IsGod g)
    (hideaInvolvit : ∀ i x : Thing, Idea i → ideaOf i x →
      ResSingularis x → involvitEssentiamDei i)
    (i x : Thing) (hIdea : Idea i) (hof : ideaOf i x)
    (hres : ResSingularis x) :
    involvitEssentiamDei i ∧ InGod hexists i ∧ InGod hexists x :=
  ⟨hideaInvolvit i x hIdea hof hres,
   prop_15_omneInDeo hexists i, prop_15_omneInDeo hexists x⟩

end prop_245

/-! ### Propositio II.46 — that cognition is adequate -/

section prop_246
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.46** — the knowledge of the eternal and infinite essence
    of God which every idea involves is adequate and perfect (registry
    row 2p46).

    LA: *Cognitio æternæ et infinitæ essentiæ Dei quam unaquæque idea
    involvit, est adæquata et perfecta.*
    EN (Elwes): "The knowledge of the eternal and infinite essence of
    God which every idea involves is adequate and perfect."

    Demonstratio (quoted): *Demonstratio præcedentis propositionis
    universalis est et sive res ut pars sive ut totum consideretur, ejus
    idea sive totius sit sive partis (per propositionem præcedentem) Dei
    æternam et infinitam essentiam involvet. Quare id quod cognitionem
    æternæ et infinitæ essentiæ Dei dat, omnibus commune et æque in
    parte ac in toto est adeoque (per propositionem 38 hujus) erit hæc
    cognitio adæquata.*

    Mechanisation: the demonstratio's own reduction is *"per
    propositionem 38"* — so the theorem consumes 2p38's priced bridge
    shape verbatim (`hcommAdequata` → GAP-43; note the M3 Task 1
    re-route narrowed *2p38's own* hypothesis into
    `hcommIntrinseca` + `hcommPercipitur`, but this consumer is left on
    the M2 bundle shape: its conclusion has no `percipitur` conjunct, so
    it needs only the adequacy half, and re-shaping it would be churn
    without a mechanisation gain — recorded rather than silently
    diverging) plus the
    demonstratio's identification step *"id quod cognitionem dat …
    omnibus commune et æque in parte ac in toto est"* as
    `hcognitioDeiCommunis` (GAP-44). Given a cognition `c` of God's
    essence (`cognitioEssentiaeDei`, new vocabulary) and a mind whose
    idea of `c` pertains to it, the idea is adequate — the *"adecuata"*
    half; the in-God halves are derived (P15).

    NOT faked (disclosed): *"et perfecta"* — the register has
    `Perfectio` (D6's reality-perfection) but no bridge from adequacy to
    perfection, and D6's synonymy is reality/perfection, not
    adequacy/perfection; the word is quoted and not encoded (the
    2p41 falsity/verity precedent). Pricing options: (a) derive from
    2p45 + 2p38 — rejected, 2p45's involvement is itself §5 and 2p38's
    bridge is already the priced hypothesis consumed here (deriving
    would restate it); (b) consume 2p38's bridge + the one
    commonness bridge — CHOSEN; (c) Section III axiom — rejected
    (per-cognition content). -/
theorem prop_246_cognitionOfDeiEssentiaAdequate
    (hexists : ∃ g : Thing, IsGod g)
    (hcognitioDeiCommunis : ∀ c : Thing, cognitioEssentiaeDei c →
      communeOmnibusPartiToti c)
    (hcommAdequata : ∀ A m : Thing, communeOmnibusPartiToti A → Mens m →
      (∃ i : Thing, Idea i ∧ ideaOf i A ∧ pertinetEssentiae i m) →
      ∃ i : Thing, Idea i ∧ ideaOf i A ∧ IdeaAdequata i)
    (c m : Thing) (hc : cognitioEssentiaeDei c) (_hm : Mens m)
    (hconst : ∃ i : Thing, Idea i ∧ ideaOf i c ∧ pertinetEssentiae i m) :
    InGod hexists c ∧
      ∃ i : Thing, Idea i ∧ ideaOf i c ∧ IdeaAdequata i ∧
        InGod hexists i := by
  obtain ⟨i, hIdea, hof, hAd⟩ :=
    hcommAdequata c m (hcognitioDeiCommunis c hc) _hm hconst
  exact ⟨prop_15_omneInDeo hexists c,
    ⟨i, hIdea, hof, hAd, prop_15_omneInDeo hexists i⟩⟩

end prop_246

/-! ### Propositio II.47 — the human mind has that cognition -/

section prop_247
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.47** — the human mind has an adequate knowledge of the
    eternal and infinite essence of God (registry row 2p47).

    LA: *Mens humana adæquatam habet cognitionem æternæ et infinitæ
    essentiæ Dei.*
    EN (Elwes): "The human mind has an adequate knowledge of the eternal
    and infinite essence of God."

    Demonstratio (quoted): *Mens humana ideas habet (per propositionem
    22 hujus) ex quibus (per propositionem 23 hujus) se suumque corpus
    (per propositionem 19 hujus) et (per corollarium I propositionis 16
    et per propositionem 17 hujus) corpora externa ut actu existentia
    percipit adeoque (per propositiones 45 et 46 hujus) cognitionem
    æternæ et infinitæ essentiæ Dei habet adæquatam.*

    Mechanisation — the arc's composition theorem (it CONSUMES 2p45's
    involvement and 2p46's adequacy bridge, exactly as the demonstratio
    cites "per propositiones 45 et 46 hujus"): from a mind `m` with an
    idea `i` of a particular thing `x` (the 2p22/2p23 route, §5
    `hmindideas` — GAP-42's arc), `i` involves God's essence (2p45's
    `hideaInvolvit`, reused), the involved essence IS a cognition
    (`hdeiCognitio`, the demonstratio-and-statement's *"quam unaquæque
    idea involvit"* identification), that cognition is common to all
    (2p46's `hcognitioDeiCommunis`) and its idea in the mind is adequate
    (2p46/2p38's `hcommAdequata`). The remaining bridge — that the
    cognition of God's essence is an idea OF THE MIND (`hconnect`, the
    2p12 `hconst` shape) — is §5 (GAP-44). In-God halves derived (P15);
    the mind's idea `k` of the cognition is derived from the bridge.

    Pricing options for `hconnect`: (a) derive from 2p22/2p23's arc —
    rejected: those rows' mechanisation (GAP-42) delivers perception
    bridges, not idea-membership of a *derived* cognition; (b) the
    §5 bridge of the `hconst` shape — CHOSEN; (c) Section III axiom —
    rejected (per-mind content).

    NOT carried (disclosed): the demonstratio's perceptual clauses
    (*"se suumque corpus … et corpora externa ut actu existentia
    percipit"*) are 2p19/2p22/2p23's rows' content, consumed only
    through `hmindideas`; the scholium's error theory is quoted below
    (row 2p47n). -/
theorem prop_247_mindKnowsDeiEssentiam
    (hexists : ∃ g : Thing, IsGod g)
    (hmindideas : ∀ m : Thing, Mens m →
      ∃ i x : Thing, Idea i ∧ ideaOf i x ∧ pertinetEssentiae i m ∧
        ResSingularis x)
    (hideaInvolvit : ∀ i x : Thing, Idea i → ideaOf i x →
      ResSingularis x → involvitEssentiamDei i)
    (hdeiCognitio : ∀ i : Thing, involvitEssentiamDei i →
      ∃ c : Thing, cognitioEssentiaeDei c)
    (hconnect : ∀ m i c : Thing, Mens m → Idea i → pertinetEssentiae i m →
      cognitioEssentiaeDei c →
      ∃ k : Thing, Idea k ∧ ideaOf k c ∧ pertinetEssentiae k m)
    (hcognitioDeiCommunis : ∀ c : Thing, cognitioEssentiaeDei c →
      communeOmnibusPartiToti c)
    (hcommAdequata : ∀ A m : Thing, communeOmnibusPartiToti A → Mens m →
      (∃ i : Thing, Idea i ∧ ideaOf i A ∧ pertinetEssentiae i m) →
      ∃ i : Thing, Idea i ∧ ideaOf i A ∧ IdeaAdequata i)
    (m : Thing) (hm : Mens m) :
    ∃ c k : Thing, cognitioEssentiaeDei c ∧ Idea k ∧ ideaOf k c ∧
      IdeaAdequata k ∧ InGod hexists c ∧ InGod hexists k := by
  obtain ⟨i, x, hIdea, hof, hper, hres⟩ := hmindideas m hm
  have hinv : involvitEssentiamDei i := hideaInvolvit i x hIdea hof hres
  obtain ⟨c, hc⟩ := hdeiCognitio i hinv
  obtain ⟨k, hIk, hofk, hperk⟩ := hconnect m i c hm hIdea hper hc
  obtain ⟨k', hIk', hofk', hAd⟩ :=
    hcommAdequata c m (hcognitioDeiCommunis c hc) hm ⟨k, hIk, hofk, hperk⟩
  exact ⟨c, k', hc, hIk', hofk', hAd,
    prop_15_omneInDeo hexists c, prop_15_omneInDeo hexists k'⟩

/-! ## Propositio II.47, Scholium — quoted, not formalised (row 2p47n)

  LA (opening): *Hinc videmus Dei infinitam essentiam ejusque
  æternitatem omnibus esse notam.*
  EN (Elwes): "Hence we see, that the infinite essence and the eternity
  of God are known to all."

  ANCHOR (verbatim, the name-God-joined-to-images error theory): LA
  *Quod autem homines non æque claram Dei ac notionum communium habeant
  cognitionem, inde fit quod Deum imaginari nequeant ut corpora et quod
  nomen "Deus" junxerunt imaginibus rerum quas videre solent.* EN
  (Elwes): "Men have not so clear a knowledge of God as they have of
  general notions, because they are unable to imagine God as they do
  bodies, and also because they have associated the name God with
  images of things that they are in the habit of seeing."

  Quoted, not formalised (the 1p19n pattern): the scholium's diagnosis
  turns on imagination (2p17/2p18, unmechanised) and on a
  language/name→image relation the register does not have at all
  ("plerique errores in hoc solo consistunt quod scilicet nomina rebus
  non recte applicamus" — the circle-lines and calculation-on-paper
  examples are quoted in the registry row's notes, not encoded). The
  scholium's positive half — that from this knowledge "plurima posse
  deducere quæ adæquate cognoscamus atque adeo tertium illud cognitionis
  genus formare" — is 2p40c2's third-kind vocabulary plus the Pars V
  promise ("in quinta parte erit nobis dicendi locus"), not a theorem
  here. -/

end prop_247

/-! ### Propositio II.48 — no absolute or free will -/

section prop_248
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.48** — in the mind there is no absolute or free will; but
    the mind is determined to wish this or that by a cause which has
    also been determined by another cause, and this last by another, and
    so on to infinity (registry row 2p48).

    LA: *In mente nulla est absoluta sive libera voluntas sed mens ad
    hoc vel illud volendum determinatur a causa quæ etiam ab alia
    determinata est et hæc iterum ab alia et sic in infinitum.*
    EN (Elwes): "In the mind there is no absolute or free will ; but the
    mind is determined to wish this or that by a cause, which has also
    been determined by another cause, and this last by another cause,
    and so on to infinity."

    Demonstratio (quoted): *Mens certus et determinatus modus cogitandi
    est (per propositionem 11 hujus) adeoque (per corollarium II
    propositionis 17 partis I) suarum actionum non potest esse causa
    libera sive absolutam facultatem volendi et nolendi habere non
    potest sed ad hoc vel illud volendum (per propositionem 28 partis
    I) determinari debet a causa quæ etiam ab alia determinata est et
    hæc iterum ab alia etc.*

    Mechanisation — the arc's cleanest chain, consuming Pars I through
    the D10 hub:
    - the FIRST half (*no free will*): the mind is a mode of thinking
      (§5 `hmensmode` — 2p11's *"certus et determinatus modus
      cogitandi"*, GAP-40's arc; `Mens` is otherwise unconstrained), so
      it cannot be a substance (P1's disjointness,
      `prop_1_substanceDisjointFromModes`), while P1p17c2's priced
      converse (`hD7only` — what is free is a substance, GAP-23's
      family) would make a free mind one: hence `¬ Free m`. The
      *"absoluta facultas volendi"* wording is disclosed, not faked —
      there are no faculty-objects in the universe (the 2p48 scholium's
      own point, quoted below: faculties are *"entia metaphysica vel
      universalia"*), so the statement is carried by `¬ Free` on the
      mind.
    - the SECOND half (the regress): for every volition `v`
      (`Volitio`, the 2p49 sive-vocabulary) pertaining to the mind,
      P28's mechanised regress (`prop_28_regress`, reused verbatim)
      yields a `Nat`-indexed chain of finite causes starting at `v` —
      Spinoza's *"et hæc iterum ab alia et sic in infinitum"* as the
      chain form. P28's own §5 stack travels: `hfincover`/`hfinroute`
      (GAP-32) plus `hvolitioFinita` (a volition is finite and
      determinate — priced here, GAP-44; the volition-as-mode step).
    - derived: everything above needs no in-God claim, so `hexists` is
      not a parameter of this theorem.

    Pricing options considered (for `hmensmode`/`hvolitioFinita`):
    (a) derive the mind's modality from 2p11's mechanisation — rejected:
      2p11's row encodes the constitution relation
      (`pertinetEssentiae`), not `Mode m` (that derivation is GAP-40's
      named open reading); (b) the two §5 hypotheses — CHOSEN;
    (c) Section III axiom — rejected on the A27-precedent test
      (per-mind and per-volition content). -/
theorem prop_248_noFreeWill
    (hD7only : ∀ x : Thing, freelyExistent x → Substance x)
    (hmensmode : ∀ m : Thing, Mens m → Mode m)
    (hvolitioFinita : ∀ v : Thing, Volitio v → finitaDeterminateExistens v)
    (hfincover : ∀ x : Thing, finitaDeterminateExistens x →
      ∃ y : Thing, finitaDeterminateExistens y ∧
        sequiturModificationeFinita x y)
    (hfinroute : ∀ x y : Thing, finitaDeterminateExistens x →
      sequiturModificationeFinita x y → Cause y x)
    (m : Thing) (hm : Mens m) :
    ¬ Free m ∧ ∀ v : Thing, Volitio v → pertinetEssentiae v m →
      ∃ f : Nat → Thing, f 0 = v ∧ ∀ n : Nat,
        finitaDeterminateExistens (f n) ∧ Cause (f (n + 1)) (f n) := by
  refine ⟨?_, ?_⟩
  · intro hfree
    exact prop_1_substanceDisjointFromModes m (hD7only m hfree)
      (hmensmode m hm)
  · intro v hv _
    exact prop_28_regress hfincover hfinroute v (hvolitioFinita v hv)

/-! ## Propositio II.48, Scholium — quoted, not formalised (row 2p48n)

  LA (opening): *Eodem hoc modo demonstratur in mente nullam dari
  facultatem absolutam intelligendi, cupiendi, amandi etc. Unde sequitur
  has et similes facultates vel prorsus fictitias vel nihil esse præter
  entia metaphysica vel universalia quæ ex particularibus formare
  solemus.*
  EN (Elwes): "In the same way it is proved, that there is in the mind
  no absolute faculty of understanding, desiring, loving, &c.  Whence
  it follows, that these and similar faculties are either entirely
  fictitious, or are merely abstract and general terms, such as we are
  accustomed to put together from particular things."

  Quoted, not formalised (the 1p19n pattern): the scholium is the
  faculty-critique — the lapidity-to-stone / man-to-Peter-and-Paul
  analogy (LA: *Adeo ut intellectus et voluntas ad hanc et illam ideam
  vel ad hanc et illam volitionem eodem modo sese habeant ac lapideitas
  ad hunc et illum lapidem vel ut homo ad Petrum et Paulum.*) — and the
  universals-as-confused-images machinery is 2p40n1's territory
  (unmechanised); "vel prorsus fictitias vel nihil esse præter entia
  metaphysica" is a denial of faculty-objects the universe cannot even
  state (no faculty sort). The scholium's forward pointer to 2p49
  (*"Inquirendum … est an in mente alia affirmatio et negatio detur
  præter illam quam idea quatenus idea est, involvit, qua de re vide
  sequentem propositionem"*) is the next theorem's subject and is
  carried by it. -/

end prop_248

/-! ### Propositio II.49 — no volition beyond what the idea involves -/

section prop_249
variable {Thing : Type u} [Pars2CausalWorld Thing] [CausalAxioms Thing]

/-- **Prop. II.49** — in the mind there is no volition or affirmation and
    negation, save that which an idea, inasmuch as it is an idea,
    involves (registry row 2p49).

    LA: *In mente nulla datur volitio sive affirmatio et negatio præter
    illam quam idea quatenus idea est, involvit.*
    EN (Elwes): "There is in the mind no volition or affirmation and
    negation, save that which an idea, inasmuch as it is an idea,
    involves."

    Demonstratio (quoted, close): *… hæc affirmatio (per axioma 3
    hujus) non potest etiam sine idea trianguli esse … Porro hæc
    trianguli idea hanc eandem affirmationem involvere debet nempe quod
    tres ejus anguli æquentur duobus rectis. Quare et vice versa hæc
    trianguli idea sine hac affirmatione nec esse nec concipi potest
    adeoque (per definitionem 2 hujus) hæc affirmatio ad essentiam ideæ
    trianguli pertinet nec aliud præter ipsam est.*

    Mechanisation: for a volition `v` of a mind `m` (`Volitio` unfolds
    by definition into `Affirmatio v ∨ Negatio v`, the statement's own
    sive), there is an idea `i` pertaining to the same mind that
    involves that affirmation (`involvitAffirmationem i v`) — the
    *"præter illam quam idea … involvit"* half as ONE §5 bridge
    `haffirmatioInIdea` (GAP-44, over GAP-16's will/intellect
    territory); AND `v` has a determining cause, DERIVED from 2p48's
    regress (the demonstratio's own *"per propositionem præcedentem"*
    first move — this theorem consumes `prop_248_noFreeWill` and reads
    the chain's first link). In-God halves derived (P15).

    Pricing options considered for the affirmation bridge (the NEW
    vocabulary's load-bearing step; `Affirmatio`, `Negatio`,
    `involvitAffirmationem`, `Volitio` are Ontology.lean rows):
    (a) *Define "volition" as "the affirmation an idea involves"* —
        rejected: it would make 2p49 true by abbreviation; the
        demonstratio argues FROM the case (the triangle) TO the general
        claim, and treats the affirmation's essence-belonging
        (*"ad essentiam ideæ … pertinet"*) as a conclusion drawn by D2,
        not as a definition — a definition would erase the argument.
    (b) *Identity of the volition and the idea (`v = i`)* — rejected:
        that is the strong reading (the 2p7c/2p21n identity family,
        GAP-40's named reading; kernel fact, separate sentence: the
        pointwise identity is not derivable — `pointwiseIdentityFails`,
        `Models/ParallelismBench.lean`), and 2p49's demonstratio
        concludes essence-belonging (`pertinetEssentiae`), which the
        involvement bridge carries without identity.
    (c) *The involvement bridge as one §5 hypothesis* — CHOSEN
        (GAP-44; the `pertinetEssentiae` reading of the demonstratio's
        conclusion is recorded as the alternative resolution path).
    (d) *Section III axiom* — rejected on the A27-precedent test.

    NOT faked (disclosed): the demonstratio's *"Idem enim est si dicam
    quod A conceptum B debeat involvere ac quod A sine B non possit
    concipi"* and its A3' invocation (*"hæc affirmatio … non potest
    etiam sine idea trianguli esse"*) run on the conceptual-dependence
    relation ("nec esse nec concipi") the register carries only as
    unary predicates (`conceivedThroughAnother`, `inBeingThrough`), so
    the biconditional *"et vice versa"* is not stated; the *"nulla
    datur … præter"* exclusivity is carried by the bridge's shape (every
    volition of the mind gets its idea), not by a negative universal
    over a universe of volitions the layer cannot enumerate. -/
theorem prop_249_volitioIsIdea
    (hexists : ∃ g : Thing, IsGod g)
    (hD7only : ∀ x : Thing, freelyExistent x → Substance x)
    (hmensmode : ∀ m : Thing, Mens m → Mode m)
    (hvolitioFinita : ∀ v : Thing, Volitio v → finitaDeterminateExistens v)
    (hfincover : ∀ x : Thing, finitaDeterminateExistens x →
      ∃ y : Thing, finitaDeterminateExistens y ∧
        sequiturModificationeFinita x y)
    (hfinroute : ∀ x y : Thing, finitaDeterminateExistens x →
      sequiturModificationeFinita x y → Cause y x)
    (haffirmatioInIdea : ∀ a m : Thing, (Affirmatio a ∨ Negatio a) →
      Mens m → pertinetEssentiae a m →
      ∃ i : Thing, Idea i ∧ pertinetEssentiae i m ∧
        involvitAffirmationem i a)
    (m : Thing) (hm : Mens m) :
    ¬ Free m ∧ ∀ v : Thing, Volitio v → pertinetEssentiae v m →
      (∃ i : Thing, Idea i ∧ pertinetEssentiae i m ∧
        involvitAffirmationem i v ∧ InGod hexists i) ∧
      (∃ c : Thing, Cause c v) ∧ InGod hexists v := by
  have h248 := prop_248_noFreeWill hD7only hmensmode hvolitioFinita
    hfincover hfinroute m hm
  refine ⟨h248.1, ?_⟩
  intro v hv hper
  have hchain := h248.2 v hv hper
  obtain ⟨f, hf0, hfall⟩ := hchain
  have hcause : Cause (f (0 + 1)) v := by
    simpa [hf0] using (hfall 0).2
  obtain ⟨i, hIdea, hperi, hinv⟩ := haffirmatioInIdea v m hv hm hper
  exact ⟨⟨i, hIdea, hperi, hinv, prop_15_omneInDeo hexists i⟩,
    ⟨f (0 + 1), hcause⟩, prop_15_omneInDeo hexists v⟩

/-- **Prop. II.49, Corollary** — will and understanding are one and the
    same (registry row 2p49c).

    LA: *Voluntas et intellectus unum et idem sunt.*
    EN (Elwes): "Will and understanding are one and the same."

    Demonstratio (quoted): *Voluntas et intellectus nihil præter ipsas
    singulares volitiones et ideas sunt (per propositionem 48 hujus et
    ejusdem scholium). At singularis volitio et idea (per propositionem
    præcedentem) unum et idem sunt, ergo voluntas et intellectus unum
    et idem sunt.*

    Mechanisation — the corollary's own two-premise structure:
    - the FIRST direction (volition → idea) is 2p49's theorem,
      CONSUMED: `prop_249_volitioIsIdea`'s second conjunct, projected.
      (Its `¬ Free m` half is not repeated — the corollary is about the
      pairing, not the freedom denial.)
    - the SECOND direction (idea → volition: every idea involves an
      affirmation or negation — the demonstratio's *"singularis volitio
      et idea … unum et idem"* read from the idea side) is the converse
      bridge `hideaInvolvitAffirmationem`, §5 (GAP-44; the demonstratio
      cites 2p49 for it, so mechanising the same bridge from the other
      side is the honest split — the two directions are NOT made one
      hypothesis, per the `hpersist`/`hpersistMed` precedent).

    Labelled honestly: with both directions in place the corollary's
    content is a *pairing packaging* — the substantive claim (*"unum et
    idem"*) is that nothing in the will is beyond the intellect and
    vice versa, which is exactly the two directions; the identity
    wording itself is not encoded as thing-identity (`v = i`), for the
    reason given in 2p49's option (b). Registry row 2p49c. -/
theorem prop_249c_willIntellectSame
    (hexists : ∃ g : Thing, IsGod g)
    (hD7only : ∀ x : Thing, freelyExistent x → Substance x)
    (hmensmode : ∀ m : Thing, Mens m → Mode m)
    (hvolitioFinita : ∀ v : Thing, Volitio v → finitaDeterminateExistens v)
    (hfincover : ∀ x : Thing, finitaDeterminateExistens x →
      ∃ y : Thing, finitaDeterminateExistens y ∧
        sequiturModificationeFinita x y)
    (hfinroute : ∀ x y : Thing, finitaDeterminateExistens x →
      sequiturModificationeFinita x y → Cause y x)
    (haffirmatioInIdea : ∀ a m : Thing, (Affirmatio a ∨ Negatio a) →
      Mens m → pertinetEssentiae a m →
      ∃ i : Thing, Idea i ∧ pertinetEssentiae i m ∧
        involvitAffirmationem i a)
    (hideaInvolvitAffirmationem : ∀ i m : Thing, Idea i → Mens m →
      pertinetEssentiae i m →
      ∃ a : Thing, Volitio a ∧ pertinetEssentiae a m ∧
        involvitAffirmationem i a)
    (m : Thing) (hm : Mens m) :
    (∀ v : Thing, Volitio v → pertinetEssentiae v m →
      ∃ i : Thing, Idea i ∧ pertinetEssentiae i m ∧
        involvitAffirmationem i v) ∧
    (∀ i : Thing, Idea i → pertinetEssentiae i m →
      ∃ a : Thing, Volitio a ∧ pertinetEssentiae a m ∧
        involvitAffirmationem i a) := by
  have h249 := prop_249_volitioIsIdea hexists hD7only hmensmode
    hvolitioFinita hfincover hfinroute haffirmatioInIdea m hm
  refine ⟨?_, ?_⟩
  · intro v hv hper
    obtain ⟨⟨i, hIdea, hperi, hinv, _⟩, _⟩ := h249.2 v hv hper
    exact ⟨i, hIdea, hperi, hinv⟩
  · intro i hIdea hper
    exact hideaInvolvitAffirmationem i m hIdea hm hper

/-! ## Propositio II.49, Scholium — quoted, not formalised (row 2p49n)

  LA (opening): *His causam quæ communiter erroris esse statuatur,
  sustulimus. Supra autem ostendimus falsitatem in sola privatione quam
  ideæ mutilatæ et confusæ involvunt, consistere. Quare idea falsa
  quatenus falsa est, certitudinem non involvit.*
  EN (Elwes): "We have thus removed the cause which is commonly assigned
  for error.  For we have shown above, that falsity consists solely in
  the privation of knowledge involved in ideas which are fragmentary and
  confused."

  The scholium is the arc's longest and is quoted whole, not formalised
  (the 1p19n pattern). Its parts, with their unmechanised machinery:
  - the certainty/falsity contrast (LA: *Nam per certitudinem quid
    positivum intelligimus (vide propositionem 43 hujus cum ejusdem
    scholio) non vero dubitationis privationem. At per certitudinis
    privationem falsitatem intelligimus.*) — no certainty or falsity
    predicate exists (2p43's `dubitatio` note; GAP-34's family);
  - the three-way distinction the scholium says its readers must draw
    (*"ut accurate distinguant inter ideam sive mentis conceptum et
    inter imagines rerum quas imaginamur. Deinde necesse est ut
    distinguant inter ideas et verba"*) — image/word/idea is 2p17/2p18
    plus a language layer the register lacks;
  - the four OBJECTIONS and Spinoza's replies (will wider than
    intellect; the freedom to suspend judgment; affirmation and
    equality-of-reality; Buridan's ass) — LA ANCHOR (verbatim, the
    Buridan passage): *Quarto objici potest si homo non operatur ex
    libertate voluntatis, quid ergo fiet si in æquilibrio sit ut
    Buridani asina? Famene et siti peribit?* EN (Elwes): "Fourthly, it
    may be objected, if man does not act from free will, what will
    happen if the incentives to action are equally balanced, as in the
    case of Buridan's ass?  Will he die of hunger and thirst?" —
    Spinoza's reply concedes the death and denies the objection's
    force ("dico me omnino concedere quod homo in tali æquilibrio
    positus … fame et siti peribit"); the reply's judgment-suspension
    analysis ("Est igitur judicii suspensio revera perceptio et non
    libera voluntas") is quoted, not encoded;
  - the FOUR UTILITIES of the doctrine, which close Pars II — ANCHOR
    (verbatim, I°): LA *Nempe I° quatenus docet nos ex solo Dei nutu
    agere divinæque naturæ esse participes et eo magis quo perfectiores
    actiones agimus et quo magis magisque Deum intelligimus.* EN
    (Elwes): "First, in so far as it teaches us to act solely according
    to the will of God, and to be partakers of the divine nature, and so
    much the more, as we perform more perfect actions and more and more
    understand God." ANCHOR (verbatim, III°): LA *III° Confert hæc
    doctrina ad vitam socialem quatenus docet neminem odio habere,
    contemnere, irridere, nemini irasci, invidere.* EN (Elwes):
    "Thirdly, this doctrine contributes to social life, in so far as it
    teaches us to hate no man, neither to despise, nor to mock, nor to
    be angry with, nor to envy any one." The utilities' ethical content
    is Pars III–V territory ("præcipuæ ex iis quæ in quinta parte
    dicemus"), and "ex solo Dei nutu agere" / "cives … non ut serviant
    sed ut libere ea quæ optima sunt, agant" need the freedom-and-action
    machinery GAP-9/GAP-16 price — quoted on the record, nothing
    encoded. The scholium's closing *"eo finem huic nostræ secundæ parti
    impono"* marks the end of Pars II; the section closes it. -/

end prop_249

end Ethica.Pars2

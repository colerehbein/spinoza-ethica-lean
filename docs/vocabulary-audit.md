# Vocabulary De-duplication Audit

Scope: the 420 `kind: "vocabulary"` rows of `texts/registry.json` and the
field/definition declarations they cite, across
`Ethica/Pars1/Definitions.lean`, `Ethica/Pars1/Causation.lean`,
`Ethica/Pars1/Ontology2.lean`, `Ethica/Pars1/ModalForm.lean`,
`Ethica/Pars2/Ontology.lean`, `Ethica/Pars3/Definitions.lean`,
`Ethica/Pars4/Definitions.lean`, `Ethica/Pars5/Definitions.lean`.

## Method and scan counts

- Mechanical comment-stripped scan of the eight files above: **535
  declarations** = **452 field declarations** (class fields, including
  axiom-class fields) + **83 `def` abbreviations**. The 420 vocabulary
  rows each resolve to one declaration name (42 rows cite names at the
  lemma/helper or composite-class level rather than a single field and
  were read for this audit; no new rows were added).
- `scripts/relation_inventory.py` reports 428 names; that regex scans
  raw text (so doc-comment lines such as `Latin :` count) and covers
  five source files only (it omits `Ontology2.lean`, `Pars5/Definitions.lean`,
  `ModalForm.lean`). It is a subset-style heuristic, not the vocabulary
  count used here.
- Exact-name duplicates among the 420 vocabulary names: **none**.
- One exact-name collision in declarations: `Contingens` in
  `Ethica.Pars4` (Definition III) and `Ethica.Pars1.Modal` (modal
  predicate) — different namespaces/layers, table row 30.
- Same-stem screening: 105 substring pairs over vocabulary names
  (short name ≥ 5 chars, longer name ≤ 4 tokens / ≤ 42 chars), 7
  edit-distance ≤ 2 pairs, plus semantic-family checks (`Adequat`,
  `Ver/Fals/Confus`, `Noxi`, `Aetern/Etern`, `InDeo`, `Imagin`,
  `Contempl`, `Potent`, `Cupid/Cupit`, `Amor/Odium`). Sentence-shaped
  proposition predicates (e.g. `conatusAdPotiendum`, `rem...Imaginatur`)
  that merely contain a primitive word were screened and are not
  candidate duplicate fields.

Result: **32 candidate rows examined**, **2 flagged suspected true
duplicates**, **29 distinct pairs reconciled or verified**, **1
def-over-field pair documented**, **1 checked-no-field item**. All
reconciliation changes are docstring/registry-note lines only; **no
field, theorem statement, axiom, or row was renamed, merged, added, or
deleted**. Totals stay 1340 rows / 420 vocabulary rows.

## Candidate table

| # | Pair (A ↔ B) | Rows | Judgement | Evidence | Action taken |
|---|---|---|---|---|---|
| 1 | `confusa` ↔ `ideaConfusa` | `ont2-confusa`, `ont3-ideaConfusa` | **Suspected TRUE duplicate — owner decision** | Both `Thing → Prop`; both glossed "is a confused idea". `Pars3World` extends `Pars2World`, so both predicates are in scope together at Pars III. Only anchor/consumer differs: 2p28/2p35/2p36 (`prop_228`) vs 3d affectuum generalis definitio (`AffectusGeneralis`). No axiom/def/theorem relates them. | Flagged here and GAP-69; reconciliation/flag lines added to both field docs and both registry rows; **not merged/renamed** (theorem statements would change). Prior "no confusion predicate" sentence withdrawn. |
| 2 | `Falsa` ↔ `ideaFalsa` | `ont2-Falsa`, `ont4-ideaFalsa` | **Suspected TRUE duplicate — owner decision** | Both `Thing → Prop`; both glossed "is a false idea". `Pars4World` extends `Pars3World`/`Pars2World`, so both are in scope at Pars IV. Anchors 2p33/2p35 (`prop_235`) vs 4p1 (`prop_41`); no register statement ties them. | Flagged here and GAP-69; reconciliation/flag lines added to both field docs and both registry rows; **not merged/renamed**. |
| 3 | `ideaDeiInNobisAdequata` ↔ `cognitioEssentiaeDei` | `ont5-ideaDeiInNobisAdequata`, `ont2-cognitioEssentiaeDei` | Distinct | 5p18 cites 2p46 as ground. One is the mind-indexed adequate-idea predicate (5p18), the other 2p46's cognition-of-God's-essence term; different argument role/anchor, no register tie. | Reciprocal line added to `cognitioEssentiaeDei` doc+row (the Pars V side already had it). |
| 4 | `ideaDeiInNobisAdequata` ↔ `deiCognitio` | `ont5-ideaDeiInNobisAdequata`, `ont4-deiCognitio` | Distinct | P4p28 cognition of God vs 5p18 mind-indexed adequate idea; no register tie. | Relation/mention added to `deiCognitio` doc+row. |
| 5 | `ideaDeiInNobisAdequata` ↔ `deumCognoscit` | `ont5-ideaDeiInNobisAdequata`, `ont4-deumCognoscit` | Distinct | P4p28's mind-knows-God predicate vs 5p18 mind-indexed adequate idea; no register tie. | Relation/mention added to `deumCognoscit` doc+row. |
| 6 | `imaginatur` ↔ `simulAffectumSemel` | `ont3-imaginatur`, `ont2-simulAffectumSemel` | Distinct (checked per review hint) | Mind imagines content vs a body was once affected by two external bodies (2p18 antecedent of `prop_218`). Different arity/roles; no register tie. | Mention added to `imaginatur` doc+row (the Pars II side already named it). |
| 7 | `simulAffecta` ↔ `simulAffectumSemel` | `ont3-simulAffecta`, `ont2-simulAffectumSemel` | Distinct | Mind/affects (3p14) vs body/external bodies (2p18); `simulAffecta` is not hoisted; no register tie. | Mention added to `simulAffecta` doc+row. |
| 8 | `exprimit` ↔ `exprimitPotentiam` | `ont-exprimit`, `ont3-exprimitPotentiam` | Distinct | Binary relation vs unary shadow at y = God's power (D20); no term for divine power on the Pars III chain; 1p34 substitution priced in §5 bridge (`hpotentiaExprimit`, GAP-48). | Verified already reconciled in both field docs and both registry rows; no change needed. |
| 9 | `ponitExistentiam` ↔ `necessarioPonitExistentiam` | `ont3-ponitExistentiam`, `ont4-necessarioPonitExistentiam` | Distinct | P3p19 image-posits-existence vs P4 Definition III necessary positing; necessity carried by the name (GAP-33 family); no register tie. | Reciprocal line added to `ponitExistentiam` doc+row. |
| 10 | `secluditExistentiam` ↔ `necessarioSecluditExistentiam` | `ont3-secluditExistentiam`, `ont4-necessarioSecluditExistentiam` | Distinct | P3p10/P3p13/P2p17 excludes-existence vs P4 Definition III necessary excluding; no register tie. | Reciprocal line added to `secluditExistentiam` doc+row (including companion `ponitExistentiam`). |
| 11 | `utPraesensContemplatur` ↔ `utAbsentemContemplatur` | `ont2-utPraesensContemplatur`, `ont5-utAbsentemContemplatur` | Distinct | Present-to-self regarding (2p17/2p17c) vs absent regarding (5p7); same contemplari family, different anchors/modes; no register tie. | Reciprocal lines added to both docs and both rows. |
| 12 | `determinat` ↔ `determinaturExIdeisInadaequatis` / `determinaturExEoQuodIntelligit` | `ont3-determinat`, `ont4-...` | Distinct | P3p2 two-place bare determination vs Pars IV unary predicates whose causal clauses are carried by their names; no register tie. | Mention added to `determinat` doc+row. |
| 13 | `causaExterna` ↔ `causaExternaAffectus` / `causaInternaAffectus` | `ont3-causaExterna`, `ont3-causaExternaAffectus`, `ont3-causaInternaAffectus` | Distinct | Cause of a thing (P3p4/P3p5) vs external/internal cause of an affect (affect defs VI/VII, P3p30); no register tie. | Reciprocal lines added to `causaExterna` and `causaExternaAffectus` docs+rows. |
| 14 | `inEodemIndividuo` ↔ `inEodemSubjecto` | `ont2-inEodemIndividuo`, `ont3-inEodemSubjecto` | Distinct | A3'' same-individual locality vs P3p5 same-subject relation; *individuum* vs *subjectum*; no register tie. | Reciprocal line added to `inEodemIndividuo` doc+row (Pars III side already had it). |
| 15 | `NaturaNaturans` ↔ `NaturaNaturata` | `ont-NaturaNaturans`, `ont-NaturaNaturata` | Distinct | P29 scholium's active nature (substance/essence-expressing attribute) vs passive nature (modes in God); no register tie. | Reciprocal lines added to both docs and rows. |
| 16 | `transitioAdMajoremPerfectionem` ↔ `transitioAdMinoremPerfectionem` | `ont3-transitioAdMajoremPerfectionem`, `ont3-transitioAdMinoremPerfectionem` | Distinct | Affect defs II and III; kept separate so EXPLICATIO's contrariety is not assumed; no register tie. | Reciprocal lines added to both docs and rows. |
| 17 | `claramDistinctamIdeamFormat` ↔ `clarumDistinctumConceptumFormat` | `ont5-claramDistinctamIdeamFormat`, `ont5-clarumDistinctumConceptumFormat` | Distinct | P5p3's *ideam* vs P5p4's *conceptum*; kept apart (no register identification). | Reciprocal line added to `claramDistinctamIdeamFormat` doc+row (P5p4 side already named it). |
| 18 | `noxiumHomini` ↔ `minusNoxius` | `ont4-noxiumHomini`, `ont5-minusNoxius` | Distinct | P4p38 unary thing-harmful-to-man predicate vs P5p9 binary comparative over affects; arity and anchors differ; no register tie. | Reciprocal line added to `noxiumHomini` doc+row (Pars V side already had it). |
| 19 | `utileHomini` ↔ `noxiumHomini` | `ont4-utileHomini`, `ont4-noxiumHomini` | Distinct paired predicates | Same P4p38 sentence, opposite limbs; not each other's negation/definition; no register tie. | Reciprocal lines added to both docs and rows. |
| 20 | `Amor` ↔ `amorDeiIntellectualis` | `ont3-Amor`, `ont5-amorDeiIntellectualis` | Distinct | Generic relational love vs named intellectual love of God (5p33/5p36/5p37); not identified with `Amor m g` (L8); no register tie. | Reciprocal line added to `Amor` doc+row (Pars V side already had it). |
| 21 | `Affectus` ↔ `effectus` | `ont2-Affectus`, `ont5-effectus` | Distinct | Latin *affectus* (affect, unary predicate) vs *effectus* (effect, binary relation in Axioma II); different words/arity/anchor; no register tie. | Reciprocal lines added to both docs and rows. |
| 22 | `subSpecieAeternitatis` ↔ `intelligitSubSpecieAeternitatis` | `ont2-subSpecieAeternitatis`, `ont5-intelligitSubSpecieAeternitatis` | Distinct | Idea-subject (2p44c2, `cognitioSecundiGeneris`) vs mind-subject (5p29); not identified (L8); no register tie. | Reciprocal line added to `subSpecieAeternitatis` doc+row (Pars V side already had it). |
| 23 | `Vera` ↔ `intrinsecasVeraeIdeae` | `ont2-Vera`, `ont2-intrinsecasVeraeIdeae` | Distinct | Truth predicate (2p32) vs D4's intrinsic denominations of a true idea (agreement clause excluded by D4 EXPLICATIO); no register tie. | Verified already reconciled both sides; no change needed. |
| 24 | `Vera` ↔ `formaFalsitatis` / `distinguitVerumAFalso` | `ont2-Vera`, `ont2-formaFalsitatis`, `ont2-distinguitVerumAFalso` | Distinct | Truth predicate (2p32) vs constituting form of falsity (2p33) vs act of distinguishing true from false (2p42); no register tie. | Reciprocal lines added to `Vera` and `formaFalsitatis` docs+rows; `distinguitVerumAFalso` already named them. |
| 25 | `Falsa` ↔ `formaFalsitatis` | `ont2-Falsa`, `ont2-formaFalsitatis` | Distinct | Predicate of false ideas (2p35) vs constituting predicate of a mode of thinking (2p33); no register tie. | Verified already reconciled in `Falsa`/`formaFalsitatis` docs+rows; no change needed. |
| 26 | `imagoRei` ↔ `imagoReiPraeteritae` | `ont3-imagoRei`, `ont3-imagoReiPraeteritae` | Distinct | Generic image-to-thing arrow (P3p18) vs past-specific image predicate (affect defs XVI/XVII); no register tie. | Reciprocal line added to `imagoRei` doc+row (past-specific side already had it). |
| 27 | `afficitur` ↔ `afficiturExterno` / `afficiturMente` | `ont2-afficitur`, `ont2-afficiturExterno`, `ont3-afficiturMente` | Distinct | General A4'' body-modification relation vs body-by-external-body (post. 3) and mind-by-affect (P3p14) specialisations; no register tie. | Reciprocal line added to `afficitur` doc+row. |
| 28 | `potitur` ↔ `cupitPotiri` / `conatusAdPotiendum` | `ont3-potitur`, `ont3-cupitPotiri`, `ont3-conatusAdPotiendum` | Distinct; stale wording corrected | Possession state vs desire-to-possess (affect def XXXII) vs P3p36 endeavour-target; same *potiri* stem, no register tie. `potitur` previously said "No same-stem field exists" — false now that `cupitPotiri` is declared. | Corrected `potitur` doc+row to name both same-stem fields as distinct; no merge. |
| 29 | `eternal` ↔ `Eternal` | field `Ethica.Pars1.eternal` (no vocabulary row), row `1d8` (`Ethica.Pars1.Eternal`) | Def-over-field (category iii) | `def Eternal (x : Thing) : Prop := eternal x` is a pure abbreviation over the `EthicaWorld` field `eternal` (Def. VIII); the field is the primitive. Row `1d8` wrongly called `Eternal` a primitive at this layer. | Corrected `Eternal` doc and row `1d8` note to record def-over-field; added note to `eternal` field doc; did **not** add a vocabulary row for `eternal` (would change totals). |
| 30 | `Contingens` (Pars IV) ↔ `Contingens` (Modal) | row `4d3` (`Ethica.Pars4.Contingens`), `ont-Contingens` (`Ethica.Pars1.Modal.Contingens`) | Distinct — exact-name collision across namespaces/layers | P4 Definition III: essential non-necessity over `ResSingularis`; Modal: world-quantifying predicate (exists at some world, fails at another), `Modal.prop_29_noContingent`. Different types (`Thing → Prop` vs world-indexed), no register tie. | Reciprocal lines added to both def docs and both rows; no rename/merge. |
| 31 | `ideaInDeo` (check) | no vocabulary field | Not a field — no duplicate | No declaration/row named `ideaInDeo`; the only occurrence is the proposition name `prop_522_ideaInDeo...`, whose conclusion uses existing `Idea`, `ideaOf`, `subSpecieAeternitatis`, `InGod` (row 5p22, disclosed as reused fields, no new field). | Checked and recorded here; no edit. |
| 32 | `Vera` ↔ `Falsa` | `ont2-Vera`, `ont2-Falsa` | Distinct | Truth-side vs falsity-side predicate, kept apart (no complementarity axiom; 2p35 priced at `hprivatio`); existing rows already reconcile. | Verified in both docs/rows; no change needed. |

## Notes and disclosures

- **No merge, rename, or new field/row** was done. The two suspected
  true duplicates (#1, #2) are flagged for the owner in GAP-69; changing
  them would alter theorem statements (`prop_228_ideaeConfusae` vs
  `AffectusGeneralis`; `prop_235_falsitasInPrivatione` vs
  `prop_41_falsaeIdeaePositivum`).
- Every added line is a **Reconciliation (L4)** note in the field
  docstring and/or registry row note. Anchors cited are the anchors
  already recorded on the touched rows/documents; no new Latin/Elwes
  anchor was independently re-transcribed for this audit.
- No `CONSUMED` claim was added; no type/statement shift (L8); no row
  count change (1340 rows / 420 vocabulary rows; 622 theorems).
- The `Eternal`/`eternal` finding is a wording correction
  (def-over-field), not a new row; `eternal` remains without a
  vocabulary row and `Eternal` row `1d8` was already the registry's
  Def. VIII anchor.
- `docs/gaps.md` GAP-69 records the flagged duplicate pair for an owner
  ruling; it is a NOTE entry (not a new open proof gap).

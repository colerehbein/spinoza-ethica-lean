# Pars III opening — the affect-vocabulary pattern (design note)

**Status**: executed (M3 Task 2, 2026-12-12). Decision recorded as
**D18** (`docs/DECISIONS.md`); the §5 pricings it makes are registered
as **GAP-45** (`docs/gaps.md`); registry rows `3d1`–`3d3`, `3ad1`–`3ad4`,
`ont3-*`, `3p1`–`3p3`.

**The question it answers** — `docs/m2-gap-ledger.md` §4, readiness
item 2: *"Affirmation pattern confirmation (cluster e) — Pars III D1–3
(affect as confused idea) will stress `pertinetEssentiae` + involvement
pricing; one design note on whether affect vocabulary follows the 2p49
pattern before P3p1."* The sibling price list is GAP-44's item (e)
(the 2p49 affirmation pricing) and item (d) (2p44's contemplation
vocabulary): those two are the precedents this note is measured
against.

---

## 1. The 2p49 pattern, stated as a rule

The 2p49 build (`Ethica/Pars2/Ontology.lean` — `Affirmatio`,
`Negatio`, `involvitAffirmationem`, plus the def `Volitio`) settled
four properties, and GAP-44 recorded them:

1. **The primitive is vocabulary, not an axiom.** The act of affirming
   is a `Pars2World` field carrying no constraint; a world may make it
   empty or total.
2. **The primitive is not the proposition in disguise.** Whatever 2p49
   *asserts* about the affirmation (that an idea involves it) is
   deliberately **not** definable from the primitive — otherwise the
   theorem would be true by abbreviation. GAP-44 records this as the
   rejected option (a): *define "volition" as "the affirmation an idea
   involves"*.
3. **The textual tie travels as a named §5 hypothesis on the
   consumer** — `haffirmatioInIdea`, with a GAP id, repeated at the
   registry row.
4. **The "sive" is a definition; the substance is the bridge.** `Volitio
   x := Affirmatio x ∨ Negatio x` is free (the statement's own "sive",
   the Pars I Def. I `causa-Sui`/`Realitas` precedent); the priced half
   is the bridge.

## 2. The decision: yes, field-for-field

The affect vocabulary of Part III's opening follows all four. The
alternative was priced and refused:

| option | verdict |
|---|---|
| (a) Define `Actio` as "what arises from an adequate idea", `Passio` as "what arises from an inadequate idea" | **refused** — P3p3 would be true by abbreviation, and P3p1's *eatenus … eatenus* would be erased. This is exactly GAP-44's rejected option (a), one proposition later. |
| (b) Make adequacy→action a `Pars3World` **field constraint** (`Agit x ↔ ∃ i …IdeaAdequata i`) | **refused** — a constraint on vocabulary is an axiom in disguise; it would have to be priced in Section III and would be *stronger* than the text (it would make the bridge a definitional biconditional in both directions, fusing 3p1's two *eatenus* clauses). |
| (c) Section III axiom for the action/adequacy tie | **refused** on the A27-precedent test (a stated definition plus a priced tie is weaker than an axiom and discloses more). |
| (d) Vocabulary + §5 bridges on the consumers (the 2p49 pattern) | **CHOSEN** (D18). |

Three further reasons the pattern is the right one *here* specifically:

- D3's own text splits the affect into a *body* side (affections, power
  change) and an *idea* side (*et simul harum affectionum ideas*). The
  idea side is GAP-34's involvement family; encoding it would import
  the comprehension machinery into a definition. The vocabulary keeps
  the split visible: `AffectusCorporis` carries the body side, and the
  idea side is named as unencoded (rows `3d3`, `3ad4` notes).
- P3p1–P3p3 each make a claim the definitions must *not* contain
  (act ↔ adequate idea; nothing determines across attributes; action
  arises from adequate ideas only). Under option (a) or (b) all three
  become abbreviations of their own definitions.
- `pertinetEssentiae` (Pars II D2) is reused unchanged: the
  involvement-pricing stress the ledger predicted did not force a new
  relation — the affect definitions are one-place (or subject-relative
  for `Actio`/`Passio`), and essence-belonging stays Pars II's.

## 3. What was built

`Ethica/Pars3/Definitions.lean` — `Pars3World (Thing) extends
Pars2World Thing`, **eleven vocabulary fields** (rows `ont3-*`);
`Ethica/Pars3/Propositions.lean` — P3p1–P3p3.

| text | encoding | row |
|---|---|---|
| D1 *causa adæquata* / *inadæquata* | fields `CausaAdequata`, `CausaInadaequata` | `3d1` |
| D2 *agere* / *pati* | defs `Agit x := ∃ e, CausaAdequata x e`, `Patitur x := ∃ e, CausaInadaequata x e` | `3d2` |
| D3 *affectus* | def `AffectusCorporis x c := Affectus x ∧ affectioCorporis x c ∧ (augetPotentiam x c ∨ minuitPotentiam x c)` | `3d3` |
| D3 EXPLICATIO *actio* / *passio* | defs `Actio m x := Affectus x ∧ CausaAdequata m x`, `Passio m x := Affectus x ∧ CausaInadaequata m x` (subject-relative: *poss**imus** esse causa*) | `3d3` |
| affect def. I *Cupiditas* | def `Cupiditas x := ∃ h, Homo h ∧ essentiaDeterminataAdAgendum x h` | `3ad1` |
| affect def. II *Lætitia* | def `Laetitia x := transitioAdMajoremPerfectionem x` (thin alias, GAP-9 precedent) | `3ad2` |
| affect def. III *Tristitia* | def `Tristitia x := transitioAdMinoremPerfectionem x`; separate primitive so the EXPLICATIO's contrariety is argued, not assumed | `3ad3` |
| affect def. IV *Admiratio* | def `Admiratio x := imaginatioDefixa x`; no `Affectus` conjunct — Spinoza's own demotion (*"ego admirationem inter affectus non numero"*) | `3ad4` |
| P3p2's *determinare* | field `determinat` (two-place; the *ad motum neque ad quietem* slot folded, no motion/rest vocabulary — GAP-41) | `ont3-determinat` |
| P3p3's *oriri ex* / *pendere ab* | field `oriturEx` — one dependence relation for both verbs (disclosed: two relations with no encoded difference would be a fake distinction) | `ont3-oriturEx` |

No Section III entry is added by this file: `docs/auxiliary_axioms.md`
is unchanged. No new axiom-class field exists anywhere in
`Ethica/Pars3/`, so the coverage script's axiom-field scan has nothing
new to cover.

## 4. What the three propositions cost

| theorem | derived | §5 bridges (all GAP-45 unless noted) |
|---|---|---|
| `prop_31_mensAgitEtPatitur` | `Agit m ∧ Patitur m` | `hadeq`/`hinadeq` — the 2p40s adequate/inadequate partition (row 2p40 with its scholia 2p40n1–2p40n2; GAP-43's family); `hagit` — adequate idea of the mind → the mind acts (the 2p11c route, GAP-40); `hpatitur` — inadequate idea → passion. The two directions are kept **separate** (the `hpersist`/`hpersistMed` precedent: the text states two *eatenus* clauses). |
| `prop_32_necCorpusNecMens` | `¬ determinat c m ∧ ¬ determinat m c` | `hmentisDeterminans` (2p6: determinants of the mind are modes of thinking); `hcorpusNonCogitatio` (a body is not a mode of thinking — named premise, `Corpus` is not typed as extension-mode, GAP-41); `hcorporisDeterminans` (determinants of body states are not modes of thinking); `hmensCogitatio` (the mind is a mode of thinking — 2p11, GAP-40's named reading). |
| `prop_33_actionesExIdeisAdequatis` | the statement's two quantified halves, each with the adequacy conjunct | per direction an existence bridge (`horigo`/`hpendet`: an action/passion arises from some idea of the mind) and a *solis* exclusivity bridge (`hsolaAdequata`/`hsolaInadaequata`). The conclusion composes the two, so it is not a restatement of either. |

All three are **axiom-free** (`docs/axiom-audit.md`: "(none)") — the
strongest audit result available; the §5 discipline costs theorems
their *unconditional* status, not their purity.

## 5. Disclosed, not encoded

- *quatenus … eatenus* scope restriction (P3p1) — `Agit`/`Patitur` are
  unary; the scope is the bridges' shape. A scope-restricted encoding
  needs the ideas-as-parts machinery of GAP-40's family.
- *ad motum neque ad quietem* target-slot (P3p2) — folded into
  `determinat`; no motion/rest vocabulary (GAP-41).
- *cujus mens causa est proxima* (P3p3) — no proximate/distant
  distinction in the register.
- the affect's *et simul harum affectionum ideas* clause (D3) and the
  *quia*-clause of wonder (affect def. IV) — both need the
  involvement/imagination-connexion machinery (GAP-34, GAP-40).
- *transitio*'s endpoints (affect defs II–III) — carried by the
  primitives' names; no comparison-of-perfections operator.

## 6. Satisfiability

Every `Pars3World` field is an unconstrained `→ Prop`, so any
`Pars2World` instance extends to a `Pars3World` by setting all eleven
fields to `False`. Nothing here can make the register inconsistent, and
**no model migration is needed**: the three Pars II worlds
(`HubUnit`, `ParallelismBench`, `PostulateWitness`) instantiate
`Pars2World`, whose field set is unchanged (a `Pars3World` instance is
created in `Ethica/Pars3/Models/Witness.lean`, kernel-checked).

## 7. What comes next (not done here)

- the affect-as-confused-idea general definition (*affectuum generalis
  definitio*) — the *idea* side of D3, blocked on GAP-34/40's
  involvement machinery;
- the POSTULATA of Part III (the body's power-change postulates) —
  GAP-41's physical machinery;
- P3p4 onward, which starts citing P3p1–P3p3; each will re-use the
  bridges in §4 rather than re-price them (the `prop_249`-consumes-2p48
  pattern).

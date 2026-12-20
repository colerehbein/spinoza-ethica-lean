# Decision brief — five candidate §5 ties blocking the P2p33–P2p36 falsity cluster

**For the project owner (Cole). Prepared 2026-12-16.**
Source material: `docs/gaps.md` GAP-67 §5-discharge experiment (the bridge inventory and
obstructions) and GAP-21 (the shared `hbridge`); `docs/DECISIONS.md` D48; the field docs in
`Ethica/Pars2/Ontology.lean` and the Pars I axiom classes.

## The question

The four *partial* propositions 2p33, 2p34, 2p35, 2p36 carry eight §5 bridge occurrences.
One (`hrefertur`, on 2p34) was **discharged** — proved from `prop_15_omneInDeo`. The other
seven occurrences come down to **five distinct candidate ties** over primitives the register
declares unconstrained (`Vera`, `formaFalsitatis`, `refertur`, `Falsa`,
`sequiturAbsolutaNatura`). No lemma can discharge them: each needs a ruling — adopt the tie
(add a register axiom / definition) or leave it.

An **adopted tie** would be recorded as a new Section III axiom field (`ax…`, priced in the
§6 register, `docs/auxiliary_axioms.md`), with the bridge then discharged in the theorems
that used it. A **declined tie** leaves the bridge in place as a named §5 hypothesis; the
propositions stay `partial` and the ledger keeps pricing them.

## The five ties

| # | Tie (as it would be adopted) | Bridge shape (as currently assumed) | Used by | What it would do | Cost / risk |
|---|---|---|---|---|---|
| T1 | `InGod + agreement → Vera` (axiom `ax_veritas_of_inGod_agreement`) | `hveritas : Idea i → InGod hexists i → agreement → Vera i` | 2p33, 2p34, 2p36 (3 of 8 occurrences) | The only route to constraining the truth predicate `Vera`; discharges the most occurrences | Adds an axiom. `InGod` in the premise is what stops A45's universal agreement from making every idea true — keep that scope. `Vera` becomes partially constrained from this point on |
| T2 | `formaFalsitatis → ¬ Vera` | `hcontra : Idea e → formaFalsitatis e → ¬ Vera e` | 2p33 (1) | Ties the positivity predicate to the truth predicate | Depends on T1 to do much; without T1 `Vera` stays unconstrained |
| T3 | `IdeaAdequata → refertur (god)` | `hadeqRefertur : Idea i → IdeaAdequata i → refertur i (god hexists)` | 2p34 (1) | Gives `refertur` its first positive conclusion (D24 left it deliberately a primitive) | Partly overlaps GAP-18(b) (the *quatenus* respect a binary relation cannot carry) |
| T4 | `Falsa ↔ ¬ IdeaAdequata` | `hprivatio : Idea i → (Falsa i ↔ ¬ IdeaAdequata i)` | 2p35 (1) | Makes 2p35 immediate | **This is 2p35's own conclusion.** The Ontology doc already refused the abbreviation: "would assert 2p35 by abbreviation". Adopting it as a definition makes the proposition true by fiat rather than proved |
| T5 | `sequiturAbsolutaNatura → Cause (god)` (GAP-21 identification) | `hbridge : sequiturAbsolutaNatura x → Cause (god hexists) x` | 2p36 — but it is `prop_29_allDeterminedByDivineNature`'s own bridge; shared with `prop_25` | A GAP-21 candidate already tracked in the auxiliary-axiom register | Wider than this cluster: it would change prop_25/prop_29's accounting too; a separate ruling in GAP-21 |

## What each choice buys (bookkeeping)

- Discharging **all five** would empty the falsity cluster's remaining bridges: 2p33 (2
  bridges lost), 2p34 (`hveritas`, `hadeqRefertur` lost — `hrefertur` already gone), 2p35
  (1), 2p36 (`hveritas`, `hbridge` lost). All four could then move toward `proved` — with
  the caveat that a `proved` status also requires no other §5 hypotheses on the row.
- Declining all five leaves the cluster exactly as it is: `partial`, priced, honest.
- T1 is the load-bearing one; T2–T3 are small; T4 is a content-level objection; T5 is not
  this cluster's decision at all (it belongs to GAP-21).

## The recommended reading (for discussion — not a ruling)

- **Decline T4.** It would convert the proposition at issue into a definition.
- **T5** belongs with GAP-21's wider costing, not here. Decide it there when it matters.
- **T1, T2, T3** are the genuine candidates: each is a candidate Section III axiom over an
  unconstrained predicate, to be adopted only if the owner judges that Spinoza is using that
  tie implicitly. If adopted, they go into the §6 register with the §5-pricing convention and
  `docs/auxiliary_axioms.md` updated; the four cluster rows and the GAP-67 ledger get the
  follow-up row.
- If the stance is "the register stays primitive-agnostic; ties are never axioms", that is
  also a coherent ruling — say so and the cluster stays `partial` with the obstructions as
  recorded.

## What a ruling would look like

For each of T1–T5: **adopt** (with the axiom text) or **decline**. On receipt, the work is a
small batch: add the `ax…` field to the Pars II axioms class (or the appropriate class for
T5), discharge the bridges in the named theorems, relabel, update the ledger — all under the
usual review.

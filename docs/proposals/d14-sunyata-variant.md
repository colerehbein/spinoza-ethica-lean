# D14 (PROPOSED) — The Śūnyavāda Variant: a Madhyamaka–Spinoza comparative program

> **Status: PROPOSED, pending owner ruling.** Nothing here is committed in
> Lean. Per docs/TRANSPARENCY.md, an interpretive addition is a priced
> model, never a silent blend. This document is the decision entry the
> owner rules on; implementation is its own task wave after the ruling.
> Proposed 2026-12-11 in conversation; drafted 2026-12-11.

---

## 1. The one-sentence idea

Build a second, machine-checked *variant* of the system — call it
**Variant S** — in which nothing has self-nature (svabhāva): no
self-grounded substance, no God-witness, everything dependent
(pratītyasamutpāda) — and run the same coverage audit on it, so that
for every proposition the machine can answer: *which worlds prove
this, and which refuse?* The output is comparative metaphysics with
receipts: Spinoza, Spinoza-minus-ground, side by side, kernel-checked.

## 2. Why this is not a stunt

The machine has already built half of Madhyamaka without knowing it:

- **P28's regress is dependent origination.** Every finite thing is
  caused by another finite thing, *in infinitum* — kernel-checked,
  including `¬ WellFounded` of the finite-mode cause relation. The
  chain of dependent arising has no first link. This is a structural
  claim Nāgārjuna makes (MMK 24.18: "whatever is dependently arisen,
  that is explained to be emptiness") and we can now point at a proof.
- **The empty-shelf fact.** Every rule in the committed register is a
  rule about what things are like *if* they exist; the register does
  not force existence (paper claim in the M1 decision file, kernel
  check scheduled). "Groundlessness" is already consistent with the
  system.
- **The one difference is a single floor tile.** Spinoza terminates
  the dependency chain in a self-grounded substance (God = in se, per
  se, causa sui). Madhyamaka denies that anything is *in se* at all.
  Variant S is literally: take our system and remove the floor.

## 3. The axiom set (proposed form)

Start from the committed register; apply:

- **S1 (anti-svabhāva):** `∀ x, ¬ inItself x` — nothing is in itself.
  Equivalently: everything is `inAnother` (dependently arisen).
  Consequence: the Substance predicate (D3: in-se ∧ per-se-conceived)
  is unsatisfiable — *substance is empty*. There is no God-witness to
  construct; the `hexists : ∃ g, IsGod g` hypothesis is refutable-in-
  principle, not merely unproven.
- **Keep intact:** the causal vocabulary (`Cause`, `sequiturAbsolutaNatura`,
  `sequiturModificato`, `finitaDeterminateExistens`), the containment
  web (`InGod` re-read as *in-the-web*: relational containment without
  a ground), A4ₛ/A5ₛ, the determinism machinery (A27/A31 analogues),
  and the P2p7 order-bridges (GAP-39's two bridges carry over — they
  are order claims, not ground claims).
- **Drop/refuse:** A12–A15 (substance identity, substance-existence,
  substance-attribute, God-universality), A32's God-facing uses, the
  free-cause vocabulary (GAP-23 family), P11–P20 insofar as they
  require a substance witness.

Note on S1's own status: per MMK 13.8 ("emptiness is the relinquishing
of all views; for whomever emptiness is a view, that one has
accomplished nothing"), **S1 gets no privilege.** It is one more
priced axiom set in the ledger, not The Truth. The decision log entry
must carry this meta-note; the repo's discipline — every view is a
model, priced and removable — *is* the emptiness-of-emptiness
discipline, and this proposal is the place where that is said out loud.

## 4. Predictions to test (labeled predictions, NOT results)

| Proposition / family | Prediction in Variant S | Why |
|---|---|---|
| P28 regress | **Survives, strengthened** — becomes universal | Every thing is a finite dependent link; the regress *is* the ontology |
| P29 determinism | Survives (chained necessity) | Determinism needs causal chains, not a ground |
| P2p7 parallelism (order form) | Likely survives | Order-of-causation claim; the GAP-39 bridges carry over |
| P2p7 identity form | Fails (already witnessed) | pointwiseIdentityFails already separates it |
| P15 containment ("all is in God") | Re-read as "all is in the web" — survives as a relational claim | InGod's identity disjunct becomes vacuous; inAnother-dominance becomes S1 |
| P11, P14 (God, monism) | **Fail — and the failure is the point** | No substance witness constructible under S1 |
| P20 (existence = essence of God) | Fails | No God |
| P17 free cause | Fails | No free cause without a self-grounded substance |
| Two-truths structure | **Emergent hypothesis:** conventional truth = the surviving mode-level theorems; ultimate truth = the bench facts (no ground, S1 itself a view) | Worth encoding as a doc-level interpretive map first; formalization optional |

**What is genuinely new if the predictions hold:** a machine-checked
map of exactly which parts of Spinoza's system are *ground-dependent*
and which are *pure relational structure* — i.e., which theses of the
Ethics survive the removal of God and which don't. No one in the
Spinoza–Buddhism comparison literature has that map; the literature is
prose comparison (e.g. discussions of Spinoza's "God or Nature" next
to the saṃsāra/nirvāṇa non-difference of MMK 25.19–20). **No specific
scholarly attributions may be added to this document without verified
citations** — the genre claim stands without names.

## 5. Bench plan (implementation sketch, post-ruling)

1. `Ethica/VariantS/Ontology.lean` — S1 + the kept vocabulary,
   re-read InGod as relational containment.
2. `Ethica/VariantS/Models/DependentArisingBench.lean` — witness
   world: `Thing := Nat`, `Cause := (m = n + 1)` (or an N-cycle),
   everything `inAnother`, nothing `inItself`. Prove all Variant S
   axioms hold. This also *kernel-checks the empty-shelf paper claim's
   stronger cousin*: a world with no ground and no substance, fully
   consistent.
3. Re-derive the predicted survivors (regress, determinism, order-
   parallelism) as Variant S theorems; refute the predicted failures
   inside the bench (P11, P14, P20 statements fail there).
4. Coverage generator gets a `variant: s` dimension; the audit runs
   per-variant. Same four CI gates.
5. Deliverable at the end: a side-by-side survivorship table —
   proposition × {Spinoza, Variant S} × {proved, failed (with counter-
   world), priced-gap}.

**Effort estimate:** one task wave (~2–3 subagent tasks) after ruling.
No changes to the main register; Variant S is a parallel tree, not a
fork of the axiom set.

## 6. Costs, risks, honest limits

- **Catuṣkoṭi limit:** the full tetralemma ("neither exists, nor not,
  nor both, nor neither") is not expressible in Lean core's classical
  logic. The relational/dependent claims encode cleanly; the
  dialetheic edge is a documented boundary, not a bug. Do not fake it.
- **Interpretive risk:** Variant S is *a* reading of Nāgārjuna grafted
  onto Spinoza's notation, not "what Buddhism really says." The
  document must say this; the survivorship table is about *this axiom
  set*, not about Buddhism.
- **The privilege problem:** the moment Variant S is presented as more
  correct than the God-bearing system, MMK 13.8 is violated by its own
  advocates. Keep it as a priced model in the ledger.
- **D2 interaction:** Variant S is the *refusal* of D2's bet. Ruling
  D14 does not decide D2; running both makes the contrast machine-
  checked instead of rhetorical.

## 7. The ruling asked of the owner

One question: **do we build the comparative variant?** Options:

- **(a) Build it** (recommended): one task wave after M2's core arc;
  output is the survivorship table + the DependentArising bench. New
  contribution at the Spinoza–Buddhism intersection, on the record as
  a priced model.
- **(b) Defer** to after M2 gate: keep this document as a proposal.
- **(c) Reject**: archive the document; the P28/regress observations
  stay in the ledger regardless.

---

*Sources anchoring the Buddhist side (verse positions, standard
numbering; translations NOT quoted — add verified translations only
with citations): Mūlamadhyamakakārikā 24.18 (dependent arising =
emptiness), 13.8 (emptiness relinquishes all views), 25.19–20
(saṃsāra/nirvāṇa non-difference). Spinoza side: the committed register
and gap ledger of this repository, esp. P28's regress theorems and the
empty-shelf observation in the M1 decision file.*

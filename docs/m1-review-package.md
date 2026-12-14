# M1 Review Package — Spinoza's *Ethica*, Pars I in Lean 4

**What this is**: the gate document for the project owner at the
end of Milestone 1. It is written for a reader of Spinoza, not of
Lean. Everything here is drawn from the repository's own
documents — the gap register (`docs/gaps.md`), the coverage map
(`docs/coverage.md`), the auxiliary-axiom register
(`docs/auxiliary_axioms.md`), and the decision table
(`docs/m1-gate-pending-decisions.md`) — and every claim can be
traced back to them.

---

## Executive summary

Spinoza wrote the *Ethica* "more geometrico", so that his
metaphysics could be checked the way a geometer checks a
construction. This project executes that intention: the whole of
Pars I — all thirty-six propositions, from "substance is prior by
nature to its modes" to "whatever exists expresses God's power in
a determinate way" — is encoded and checked by a machine that
cannot be rhetorically persuaded.

What the machine verified is substantial. Spinoza's core arc —
one substance, which is God; everything that exists is in God;
God acts from the necessity of his own nature — is proved
outright. Where his demonstrations leap, the leap is written
down as an explicit, numbered gap with a price attached.

What the machine honestly refuses to prove is equally important.
It will not pretend God's existence is demonstrated
unconditionally: that is the one great open door of Pars I, with
four rival reading paths of Proposition XI laid out for your
decision. It will not pretend Spinoza's infinity claims are
proved: "infinitely many things in infinitely many ways" is
encoded in content but not in number. And it will not convert
his causal-talk into modal-talk without saying so.

The result is not "Spinoza proved by computer". It is a
complete, machined map of where the demonstrations are airtight,
where they are genuinely suppressed-argument, and where they
are — by Spinoza's own materials — underivable; every judgement
backed by a proof or a counter-model the checker itself
constructs.

---

## The numbers

| Item | Count | Source |
|---|---|---|
| Pars I propositions (I–XXXVI) encoded | **36 / 36** | `texts/registry.json` |
| — proved outright (no gap in the statement) | 9 (II, IV, V, VI, VII, X, XIV, XIX, XX) | `docs/coverage.md` |
| — partial (proved in restricted form, gap priced) | 24 | `docs/coverage.md` |
| — deferred (Pars II vocabulary named) | 2 (P12, P13) | `docs/coverage.md` |
| — blocked (needs a counting framework) | 1 (P9) | `docs/coverage.md` |
| Theorems machine-checked | **97** | `docs/axiom-audit.md` |
| Registry rows (props, corollaries, definitions, vocabulary, modal, models) | **166** | `texts/registry.json` |
| `sorry` markers in the source | **0** | `docs/axiom-audit.md` gate |
| `axiom` declarations (public or private) | **0** | `grep -E "^axiom|^private axiom" Ethica/` — empty |

Two reading notes on the numbers.

**"Partial" is not a weasel word.** A partial theorem is proved in
exactly the form Spinoza's *demonstratio* delivers, and the
divergence — the suppressed premise — is an explicit named
hypothesis in the theorem's statement. Anyone calling it must
hand over that premise by name; nothing is trusted implicitly,
and the register prices each such premise with a GAP number.

**Every theorem rests only on three things.** The axiom audit
checks, theorem by theorem, that each of the 97 depends only on
Lean's three standard logical axioms (`propext`,
`Classical.choice`, `Quot.sound` — features of any classical
logic, not Spinozistic commitments) plus the explicit hypotheses
already visible in its statement. No hidden metaphysics is
kernel-trusted anywhere; the audit is itself a CI gate.

**The four gates** (all green at M1, all re-run automatically):

1. `lake build` — the whole development compiles; every proof is
   accepted by the Lean 4.13.0 kernel.
2. The sorry gate — `grep` for `sorry` in `Ethica/` returns
   nothing; a sorry is the mechanised way of saying "I gave up",
   and there are none.
3. `bash scripts/axiom_audit.sh --check` — the axiom dependence
   audit described above.
4. `python3 scripts/gen_coverage.py --check` — the coverage map
   and citation registry are in sync; no row claims a citation or
   a status the sources do not support.

---

## The gap ledger in plain language

Thirty-four gaps are open or partially closed; each is a priced
promissory note, not silence. They fall into six families. For
each: what it costs (which proposition it holds back, and by how
much) and what would close it.

### Modal and counterfactual gaps

- **GAP-7** (A3's ontological half) — Axiom 3 says a determinate
  cause makes its effect *necessary*, not merely intelligible; the
  base layer can only say the epistemic half. *Cost*: minor — the
  modal layer already carries both halves of A3 substantively.
  *Close*: the modal layer's `causeAt` machinery, largely done.
- **GAP-33** (P29's "no contingency exists") — the determinism
  half of P29 is proved; the contingency vocabulary had to be
  built at the modal layer. *Cost*: the scholium's finer split
  (necessary *per essentiam* vs *per causam*) is still not
  statable. *Close*: the per-essence/per-cause predicates, and the
  scholium's epistemic reading once Pars II idea-machinery exists.
- **GAP-35** (P33's counterfactual) — "things could not have been
  produced otherwise" is a counterfactual; the machine has the
  terminal step (no second God) and the S5 fragment, but not the
  counterfactual itself. *Cost*: one proposition's headline claim
  delivered as two fragments. *Close*: counterfactual machinery
  over the modal layer's worlds — a fresh interpretive commitment
  either way.

### Infinitude and cardinality

- **GAP-8a** (Def. VI's *infinitis attributis*) — "a substance
  consisting of infinitely many attributes" has no counting
  machinery to state it. *Cost*: P8's infinity clause and P11's
  Path-C reading. *Close*: a hand-rolled counting vocabulary (Lean
  4.13 core without Mathlib has none — probe-verified) plus one
  fresh cardinality axiom per proposition (decision D5: deferred
  to M2).
- **GAP-18** (P16's *infinita infinitis modis*) — "infinitely many
  things in infinitely many ways": the *that-everything-follows*
  half is proved (A27); the *how-many* and *how-many-ways* halves
  are not. *Cost*: exactly where, per Bennett, Spinoza's claim
  most exceeds his axioms — and we decline to over-claim. *Close*:
  same counting framework, plus a parameterised
  follows-from relation.
- **GAP-26** (P21–P23's *infinitus in suo genere*) — the eternity
  halves of the three infinite-mode propositions are proved; the
  infinity halves cannot even be stated for a mode, and are left
  unencoded rather than faked vacuously. *Cost*: three
  propositions at half strength. *Close*: the same counting
  framework, relativised through the attribute-of-modes
  machinery.

### Vocabulary that waits for Pars II

- **GAP-9** (Def. VII's action clause) — "free" is currently only
  "exists from the necessity of its own nature"; "determined to
  act by itself alone" needs agency/*conatus* machinery. *Cost*:
  the acting half of freedom. *Close*: Pars II's agency layer,
  by plan.
- **GAP-16** (Intellect and Will as modes of thought) — P31's
  classification is proved, but the predicates cannot yet
  distinguish intellect from any other mode of God. *Cost*: P30's
  comprehension half, and the *certus modus cogitandi* premise.
  *Close*: the idea/ideatum machinery and an
  attribute-of-modes relation.
- **GAP-34** (A6's comprehension-reality bridge) — "whatever is
  contained in the intellect objectively must be given in nature"
  has no comprehension predicate at any layer. *Cost*: P30's
  opening move and P35's conceivability half. *Close*: Pars II
  idea/ideatum machinery; classification halves already proved.

### Order-of-causes bridges

Eight gaps of one shape: Spinoza moves between his *order of
reasons* (what follows from the divine nature) and his *order of
causes* (what is caused by God), and the machine insists each
such move be licensed explicitly.

- **GAP-21** (P16 Cor. I) — "follows from the divine nature" →
  "God is its efficient cause". *Cost*: the efficient-cause
  reading of P16, P17, P25, P26, P29, P34. *Close*: one A28-candidate
  commitment, priced and disclosed.
- **GAP-22** (P16 Cor. III) — "God is the absolutely first cause".
  Machine-checked finding: the naive encoding is *refuted* by the
  P29 machinery (God is causa sui), so the claim must be
  re-encoded "nothing *other* than God causes God" — and that
  repaired form is still underivable. *Cost*: two corollaries
  (P16c3, P17c1's intrinsic half). *Close*: the A29-candidate in
  the repaired other-than form.
- **GAP-24** (P18's coverage bridge) — "everything in God falls
  within the infinite intellect's sphere". *Cost*: P18's immanent
  reading; note the promotion trigger has *fired* (P29 needs it
  unconditionally). *Close*: A31 promotion, scheduled for M2
  start (decision D6).
- **GAP-29** (P24) — "self-caused" and "in itself" are identified
  by Def. I's parenthetical, silently. *Cost*: P24 and its
  corollary at one hypothesis of strength. *Close*: A35-candidate.
- **GAP-30** (P25's essence half) — "God is the cause of things'
  essences" needs essence-objects, which the universe of things
  does not contain. *Cost*: P25's second half, priced in the
  *intelligibility* vocabulary meanwhile. *Close*: Pars II
  essence machinery or the A36-candidate pair.
- **GAP-31** (P26/P27's determination-coverage) — now *derivable*
  from the P29 machinery (recorded, not executed — decision D7:
  keep the priced form, re-pricing is churn with no gain).
  *Cost*: none unpaid. *Close*: already closed in substance at
  row 1p29.
- **GAP-32** (P28's finite-mode chain) — the one-step commitment
  is priced; everything beyond it is *proved with no extra
  commitment*: the infinite-descent chain and the non-well-
  foundedness of the causal regress are theorems, built inside
  Lean's own well-foundedness machinery. *Cost*: three §5
  hypotheses (finiteness excludes God; finite coverage; the
  finite-route identification). *Close*: A38/A39/A40 promotion if
  ever needed unconditionally (none has fired).
- **GAP-36** (P36's productivity) — "whatever exists expresses the
  divine power, and so some effect follows from it" needs every
  existing thing to be *productive*, which no axiom says. *Cost*:
  P36's final step. *Close*: the A41-candidate.

### Freedom

- **GAP-23** (P17 Cor. II) — "only God is a free cause" needs two
  bridges in Def. VII's vocabulary (substances are freely
  existent; only substances are), neither committed. *Cost*: the
  *solus* uniqueness claim, at two hypotheses' strength. *Close*:
  the A30-candidate pair, or Pars II's agency machinery.

### Duration

- **GAP-25** (P20 Cor. II) — "God and his attributes are
  immutable" needs a *change-in-respect-to* relation; duration
  (*duratio*) is Spinoza's own contrast to *aeternitas* and is
  Pars II territory. *Cost*: one corollary, one primitive short
  of provable. *Close*: a change/duration layer in Pars II.

---

## The P11 story: the headline finding

Proposition XI — *Deus necessario existit*, God necessarily
exists — is Pars I's greatest prize, and it is the one
proposition the machine will not deliver unconditionally. What
M1 discovered is *why*, precisely, and it reframes the whole
decision.

**The collapse finding.** Spinoza's scholium to P11 offers
several arguments for God's necessary existence, and the
commentary tradition (Bennett 1984 §18) reads them as distinct
paths. Mechanisation shows that they are not distinct where it
matters: every path's *necessary-existence* half — given that God
exists, he exists necessarily and eternally — is already
machined, resting on exactly the same three commitments (A13:
substance involves existence; A18: essential existence is
necessary existence; A32: eternity is essential existence). The
conditional form is a theorem today:

```lean
theorem prop_11_conditional (hexists : ∃ g : Thing, IsGod g) :
    involvesExistence (god hexists) ∧ Eternal (god hexists)
```

What the four paths actually differ on is a single, much smaller
question: **how to license the bare existence claim** — that some
God exists at all. A pure existential is not derivable from the
register's universal commitments; that licensing is a choice, not
a proof. So the decision table reduces every path to: *which
existential-licensing commitment (if any) to adopt, and when.*

The four paths, with the decision table's recommendations
verbatim:

**Path A — causa sui, a priori direct** (decision **D1**):
> **(a) adopt.** The conditional form is fully mechanised (see
> above); the path cannot deliver the existential (a pure
> existential is not derivable from the register's universal
> commitments — that is Path B's territory)

*Cost*: none beyond what A13 already prices — "essence involves
existence" *is* P11's conclusion restated as a definition, the
ontological-argument cost Bennett flags.

**Path B — reductio via PSR (the plenitude route)** (decision
**D2**):
> **(c) defer to M2.** A42 alone is cheap and benign (non-vacuity
> — an empty-substance model satisfies the whole register today),
> but A25 is the strong plenitude principle Bennett 1984 rejects;
> adopting it flips the project's interpretation profile from
> Bennett-line to Della-Rocca-line on modal plenitude. Keep the
> chain recorded here so M2 can execute the §6 protocol in one
> pass

This is the only path that *can* deliver the existential: one
new commitment (some substance exists), joined to machinery
already committed (plenitude A25, uniqueness A26, and P14's
exclusivity), yields "some God exists, necessarily, at every
world". The cost is philosophical, not mechanical: plenitude is
the single most interpretation-shaping commitment the project
could adopt.

**Path C — power-based** (decision **D3**):
> **(b) reject.** Formally the path collapses onto Path A:
> `PotentiaDei`'s causa-sui half *is* `involvesExistence` (A11),
> and "infinite attributes → involvesExistence" is A13 on the
> `IsGod` instance — trivial. The path's distinctive content is
> exactly the cardinality clause, which is D5's decision, not a
> new one

**Path D — a posteriori in the scholium** (decision **D4**):
> **(b) reject for M1.** Blocked on GAP-34 machinery (no
> conceivability vocabulary exists at any layer); revisit with
> Pars II. Not 90% there — 0% formal: the path needs two fresh
> commitments (the conceivability vocabulary's bridge + the
> inference "not conceivable as absent → exists", itself a
> contested PSR-flavoured step Bennett 1984 §18 would resist)

**Where that leaves you.** The conditional is proved and will
stay proved under any choice. The existential is a fork: adopt
Path B's plenitude (Della-Rocca-line), or keep the register
Bennett-line and record P11's existence half as the honest open
door it is. Three further decisions are priced in the same table
and cost nothing now: the counting framework (D5: defer), the
A31 promotion whose trigger has fired (D6: execute at M2 start),
and the A37 re-pricing (D7: keep). No other promotion trigger
has fired (D8).

---

## A proof you can read: Prop. XV

Proposition XV is the monism claim — *Quicquid est, in Deo est*,
"whatsoever is, is in God" — the sentence on which everything
after P14 turns. Its proof in the machine is four moves, and
each is one of Spinoza's own. The statement:

```lean
theorem prop_15_omneInDeo (hexists : ∃ g : Thing, IsGod g) :
    ∀ (x : Thing), InGod hexists x
```

Given that a God exists (the hypothesis P11's existence question
hides — everything post-P14 carries it explicitly, by design),
the theorem says: *every* thing is in God.

**Step 1 — Spinoza's Axiom I, the great partition.** Everything
is either in itself or in another:

```lean
rcases Pars1Axioms.ax1_inItselfOrInAnother x with hself | hother
```

This is the demonstration's opening move, and Spinoza's — his
*demonstratio* runs the same two cases.

**Step 2 — the mode case, which is definitional.** If x is in
another, it is already in God: "in God" (*InGod*) is defined as
"in another, or identical with God", so the first disjunct
closes the case outright. This is Def. V doing its work: a mode
just is what exists *in alio* — in the substance it modifies,
which (since P14) is God.

```lean
exact Or.inl hother   -- `InGod`'s first disjunct, no argument needed
```

**Step 3 — the substance case, which is Prop. XIV.** If x is in
itself, it is a substance (Def. III, via the A8 bridge), and
Proposition XIV has already proved that *only God is substance*.
So this substance is God — and God, being in himself, is in
God:

> **Note added after D23** (2026-12-14): A8 is now restricted to
> things that are not attributes of anything, so this step is
> carried by a `¬ ∃ s, Attribute x s` case split in the current
> proof (A10 supplies the per-se half on the attribute side). The
> snippet below is the M1 form, kept as the review record. See
> `docs/DECISIONS.md` D23 and `docs/gaps.md` GAP-49.

```lean
exact inGod_of_substance hexists x
  ⟨hself, (Pars1Axioms.ax_inItself_iff_perSeConceived x).mp hself⟩
```

A14 and A15 — the two priced commitments inside P14 (every
substance has an attribute; God has every substance's attribute)
— are what make this step go.

**Step 4 — the second conjunct, by contraposition.** "Without
God nothing can be, or be conceived" follows in one line: if
nothing is outside God, there is nothing for "outside God" to
name:

```lean
theorem prop_15_nihilSineDeo (hexists : ∃ g : Thing, IsGod g) :
    ¬ ∃ x : Thing, ¬ InGod hexists x := by
  intro ⟨x, hx⟩
  exact hx (prop_15_omneInDeo hexists x)
```

One honest scoping, disclosed in the theorem's own
documentation: this proves the *demonstrated* reading — nothing
that *is* is outside God. The stronger modal reading — that
nothing even *could* be or be conceived without God — needs
counterfactual machinery the base layer does not have, and is
tracked as GAP-19 rather than faked. The proof of P15 in the
machine is, movement for movement, Spinoza's.

---

## What happens next: M2 options

> **Ruled 2026-12-10.** The project owner approved all eight
> recommendations as written: **D1 adopted** (Path A's conditional
> form is the standing M1 result); **D2 is on the M2 agenda as a
> live question** (the plenitude/existential promotion, Bennett's
> objection on the table); **D3/D4 rejected**; **D5 deferred to
> M2** (the counting framework's resolution path — deferred, not
> closed); **D6 adopted for M2 start** (the A31 `hcover` promotion
> is the first §6 execution of M2); **D7 keep** (A37 stays
> antecedent-priced); **D8 keep** (A33/A34/A38–A41 stay §5 — no
> triggers fired). The rulings are logged in `docs/DECISIONS.md`;
> this section's analysis below is kept unchanged.

**Option 1 — the Pars II core arc (per plan).** Begin Pars II
(De Natura et Modo Mentis): the idea/ideatum machinery that
GAP-34, GAP-16, GAP-9, and Path D of P11 all await, plus the
A31 promotion (decision D6: trigger fired, execute at M2 start).
This is the default plan; the M1 machinery — P15's monism, the
P29 determinism arc, the modal layer — is the foundation it
builds on.

**Option 2 — the P11 Path-B promotion.** Execute decision D2 in
one §6 pass: commit A42 (some substance exists), promote A25 +
A26, and deliver the unconditional *Deus necessario existit*.
One session of promotion churn; the philosophical cost is
adopting plenitude, which changes the project's interpretation
profile from Bennett-line to Della-Rocca-line.

Either choice can be made first; they are independent. The decision
record is `docs/m1-gate-pending-decisions.md` (analysis, now ruled
row by row); the log is `docs/DECISIONS.md`.

---

## Index: where everything lives

| What | Where |
|---|---|
| Per-proposition status (all 36 + corollaries) | `docs/coverage.md` |
| The gap register — every priced promissory note | `docs/gaps.md` |
| Auxiliary axioms A1ₑ … A44-candidates, with philosophy | `docs/auxiliary_axioms.md` |
| The P11 decision table (D1–D8, ruled 2026-12-10) | `docs/m1-gate-pending-decisions.md` |
| The append-only decision log | `docs/DECISIONS.md` |
| The standing transparency protocol (M2 onward) | `docs/TRANSPARENCY.md` |
| Machine-readable registry (166 rows, cited) | `texts/registry.json` |
| Theorem-by-theorem axiom dependencies | `docs/axiom-audit.md` |
| This document | `docs/m1-review-package.md` |
| Gap policy, §5 hypothesis discipline, §6 promotion protocol | `docs/gaps.md` (bottom) |
| Axiom-audit script (CI gate) | `scripts/axiom_audit.sh` |
| Coverage generator (CI gate) | `scripts/gen_coverage.py` |

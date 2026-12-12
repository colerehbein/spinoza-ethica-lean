# M2 Gap Ledger — open gaps touching Pars II, clustered, with resolution options

**Compiled**: 2026-12-11 (controller inline, after the assessment worker
was twice interrupted by infrastructure failure).
**Scope**: every `docs/gaps.md` item that Pars II theorems or registry
rows consume. Counts verified programmatically against
`texts/registry.json` (286 rows: 118 proved / 128 partial / 37 deferred
/ 3 blocked) and `docs/gaps.md` (GAP-1…44, 2,697 lines). Statuses per
registry row; kernel claims are stated only where the kernel checked them.

**Posture in one sentence**: Pars II is complete at the theorem level,
and every incomplete demonstratio half is *priced on the record* —
an explicit §5 hypothesis, a named gap, or a quoted-deferred scholium —
never silently assumed (TRANSPARENCY.md §5). The ledger below is the
option map for converting prices into commitments, at whatever pace
the owner chooses.

---

## 1. Ledger table (Pars II–touching gaps, by registry mention count)

| GAP | Mentions | What it prices | Current status |
|---|---|---|---|
| GAP-44 | 19 | 2p43–49 closing arc (see §3 h) | §5 hypotheses; scholia quoted-deferred |
| GAP-21 | 17 | `sequiturAbsolutaNatura` → efficient Cause (P16c1) | §5 bridge, consumed throughout (inherited) |
| GAP-40 | 17 | human-mind arc 2p8–2p13; identity reading | §5 hypotheses; identity claim: kernel-witnessed underivable (`pointwiseIdentityFails`, ParallelismBench), not encoded |
| GAP-34 | 16 | idea/ideatum agreement (comprehension—reality bridge, A6; row 1a6 blocked) | §5 family; row `1a6` blocked (placeholder `True`, no comprehension predicate) |
| GAP-38 | 12 | 2p1–6 demonstratio leaps | §5 hypotheses |
| GAP-16 | 12 | (inherited from Pars I polygon family) | §5 hypotheses |
| GAP-17 | 7 | definitional-consequence crunch behind A27 | inherited; partially consumed |
| GAP-41 | 6 | physical postulates machinery (motion/rest, ratios) | encoded as `Pars2Postulata` (stated, not Section III); satisfiability witnessed (`PostulateWitness`, 7-element model); ratio clause flattened (GAP-41 disclosure) |
| GAP-43 | 6 | common-notions arc 2p38–41 adequacy bridges | §5 hypotheses (`hcommAdequata` etc.) |
| GAP-42 | 4 | self-knowledge arc 2p19–23 | §5 hypotheses (`hmindpercipit` family) |
| GAP-33 | 8 | P29 contingency half ("nullum datur contingens") | modal layer; base layer: `Contingens` world-indexed, not in hub |
| GAP-32 | 8 | P28 finite-mode route (`hfincover`/`hfinroute`) | §5 hypotheses, consumed verbatim by 2p48 |
| GAP-30 | 5 | essence-cause vocabulary (P25; A36-candidate) | §5 (`hessbridge`/`hA4ess`) |
| GAP-23 | 4 | Def. VII `Free` existence-clause bridge (P17c2) | §5 (`hD7only` converse, consumed by 2p48/49) |
| GAP-37 | 5 | Pars II stated-axiom encoding shortfalls (2a1–2a5) | quoted-disclosed; 2a1 possibility half unmechanised |
| GAP-39 | 2 | 2p7 order-bridge (parallelism) | §5 (`horder`); the P25c route is the named missing link |
| GAP-18 | 3 | P16 cardinality clause | §5 territory (A27's field) |
| GAP-31 | 3 | (Pars I inherited) | §5 |
| GAP-35 | 2 | P33 counterfactual | modal layer; base: flattened, disclosed |
| GAP-36 | 1 | P36 essence→effect productivity | §5 `hproductivity` |
| GAP-9 | 4 | `EthicaWorld` unconstraining primitives | inherited structural |

Blocked rows are exactly three: `1a3`, `1a6`, `1p9` (Pars I inherited;
`1a6` is the comprehension bridge GAP-34 rides on).

## 2. Cluster analysis

**(a) Idea-forming (`hideaform`, GAP-38).** The Pars II idea-existence
engine: for anything in the infinite intellect there is an idea in God.
Every Pars II theorem downstream of 2p3 consumes it. Today it is a §5
hypothesis per theorem (or a field-level derived form in `prop_23`'s
packaging). The *demonstratio* is 2p3 itself (idea of God's essence and
of all that necessarily follows); deriving the general scheme from
`prop_23` alone needs the comprehension bridge (GAP-34) — i.e. this
cluster reduces to (b).

**(b) Idea/ideatum agreement (GAP-34).** The largest structural debt.
A6's bridge ("whatever is objectively in the intellect is in nature")
has no predicate: the register has `ideaOf` (formal) but no comprehension
relation. Rows that need it: 2p38 (via 2p7c adequacy machinery — itself
a downstream unmechanised corollary), the 2p43 loop (adequacy transfer),
2p8 (non-existent modes), 1p30's opening step. The honest alternatives
are exactly the three in §3.

**(c) Identity reading (GAP-40).** 2p21 scholium's identity claim is
*kernel-witnessed underivable* from the committed register
(`pointwiseIdentityFails`, ParallelismBench) — a negative result, not a
gap we haven't filled: the claim is false in some full-register worlds.
Status: **correctly priced as an open interpretive reading**; do not
"fix" by adding an axiom (that would change the system; see §3b-iii
warning in the P2p7 correction lesson). The two-directions rule binds:
no strength ranking without both directions witnessed.

**(d) Contemplation vocabulary (2p44, GAP-44).** `subSpecieAeternitatis`
and friends are new §5 vocabulary. The eternity-species phrase's home
is Pars V (the scholium says so itself); GAP-44 option (c) — defining
it equal to `necessarioContemplatur` — was REJECTED as true-by-abbreviation.
`ModalPars2World` hub (a world-indexed Pars II composition) is the
structural alternative for both this and GAP-33's contingency vocabulary:
priced, not taken.

**(e) Affirmation/volition (2p49, GAP-44).** `Volitio := Affirmatio ∨
Negatio` is a definition (the text's own "sive"), costed zero. The
load-bearing steps `haffirmatioInIdea` / `hideaInvolvitAffirmationem`
are kept as separate §5 directions (no biconditional smuggling);
identifying volition = idea (`v = i`) was rejected on the kernel fact
(GAP-40). Pars III's affect vocabulary will likely want the same
pattern: define by the text's "sive", price the involvement step.

**(f) Involvement of God's essence (2p45–47, GAP-44).** `hideaInvolvit`
is the one new §5 bridge; 2p46 *consumes* 2p38's priced bridge (no new
price — the demonstratio cites 2p38 directly); 2p47 composes them.
"perfecta" is quoted-not-faked (no adequacy→perfection bridge).

**(g) Determination chains (2p48, GAP-32+GAP-23).** The cleanest chain
in the arc: `¬Free` derived from mind-as-mode + disjointness; regress
consumes `prop_28_regress` verbatim. Only P28's own §5 stack
(`hfincover`/`hfinroute`) travels.

**(h) The 2p43 loop (GAP-44).** `hideaIdeaAdequata` prices exactly one
step: the adequacy of the idea-of-an-adequate-idea and its belonging to
the same mind. Existence and in-God reference are derived (2p3 route);
the transfer is the idea/ideatum agreement (cluster b). Making it
fully derived requires the same machinery as (b) — it is not a
standalone obligation.

## 3. Per-cluster resolution options & recommendations

**(a)+(b) idea-forming / comprehension (GAP-38/34 — 28 mentions combined;
the M3 decision).**
Options: (i) *Derive* — build the comprehension predicate
(`objContinetur`) and A6 as a class field; 1a6 unblocks, 2p38's route
via 2p7c becomes real work instead of a priced bridge. (ii) *Accept
§5-permanent* — honest, but the debt compounds: Pars III will price a
new bridge per theorem that touches adequacy. (iii) *Promote to
Section III* — A6 is a stated axiom of Pars I; making its Pars II form
a Section III commitment matches its textual status exactly (the
`auxiliary_axioms.md` register has precedents at this strength; candi-
date numbering A45+ follows A42/A43). **RECOMMENDATION: (iii) via
(i)** — one comprehension-predicate build task, landing as a Section
III commitment, sized at one M3 task. It retires the largest mention
count in the ledger and is the prerequisite for (h).

**(c) identity reading (GAP-40).** **RECOMMENDATION: leave as-is.**
The kernel fact is the finding; the scholium stays quoted-not-formalised
(row 2p21n). Any axiom promoting it would misrepresent Spinoza's text
as machine-derived. Revisit only if a bench proves the converse
direction (identity ⇒ parallelism) — currently not even statable
unidirectionally (see the I1 correction record).

**(d) contemplation/modal vocabulary (GAP-44 + GAP-33).**
**RECOMMENDATION: defer to Pars V planning.** `subSpecieAeternitatis`
is priced honestly now; a modal hub built prematurely would be
speculative structure. When Pars V's eternity-of-the-mind propositions
arrive, build `ModalPars2World` once, serving both GAP-33 and 2p44c2.

**(e) affirmation (GAP-44).** **RECOMMENDATION: accept §5 directions
permanently for Pars II; reassess at Pars III's affect definitions.**
The define-by-abbreviation and identity options are correctly rejected;
the two-direction pricing is the project's honest pattern.

**(f) involvement (GAP-44).** **RECOMMENDATION: leave the single priced
bridge; it collapses into (b) if the comprehension build happens.**
No separate task justified.

**(g) determination (GAP-32/23).** **RECOMMENDATION: leave.** Fully
priced, verbatim-consumed; the cost is inherited Pars I pricing, not
Pars II debt.

**(h) 2p43 loop.** **RECOMMENDATION: fold into the (a)+(b) build.**
Not worth a standalone M3 bridge task — the missing step IS the
comprehension/adequacy-transfer machinery. If the owner declines (b),
the loop stays priced, disclosed, and correct.

## 4. Pars III readiness

**Nothing blocks P3p1 formally** — Pars III's opening (affect
definitions, desire/love/hatred as modes) can consume the same §5
pattern Pars II used, at the same honesty standard. But two items
should precede it, in order:

1. **Comprehension build (cluster a+b)** — the single task that
   retires GAP-34's Pars II mentions and gives 2p38/2p43 real routes.
   Smallest concrete form: `objContinetur` predicate + A6 field +
   1a6 status flip + 2p38 re-route attempt (keep the §5 bridge if the
   route still needs 2p7c, now mechanised).
2. **Affirmation pattern confirmation (cluster e)** — Pars III D1–3
   (affect as confused idea) will stress `pertinetEssentiae` +
   involvement pricing; one design note on whether affect vocabulary
   follows the 2p49 pattern before P3p1.
   **EXECUTED (M3 Task 2, D18)**: yes, field-for-field — eleven
   `Pars3World` vocabulary fields + §5 bridges on the consumers, no
   Section III axiom. Note: `docs/pars3-affect-note.md`; pricings:
   GAP-45. The predicted stress on `pertinetEssentiae` did not
   materialise — Pars II's D2 relation is reused unchanged.

Everything else (d, f, g, c) is cosmetic for Pars III.

## 5. The 2p43-loop special note

Owner asked specifically. Current state: existence derived, adequacy +
mind-belonging priced (`hideaIdeaAdequata`, GAP-44). To make it fully
derived: the adequacy-transfer step — an idea's adequacy is preserved
under `ideaOf` when the ideatum is itself adequate and belongs to the
mind — which is precisely the comprehension machinery of cluster (b),
not a new idea. Verdict: **fold into the (a)+(b) build; do not task
separately.** The loop is Spinoza's "truth is the standard of itself"
made formal — worth the real machinery when it's built, not a bespoke
bridge now.

## 6. DECISIONS-proposal candidates (appendix — owner to rule)

### Candidate D15 — comprehension predicate + A6 as Section III (PROPOSED, drafted 2026-12-11)

| Id | Date | Decided by | Decision | Status | Rationale | Evidence |
|---|---|---|---|---|---|---|
| D15 | 2026-12-11 | engine-team (draft) | **PROPOSED**: build `objContinetur` (objective containment) + A6 as a Section III commitment (candidate A45), retiring GAP-34's Pars II mentions; attempted re-routes: 2p38 via 2p7c, 2p43 adequacy transfer | proposed | largest ledger debt (28 mentions across GAP-34/38); prerequisite for the 2p43 loop's real derivation and Pars III adequacy work; A6 is a stated axiom — Section III matches its textual status | `docs/m2-gap-ledger.md` §2b/§3; `texts/registry.json` rows 1a6, 2p38, 2p43 (blocked/partial) |

### Candidate D16 — defer modal hub to Pars V (PROPOSED, drafted 2026-12-11)

| Id | Date | Decided by | Decision | Status | Rationale | Evidence |
|---|---|---|---|---|---|---|
| D16 | 2026-12-11 | engine-team (draft) | **PROPOSED**: `ModalPars2World` hub and GAP-33 contingency vocabulary deferred to Pars V planning; 2p44c2 stays priced (`haeternitatisSpecies`) | proposed | eternity-species is Pars V's home territory per the scholium itself; building a modal hub speculatively now risks wrong structure | `docs/gaps.md` GAP-44 (2p44 option list), GAP-33; `docs/m2-gap-ledger.md` §3d |

These two are **proposals only** — nothing has been inserted into
`docs/DECISIONS.md`. Owner options per candidate: accept / defer /
archive.

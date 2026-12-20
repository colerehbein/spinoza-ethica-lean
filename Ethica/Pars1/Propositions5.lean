/-
  Spinoza, *Ethica* Pars I — Propositiones (XXVI–XXVIII), the
  finite-mode causal chain.

  This file continues `Propositions4.lean` into the P26–P28 arc,
  where determination-by-God and the finite-mode regress become
  load-bearing. Idiom mirrors the sibling files: each proof cites
  the same Definition / Axiom / Proposition Spinoza cites, and every
  divergence is tracked in `docs/gaps.md`.

  -- Prop. XXVI --------------------------------------------------------
  The statement is a conjunction of two halves, and the mechanisation
  is honest about the split:
  - the *determined-by-God* half: whatever is determined (to act) was
    necessarily so determined by God. Determination is encoded in the
    `Cause` vocabulary — `∃ c, Cause c x` — the Def. VII "ab alio
    determinatur" cluster; the action-specificity ("ad aliquid
    operandum") is agency territory (GAP-9). The route is the P16
    Corollary I machinery (A27 + the GAP-21 `hbridge`), entered
    through the *determination-coverage bridge* `hdetcover` — GAP-31,
    A37-candidate — the GAP-24 `hcover` pattern priced from the
    antecedent (per D7 the A37-candidate stays §5-priced, while the
    A31 sibling was promoted at M2 start), so P29's stronger
    unconditional claim is not preempted.
  - the *self-determination* half: what is not determined by God
    cannot determine itself. Derivable from the first half by
    instantiating the determination witness with `x` itself — audit
    row 1p26b.

  -- Prop. XXVII -------------------------------------------------------
  The *demonstratio* is one line — *patet ex axiomate tertio* — but
  the base-layer A3 is a `True` placeholder (row 1a3), so the
  mechanised content is the A3-second-clause side: no effect of a
  determined thing escapes the divine determination. The literal
  "se ipsam indeterminatam reddere" (self-modification of one's
  determination status) needs state/duration machinery the base
  layer lacks — GAP-25 family, with the modal-layer substantive A3
  (GAP-7) as the necessitation reading.

  -- Prop. XXVIII ------------------------------------------------------
  The crunch: the finite-mode causal regress ("et sic in infinitum").
  This is the row the review §3.1 soundness fix protects: A4ₛ / A5ₛ
  are substance-restricted so that mode-causation stays unconstrained,
  and P28 is where that unconstrained space is priced. The encoding
  prices it honestly, in three registers:
  - the *exclusion* step is derivable without fresh P28 commitments
    (row 1p28b) — it rides P24's and P21/P22's own §5 hypotheses
    (GAP-29's `hD1inSe`, the GAP-27 persistence hypotheses): a mode
    follows neither immediately (P21's
    contrapositive, via the GAP-27 persistence hypothesis) nor
    mediately in P22's sense (P22's contrapositive, via `hpersistMed`)
    — this is why the finite side needs its own follows-from primitive
    (`sequiturModificationeFinita`) rather than reusing
    `sequiturModificato`;
  - the *one-step* form (every finite thing is caused by another
    finite thing) needs two fresh §5 commitments — GAP-32: the
    finite-mode coverage `hfincover` (A39-candidate, the finite-side
    sibling of GAP-28's `hextcover`) and the finite-side
    order-of-reasons → causes bridge `hfinroute` (A40-candidate, the
    GAP-21 `hbridge` shape one level down);
  - the *full regress* then costs nothing beyond the one-step: the
    infinite-descent chain is a corollary by Nat-recursion +
    `Classical.choice` (row 1p28c), and the non-well-foundedness
    reading — Lean CORE's `WellFounded` / `Acc` (`Init.WF`, no
    Mathlib) — follows from the chain through `Acc`'s induction
    principle (row 1p28d). Mechanical finding recorded in GAP-32: the
    chain, not mere predecessor-existence, is what refutes
    accessibility.

  The antecedent vocabulary ("finita est et determinatam habet
  existentiam") is the new `CausalWorld` field `finitaDeterminateExistens`
  — Def. II's `finitumInSuoGenere` is substance-only under the GAP-2
  closure (vacuous for modes), so the antecedent gets its own
  unconstrained field (GAP-26 family) rather than a vacuous reading.

  The scholium (immediate vs mediate products; "causa absolute
  proxima") is quoted, not formalised — row 1p28s.
-/
import Ethica.Pars1.Definitions
import Ethica.Pars1.Axioms
import Ethica.Pars1.Causation
import Ethica.Pars1.Propositions
import Ethica.Pars1.Ontology2
import Ethica.Pars1.Propositions2
import Ethica.Pars1.Propositions3
import Ethica.Pars1.Propositions4

namespace Ethica.Pars1

universe u

/-! ## Init.WF descent machinery (no Mathlib)

  Generic infrastructure for the P28 regress: the one-step → chain
  construction, the chain → non-well-foundedness refutation through
  `Acc`'s induction principle, and the one-step → ¬`WellFounded`
  packaging. All Lean CORE (`Init.WF`); the axiom set stays inside
  the whitelist (propext, Classical.choice, Quot.sound). -/

/-- Generic infrastructure: if every element *of a predicate's class*
    has a predecessor *inside that class* (`hstep`), then starting
    from `x` the descent never terminates — there is an infinite
    chain `f : Nat → α` with `f 0 = x` and each `f (n+1)` a
    predecessor of `f n`. Construction: a globally-selected
    successor function (`Classical.indefiniteDescription` on
    `hstep`, defaulted outside the class) iterated with the
    `Nat.rec`ursor; the properties are proved by induction on `n`,
    with the step case consuming the choice's property twice. -/
theorem wf_descent_chain {Thing : Type u} (F : Thing → Prop)
    (Rc : Thing → Thing → Prop)
    (hstep : ∀ a : Thing, F a → ∃ b : Thing, F b ∧ Rc b a)
    (x : Thing) (hx : F x) :
    ∃ f : Nat → Thing, f 0 = x ∧
      ∀ n : Nat, F (f n) ∧ Rc (f (Nat.succ n)) (f n) := by
  have hsel : ∀ a : Thing, ∃ b : Thing, F a → F b ∧ Rc b a := by
    intro a
    by_cases hF : F a
    · exact ⟨Classical.choose (hstep a hF),
        fun _ => Classical.choose_spec (hstep a hF)⟩
    · exact ⟨a, fun hFz => absurd hFz hF⟩
  have hdesc : ∀ a : Thing, { b : Thing // F a → F b ∧ Rc b a } :=
    fun a => Classical.indefiniteDescription _ (hsel a)
  have key : ∀ n : Nat,
      F (Nat.rec (motive := fun _ => Thing) x (fun _ prev => (hdesc prev).1) n) ∧
      Rc (Nat.rec (motive := fun _ => Thing) x (fun _ prev => (hdesc prev).1)
        (Nat.succ n))
        (Nat.rec (motive := fun _ => Thing) x (fun _ prev => (hdesc prev).1) n) := by
    intro n
    induction n with
    | zero => exact ⟨hx, ((hdesc x).2 hx).2⟩
    | succ n ih => exact ⟨((hdesc _).2 ih.1).1, ((hdesc _).2 ((hdesc _).2 ih.1).1).2⟩
  exact ⟨fun n => Nat.rec (motive := fun _ => Thing) x
    (fun _ prev => (hdesc prev).1) n, rfl, key⟩

/-- Generic infrastructure: an infinite chain refutes *accessibility*
    (`Acc`) at its origin, through `Acc`'s own induction principle —
    to prove `C (z 0)` for `C := ¬ chain-from`, one may assume `C` for
    every predecessor, and the chain's tail is a chain from `z 1`.
    (Note: predecessor-*existence* alone — `∀ a, ∃ b, Rc b a` — would
    NOT suffice; `Acc` is refutation-resistant without the chain.
    See GAP-32's attempt-analysis note.) -/
theorem wf_chain_refutes_acc {Thing : Type u} (Rc : Thing → Thing → Prop)
    (z : Nat → Thing) (hchain : ∀ n, Rc (z (Nat.succ n)) (z n)) :
    ¬ Acc Rc (z 0) := by
  intro h
  exact Acc.rec
    (motive := fun a _ =>
      (∃ g : Nat → Thing, g 0 = a ∧ ∀ n, Rc (g (Nat.succ n)) (g n)) → False)
    (fun _a _ ih hgo =>
      match hgo with
      | ⟨g, g0, gchain⟩ =>
        ih (g 1) (g0 ▸ gchain 0)
          ⟨fun n => g (Nat.succ n), rfl, fun n => gchain (Nat.succ n)⟩)
    h ⟨z, rfl, hchain⟩

/-- Generic infrastructure: an infinite chain makes the relation not
    well-founded — `WellFounded Rc` would make `z 0` accessible, which
    `wf_chain_refutes_acc` denies. -/
theorem wf_notwf_of_chain {Thing : Type u} (Rc : Thing → Thing → Prop)
    (z : Nat → Thing) (hchain : ∀ n, Rc (z (Nat.succ n)) (z n)) :
    ¬ WellFounded Rc := by
  intro hw
  match hw with
  | .intro w => exact wf_chain_refutes_acc Rc z hchain (w (z 0))

/-! ### Propositio XXVI -/

section prop_26
variable {Thing : Type u} [CausalWorld Thing] [CausalAxioms Thing]
open EthicaWorld CausalWorld

/-- Prop. XXVI — whatever is determined (to act) was necessarily so
    determined by God.

    LA: *Res quæ ad aliquid operandum determinata est, a Deo
    necessario sic fuit determinata.*
    EN (Elwes): "A thing which is conditioned to act in a particular
    manner, has necessarily been thus conditioned by God".

    **Explicit-hypothesis form (gaps.md §5)**. Determination is
    encoded in the `Cause` vocabulary — "x is determined" as
    `∃ c, Cause c x` (the Def. VII "ab alio determinatur" cluster;
    the action-specificity "ad aliquid operandum" is agency
    territory, GAP-9). The route is the P16 Corollary I machinery —
    A27 composed with the GAP-21 `hbridge`, reused from
    `prop_16c1_efficientCause` — entered through the
    *determination-coverage bridge* `hdetcover`
    (`∃ c, Cause c x → caditIntellectumInfinitum x`): the GAP-24
    `hcover` pattern, priced *from the antecedent* so that P29's
    stronger unconditional claim ("omnia ex necessitate divinæ
    naturæ determinata") is not preempted — GAP-31, A37-candidate
    (D7: the antecedent-priced form is kept even though the A31
    sibling of the pattern was promoted at M2 start).

    The *demonstratio*'s own route runs through P25 + P16 (the
    determiner is positive; God is the efficient cause of its
    essence and existence); the mechanised route prices the coverage
    on `x` directly, which is the same order-of-reasons → causes
    identification at the level of the determined thing.

    **§5-DISCHARGE (sweep).** `hdetcover` (`∀ x, (∃ c, Cause c x) →
    caditIntellectumInfinitum x`) is **DISCHARGED**: under this
    section's `[CausalAxioms Thing]` (which extends `Pars1Axioms`)
    the A31 field `CausalAxioms.ax_inGod_under_infinite_intellect`
    composed with `prop_15_omneInDeo` proves its conclusion
    unconditionally (the antecedent is discarded); the bridge is
    proved inline and removed from `prop_26_determinedByGod`'s
    signature (and from `prop_26_notSelfDetermining` and
    `prop_27_noUndeterminedEffect`, which share it). No new import,
    field, axiom or class context is added — `Propositions5` already
    imports `Pars1.Propositions2` and the section already carries
    `[CausalAxioms Thing]`. The text premise `hdet` is retained.

    The *self-determination* half ("quæ a Deo non est determinata,
    non potest se ipsam ad operandum determinare") is registered
    separately as row 1p26b (`prop_26_notSelfDetermining`) — the
    1p15b pattern. -/
theorem prop_26_determinedByGod (hexists : ∃ g : Thing, IsGod g)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      Cause (god hexists) x)
    (x : Thing) (hdet : ∃ c : Thing, Cause c x) :
    Cause (god hexists) x :=
  prop_16c1_efficientCause hexists hbridge x
    ((fun (_ : ∃ c : Thing, Cause c x) =>
      CausalAxioms.ax_inGod_under_infinite_intellect hexists x
        (prop_15_omneInDeo hexists x)) hdet)

/-- Prop. XXVI — the *self-determination* half (audit row 1p26b, the
    1p15b pattern).

    LA: *… et quæ a Deo non est determinata, non potest se ipsam ad
    operandum determinare.*
    EN (Elwes): "…and that which has not been conditioned by God
    cannot condition itself to act."

    Derivable from the first half by instantiating the determination
    witness with `x` itself: self-determination is `Cause x x`, an
    instance of `∃ c, Cause c x`. The *demonstratio*'s reductio
    ("si res quæ a Deo determinata non est, se ipsam determinare
    posset, prima pars hujus falsa esset") is exactly this
    instantiation. Its shared `hdetcover` hypothesis is **DISCHARGED**
    in the §5 sweep together with `prop_26_determinedByGod`'s (proved
    inline from A31 + P15; no new context cost).

    Flattening caveat: self-determination is encoded as `Cause x x`
    over the same thing-pair; nothing in the register forces `Cause`
    irreflexive, so the otherness clause of P28's "alia causa" is the
    GAP-22 family (no irreflexivity/acyclicity commitment). Registered
    separately for the coverage audit, not a Spinozistic corollary. -/
theorem prop_26_notSelfDetermining (hexists : ∃ g : Thing, IsGod g)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      Cause (god hexists) x)
    (x : Thing) (hnotgod : ¬ Cause (god hexists) x) : ¬ Cause x x :=
  fun hself =>
    hnotgod (prop_26_determinedByGod hexists hbridge x
      ⟨x, hself⟩)

end prop_26

/-! ### Propositio XXVII -/

section prop_27
variable {Thing : Type u} [CausalWorld Thing] [CausalAxioms Thing]
open EthicaWorld CausalWorld

/-- Prop. XXVII — no effect of a determined thing escapes the divine
    determination.

    LA: *Res quæ a Deo ad aliquid operandum determinata est, se ipsam
    indeterminatam reddere non potest.*
    EN (Elwes): "A thing, which has been conditioned by God to act in
    a particular way, cannot render itself unconditioned".

    **Explicit-hypothesis form (gaps.md §5)**; same hypothesis set as
    `prop_26_determinedByGod` (`hbridge` — GAP-21; `hdetcover` was
    GAP-31, now **DISCHARGED** in the §5 sweep — proved inline from
    `CausalAxioms.ax_inGod_under_infinite_intellect` + `prop_15_omneInDeo`
    and removed from the signature at `[CausalAxioms Thing]`; no
    context cost).

    **Encoding choice (justified)**: the *demonstratio* is one line —
    *patet ex axiomate tertio* — but the base-layer A3 is a `True`
    placeholder (row 1a3; GAP-7) and the derivation never consumes
    it, so the mechanised content is *read against* A3's second
    clause: *si nulla detur determinata causa, impossibile est ut
    effectus sequatur* — no effect exists without
    its determinate cause, hence no effect of a determined thing can
    be un-divinely-determined. The statement is the *strongest form*
    the hypotheses deliver: since P26's machinery makes every caused
    thing God-determined, the literal antecedent ("a thing determined
    by God") is absorbed — the theorem holds for every `x`; we do not
    fake a weaker conditional with a dead antecedent.

    **What is NOT carried**: the literal "se ipsam indeterminatam
    reddere" — self-modification of one's determination *status* —
    needs state/duration machinery the base layer lacks (the GAP-25
    family), and the necessitation reading of the A3 citation is the
    modal-layer substantive A3 (GAP-7). Under the immanence reading
    (P18: all divine causation is of things in God), an effect of a
    God-determined thing is a state of it, so "renders itself
    undetermined" would have to produce exactly an
    un-divinely-determined effect — the case this theorem rules out. -/
theorem prop_27_noUndeterminedEffect (hexists : ∃ g : Thing, IsGod g)
    (hbridge : ∀ x : Thing, sequiturAbsolutaNatura x →
      Cause (god hexists) x)
    (x y : Thing) (hcause : Cause x y) : Cause (god hexists) y :=
  prop_26_determinedByGod hexists hbridge y ⟨x, hcause⟩

end prop_27

/-! ### Propositio XXVIII -/

section prop_28
variable {Thing : Type u} [CausalWorld Thing] [CausalAxioms Thing]
open EthicaWorld CausalWorld

/-- Prop. XXVIII — the demonstratio's *mode-classification* step
    (audit row 1p28a).

    LA (the demonstratio's grounds): *præter enim substantiam et
    modos nil datur (per axioma 1 et definitionibus 3 et 5) et modi
    (per corollarium propositionis 25) nihil sunt nisi Dei
    attributorum affectiones.*
    EN (Elwes): "for substance and modes make up the sum total of
    existence (Ax. i., Def. iii., v.), while modes are merely
    modifications of the attributes of God."

    A finite thing is a mode: the A1 partition (P4) + P14 route the
    substance case into the identity with the named God, which
    `hfinnotgod` excludes. Same proof shape as `prop_25c`, under the
    §5 hypothesis `hfinnotgod` (A38-candidate: finiteness excludes
    God — Def. VI's "absolute infinity"; the new
    `finitaDeterminateExistens` field is unconstrained, so the
    exclusion is a fresh commitment — GAP-32). -/
theorem prop_28_finiteIsMode (hexists : ∃ g : Thing, IsGod g)
    (hfinnotgod : ∀ x : Thing, finitaDeterminateExistens x → ¬ IsGod x)
    (x : Thing) (hfin : finitaDeterminateExistens x) : Mode x := by
  rcases prop_4_partition x with hsub | hmod
  · have hid : x = god hexists :=
      prop_14_onlyGodIsSubstance (god hexists) (god_isGod hexists) x hsub
    exact absurd (by rw [hid]; exact god_isGod hexists) (hfinnotgod x hfin)
  · exact hmod

/-- Prop. XXVIII — the demonstratio's *exclusion* step (audit row
    1p28b).

    LA (the demonstratio's grounds): *id quod finitum est et
    determinatam habet existentiam, ab absoluta natura alicujus Dei
    attributi produci non potuit; quicquid enim ex absoluta natura
    alicujus Dei attributi sequitur, id infinitum et æternum est
    (per propositionem 21). Debuit ergo ex Deo vel aliquo ejus
    attributo sequi quatenus aliquo modo affectum consideratur … At
    ex Deo vel aliquo ejus attributo quatenus affectum est
    modificatione quæ æterna et infinita est, sequi etiam non potuit
    (per propositionem 22).*
    EN (Elwes): "that which is finite, and has a conditioned
    existence, cannot be produced by the absolute nature of any
    attribute of God … nor from God, or from any of his attributes,
    in so far as the latter is modified by a modification infinite
    and eternal".

    **Derivable without fresh P28 commitments** — but not
    hypothesis-free: it rides the §5 hypotheses that P24 and P21/P22
    already carry (a skimming reader should not read "without fresh
    commitments" as "without hypotheses") — P24's in-se bridge
    `hD1inSe` (GAP-29, A35-candidate) and the GAP-27 persistence
    hypotheses `hpersist`/`hpersistMed` (A33-candidate). P24 gives
    `¬ involvesExistence x` for every mode (under GAP-29's in-se
    bridge `hD1inSe`), and both persistence hypotheses (GAP-27,
    A33-candidate) run the other way — `hpersist` from the immediate
    side, `hpersistMed` from the mediate side — so a mode follows
    neither from an attribute's absolute nature (P21's contrapositive)
    nor from an attribute as modified in P22's sense (P22's
    contrapositive). No A32 detour needed: both persistence
    hypotheses conclude in `involvesExistence` directly.

    This is why P28's finite side gets its own follows-from primitive
    (`sequiturModificationeFinita`, row ont-sequiturModificationeFinita)
    rather than reusing `sequiturModificato`: the P22 primitive's
    modification is infinite-and-eternal by intended reading, and
    sharing it would block P28's finite modes with P21/P22's own
    machinery. The field doc's "must also serve P28's *finite*
    modification side, where the condition differs" caveat is
    resolved by *not* serving it from the same primitive. -/
theorem prop_28_excludes
    (hD1inSe : ∀ x : Thing, causaSui x → inItself x)
    (hpersist : ∀ x : Thing, sequiturAbsolutaNatura x →
      involvesExistence x)
    (hpersistMed : ∀ x : Thing, sequiturModificato x →
      involvesExistence x)
    (x : Thing) (hmode : Mode x) :
    ¬ sequiturAbsolutaNatura x ∧ ¬ sequiturModificato x :=
  ⟨fun hseq => prop_24 hD1inSe x hmode (hpersist x hseq),
   fun hmod => prop_24 hD1inSe x hmode (hpersistMed x hmod)⟩

end prop_28

/-! ### Propositio XXVIII — the regress register

  The one-step and the two regress packagings consume only the
  `CausalWorld` fields — their §5 hypotheses are explicit, so the
  `CausalAxioms` instance (needed above only for P4 / P14 / P24) is
  not in scope here. -/

section prop_28_regress
variable {Thing : Type u} [CausalWorld Thing]
open EthicaWorld CausalWorld

/-- Prop. XXVIII — the *one-step* form (the proposition's first part).

    LA: *Quodcunque singulare sive quævis res quæ finita est et
    determinatam habet existentiam, non potest existere nec ad
    operandum determinari nisi ad existendum et operandum determinetur
    ab alia causa quæ etiam finita est et determinatam habet
    existentiam.*
    EN (Elwes): "Every individual thing, or everything which is finite
    and has a conditioned existence, cannot exist or be conditioned
    to act, unless it be conditioned for existence and action by a
    cause other than itself, which also is finite, and has a
    conditioned existence."

    **Not derivable unconditionally — explicit-hypothesis form
    (gaps.md §5)**. The demonstratio's route is: finite → mode
    (P4 + P25c, mechanised as row 1p28a) → not immediately, not
    mediately-in-P22's-sense (mechanised as row 1p28b) → therefore
    from an attribute through a *finite* modification → and that
    finite modification is the finite cause ("hæc causa sive hic
    modus"). The last two steps are fresh commitments the stated
    register does not derive, supplied as *separate* §5 hypotheses
    per the `hpersist`/`hpersistMed` pattern (a caller believing only
    one need not pay for the other):

    - `hfincover` — the finite-mode coverage: every finite thing
      follows from an attribute of God through some finite
      modification (`∃ y, finitaDeterminateExistens y ∧
      sequiturModificationeFinita x y`). The finite-side sibling of
      GAP-28's `hextcover` and GAP-24's `hcover`; the demonstratio's
      "Debuit ergo ex Deo vel aliquo ejus attributo sequi quatenus
      aliquo modo affectum consideratur" with the modification forced
      finite by the exclusion step — GAP-32, A39-candidate.
    - `hfinroute` — the finite-side order-of-reasons → causes bridge:
      a finite-modification follower is *caused* by the finite
      modification (`sequiturModificationeFinita x y → Cause y x`).
      The GAP-21 `hbridge` shape one level down; the demonstratio's
      own identification "hæc causa sive hic modus" — GAP-32,
      A40-candidate.

    Antecedent vocabulary: `finitaDeterminateExistens` (row
    ont-finitaDeterminateExistens; Def. II's `finitumInSuoGenere` is
    substance-only under GAP-2 — vacuous for modes — so the
    antecedent gets its own unconstrained field, the GAP-26 family).

    **What is NOT carried**: the otherness clause ("ab *alia* causa")
    — `Cause` is not assumed irreflexive, so `y ≠ x` is not derivable
    (the GAP-22 family). The full regress is packaged separately
    (rows 1p28c/1p28d) and costs nothing beyond this one-step. -/
theorem prop_28_onestep
    (hfincover : ∀ x : Thing, finitaDeterminateExistens x →
      ∃ y : Thing, finitaDeterminateExistens y ∧
        sequiturModificationeFinita x y)
    (hfinroute : ∀ x y : Thing, finitaDeterminateExistens x →
      sequiturModificationeFinita x y → Cause y x)
    (x : Thing) (hfin : finitaDeterminateExistens x) :
    ∃ y : Thing, finitaDeterminateExistens y ∧ Cause y x := by
  obtain ⟨y, hfiny, hseq⟩ := hfincover x hfin
  exact ⟨y, hfiny, hfinroute x y hfin hseq⟩

/-- Prop. XXVIII — the *full regress*: the infinite descent (audit
    row 1p28c).

    LA: *… et rursus hæc causa non potest etiam existere neque ad
    operandum determinari nisi ab alia quæ etiam finita est et
    determinatam habet existentiam, determinetur ad existendum et
    operandum et sic in infinitum.*
    EN (Elwes): "…and likewise this cause cannot in its turn exist,
    or be conditioned to act, unless it be conditioned for existence
    and action by another cause, which also is finite, and has a
    conditioned existence, and so on to infinity."

    A corollary of the one-step (row 1p28) by `Nat`-recursion plus
    `Classical.choice`: the chain `f` starts at `x` and each `f (n+1)`
    is a finite cause of `f n` — every link is delivered by the
    one-step commitment (the demonstratio's own "per eandem
    rationem", applied at each link), so the regress adds **no new
    commitment**: the §5 pricing is exactly P28's own (GAP-32).
    Consumes `wf_descent_chain` (row 1p28e). -/
theorem prop_28_regress
    (hfincover : ∀ x : Thing, finitaDeterminateExistens x →
      ∃ y : Thing, finitaDeterminateExistens y ∧
        sequiturModificationeFinita x y)
    (hfinroute : ∀ x y : Thing, finitaDeterminateExistens x →
      sequiturModificationeFinita x y → Cause y x)
    (x : Thing) (hfin : finitaDeterminateExistens x) :
    ∃ f : Nat → Thing, f 0 = x ∧ ∀ n : Nat,
      finitaDeterminateExistens (f n) ∧ Cause (f (n + 1)) (f n) := by
  obtain ⟨f, hf0, hfall⟩ :=
    wf_descent_chain _ _ (prop_28_onestep hfincover hfinroute) x hfin
  refine ⟨f, hf0, ?_⟩
  intro n
  have hfall' := hfall n
  rw [Nat.succ_eq_add_one] at hfall'
  exact hfall'

/-- Prop. XXVIII — the *non-well-foundedness* form (audit row 1p28d;
    the task's option (a), explored and landed in Lean CORE's
    `Init.WF`, no Mathlib).

    Reading: the descending chains of
    `fun a b => finitaDeterminateExistens a ∧ Cause a b` move from a
    thing to its finite cause; `WellFounded` of that relation would
    demand that every causal descent terminate — the regress
    (row 1p28c) denies it. So P28's content, read against the
    well-foundedness vocabulary, is that finite-mode causation is
    *not* well-founded.

    Mechanical finding (attempt-analysis, GAP-32): the refutation
    needs the *chain*, not merely predecessor-existence. Lean CORE's
    `Acc` is refutation-resistant — `∀ a, ∃ b, Rc b a` alone does not
    contradict `Acc` (accessibility is inductively defined and never
    bottoms out refutably without a ¬`Acc` seed); the chain refutes
    it through `Acc`'s own induction principle
    (`wf_chain_refutes_acc`, row 1p28f). Hence the chain form
    (row 1p28c) is the load-bearing intermediate, and the
    non-well-foundedness is *proved*, not asserted. Same §5 pricing
    as P28's own (GAP-32); no new commitment. -/
theorem prop_28_notWellFounded
    (hfincover : ∀ x : Thing, finitaDeterminateExistens x →
      ∃ y : Thing, finitaDeterminateExistens y ∧
        sequiturModificationeFinita x y)
    (hfinroute : ∀ x y : Thing, finitaDeterminateExistens x →
      sequiturModificationeFinita x y → Cause y x)
    (x : Thing) (hfin : finitaDeterminateExistens x) :
    ¬ WellFounded (fun a b : Thing =>
      finitaDeterminateExistens a ∧ Cause a b) := by
  obtain ⟨f, _, hfall⟩ :=
    wf_descent_chain _ _ (prop_28_onestep hfincover hfinroute) x hfin
  refine wf_notwf_of_chain (fun a b : Thing =>
    finitaDeterminateExistens a ∧ Cause a b) f ?_
  intro n
  exact ⟨(hfall (Nat.succ n)).1, (hfall n).2⟩

/-! ## Propositio XXVIII, Scholium — quoted, not formalised

  LA: *Cum quædam a Deo immediate produci debuerunt videlicet ea quæ
  ex absoluta ejus natura necessario sequuntur et alia mediantibus
  his primis quæ tamen sine Deo nec esse nec concipi possunt, hinc
  sequitur IÉ quod Deus sit rerum immediate ab ipso productarum causa
  absolute proxima, non vero in suo genere ut aiunt. Nam Dei effectus
  sine sua causa nec esse nec concipi possunt (per propositionem 15
  et corollarium propositionis 24). Sequitur IIÉ quod Deus non potest
  proprie dici causa esse remota rerum singularium nisi forte ea de
  causa ut scilicet has ab iis quas immediate produxit vel potius
  quæ ex absoluta ejus natura sequuntur, distinguamus. Nam per causam
  remotam talem intelligimus quæ cum effectu nullo modo conjuncta
  est. At omnia quæ sunt in Deo sunt et a Deo ita dependent ut sine
  ipso nec esse nec concipi possint.*
  EN (Elwes): "As certain things must be produced immediately by God,
  namely those things which necessarily follow from his absolute
  nature, through the means of these primary attributes, which,
  nevertheless, can neither exist nor be conceived without God, it
  follows, first, that God is the cause of those things which are
  immediately produced by him, in the same way as he is the cause of
  …" etc.

  The scholium's immediate/mediate distinction is mechanised
  vocabulary (rows ont-ImmediateInfiniteMode /
  ont-MediateInfiniteMode, the GAP-17 shells); the "causa absolute
  proxima, non vero in suo genere" and "causa remota" contrasts need
  causal-proximity machinery the base layer lacks — the GAP-22
  family. Quotation, not mechanisation. Registry row 1p28s (the
  1p19n pattern). -/

end prop_28_regress

end Ethica.Pars1

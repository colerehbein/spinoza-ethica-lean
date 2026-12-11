# Toolchain

Verified versions for this repository (macOS, arm64-apple-darwin23.6.0).

| Component | Version | Notes |
|---|---|---|
| elan | 4.5.0 | Installed via Homebrew (2026-12-10). |
| Lean | 4.13.0 (commit 6d22e0e5cc5a, Release) | Pinned by `lean-toolchain` to `leanprover/lean4:v4.13.0`; never upgrade mid-milestone. |
| Lake | 5.0.0-6d22e0e (Lean version 4.13.0) | Ships with the pinned toolchain; no separate install needed. |
| aesop | dropped (probed v4.13.0, rev 5f93489) | Probe failed to close probe proofs (evidence: `sameNature_symm` → `aesop made no progress`; `prop_2_via_def3` → `aesop: failed to prove the goal after exhaustive search`; `prop_1_substanceDisjointFromModes` → `unsolved goals`, and `aesop (add safe cases Substance, cases Mode)` → `cases builder: expected 'Substance' to be an inductive type or structure` since `Substance`/`Mode` are `def`s, not structures). Closing any target would require re-encoding, which is forbidden. Lean core tactic proofs stay. |

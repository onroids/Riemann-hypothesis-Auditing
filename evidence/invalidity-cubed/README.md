# Evidence for the rebuttal

**The Invalidity of “The Invalidity of “The Invalidity of Alpöge’s Proof of the Riemann Hypothesis””**

The [rebuttal](../../paper/invalidity_of_the_invalidity_of_the_invalidity.pdf) identifies five defects in general claims in the audit at commit `031e422e9d525df83ec160142e9d8fba51159b9f`. These examples do not refute RH, find a Lean defect, or model the released proof.

## Reproduce the counterexamples

With [elan](https://github.com/leanprover/elan) installed, run from the repository root:

```sh
elan toolchain install leanprover/lean4:v4.35.0
elan run leanprover/lean4:v4.35.0 lean evidence/invalidity-cubed/Counterexamples.lean
```

The checked toolchain reports:

```text
Lean (version 4.35.0, x86_64-unknown-linux-gnu, commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc, Release)
```

The run on 27 November 2026 returned exit code 0. [Counterexamples.out](Counterexamples.out) records the compiler output. All eleven declarations named in its axiom reports have no axiom dependencies. Only `Lean` is imported; Mathlib is not required.

| Objection | Checked examples |
| --- | --- |
| Weakening a premise to `True` is not vacuity | `true_imp_iff`, `not_true_imp_false` |
| A reflexivity proof need not have an empty cone | `named_reflexivity`, `padded_reflexivity`, and the printed constant references |
| Quantifying over predicates does not remove dependent premises | `generic_uses_property`, `cannot_drop_premise` |
| Same-proposition replacement does not establish dispensability | `consumes_proposition`, `proof_irrelevance` |
| Dependencies in one term do not establish necessity | `padded_truth`, `unpadded_truth` |

The file additionally illustrates a constant type `Alias` that unfolds to an implication. This qualifies the outer-type test without alleging a defect in the audit’s identification of the actual Mathlib statement.

The `run_cmd` block reads the environment and reports the constants appearing in selected types and values. It does not add unchecked declarations. Its output concerns syntactic references, not semantic necessity. In particular, `padded_reflexivity` uses `rfl`; its type and value refer to `chosenNumber`; that definition refers to `padding3`, whose chain reaches the three earlier padding theorems.

## Separate check of the compact RH edition

[compact-verification.json](compact-verification.json) is a compact receipt of the earlier local check of `lsernau/grh-lean@72fead102f663d5c7a407964a13dc0cf9d977207`, using Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` and Lean 4.35.0. The source was unmodified.

The build passed in 36m 32s. All five main theorems had only `propext`, `Classical.choice`, and `Quot.sound` as axiom dependencies. Stock Lean kernel replay accepted all 794 project modules in 19m 56s. Direct use of `@riemannHypothesis` at Mathlib’s RH type and at the explicit zeta-zero statement also compiled. Dependencies were obtained from the official pinned cache; this was not an independent rebuild of all Mathlib.

To repeat the build and axiom audit in that repository, use its documented commands in `grh-compact/`:

```sh
lake exe cache get
lake build
lake env lean scripts/PrintAxioms.lean
```

For module replay, invoke `lake env leanchecker MODULE` on every module listed by `src/**/*.lean`, with bounded process concurrency. The recorded run used four processes, each with `LEAN_NUM_THREADS=1`. `leanchecker` also checks any submodules under a named module prefix, so some declarations may be replayed more than once.

This receipt concerns the later compact edition. It does not reproduce Zeng’s check of the original 61.57 GB export. That original check has not been rerun for this rebuttal.

## Files and provenance

- `Counterexamples.lean`: new Lean examples and constant-reference inspection.
- `Counterexamples.out`: compiler output, excluding only the local job-launcher banner.
- `compact-verification.json`: the compact-edition receipt described above.
- `SHA256SUMS`: hashes of those three files.
- `../../paper/invalidity_of_the_invalidity_of_the_invalidity.html`: self-contained editable manuscript.
- `../../paper/invalidity_of_the_invalidity_of_the_invalidity.pdf`: the checked A4 rendering.

The HTML embeds its print stylesheet. It can be printed by a Chromium-compatible browser with A4 paper, scale 100%, browser headers/footers disabled, and CSS page margins honoured. The distributed PDF was rendered in Chromium and checked page by page.

The paper under review and its original evidence remain unchanged.

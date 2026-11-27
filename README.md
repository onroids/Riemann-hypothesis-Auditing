# The Invalidity of “The Invalidity of “The Invalidity of Alpöge’s Proof of the Riemann Hypothesis””

A logical audit of the audit of the vacuous-witness objection to the Lean formalization.

**Paper (PDF): [paper/invalidity_of_the_invalidity_of_the_invalidity.pdf](paper/invalidity_of_the_invalidity_of_the_invalidity.pdf)** · audit date 27 November 2026

---

Zijian Zeng’s *The Invalidity of “The Invalidity of Alpöge’s Proof of the Riemann Hypothesis”* argues that J. L. Nielsen’s observations about vacuous geometric witnesses do not establish that the release contains no proof of RH. It supports this assessment with kernel checks, dependency counts, and claims about what universally quantified consumers can use.

This repository audits **that argument**. Its claims about vacuity, reflexivity, replacement, and dependency are themselves mathematical claims. They are not certified by checking the proof they describe.

## Result

| Question | Answer |
|---|---|
| Are Zeng’s observations about Nielsen’s observations about the code true? | **Largely yes.** The distinction between a closed RH theorem and a theorem assuming RH is correct. The general rules used to interpret the dependency graph and the consumers are not. |
| Does the conclusion that “The conclusion “the release contains no proof of RH” does not follow” follow? | **The replacement and dependency arguments do not establish it.** Their intermediate conclusions fail the counterexamples below. The separate conditional argument from an accepted closed proof remains valid. |

Why the audit’s inferences do not follow:

1. **Weakening a hypothesis is not making it impossible.** Section 5.1 groups these cases together. But `False → P` says nothing about whether `P` holds, whereas `True → P` proves `P`. The audit’s proposition about vacuity is false as stated.
2. **Reflexivity does not imply an empty dependency cone.** Section 5.3 makes that claim. A theorem `namedNumber = namedNumber := rfl` refers to `namedNumber`; that definition can refer to arbitrarily many project theorems. A large cone does not exclude reflexivity.
3. **A universal quantifier does not erase dependent premises.** Section 5.5 infers that a lemma proved for every predicate cannot use any property of that predicate. Yet `∀ Γ : Nat → Prop, Γ 0 → Γ 0` is proved uniformly and still requires `Γ 0`. Substitution changes the obligation; it does not discharge it.
4. **The replacement test also accepts an assumed conclusion.** Section 5.5 proposes replacing an input by another input of the same type as a test of reliance on its content. The function `P → P` passes: any proof of `P` can replace any other. It still needs a proof of `P`. In Lean, proof irrelevance makes same-proposition proof replacement automatic, even for an essential premise.
5. **A count of references is not a proof of necessity or non-vacuity.** The audit moves from 636,383 theorem dependencies in a particular witness to a claim about what inhabiting its type takes. A padded proof of `True` can have as many theorem references as desired while `True.intro` proves the same proposition. Section 9’s admission that references need not be essential does not repair the inference in Section 5.5.

The failure of Nielsen’s example to model the release does not validate these rules. The following example does model the audit’s proposed replacement test:

```lean
theorem consumes_proposition (P : Prop) (h : P) : P := h
```

For `P := RiemannHypothesis`, every proof of RH is a valid replacement for `h`. No such replacement supplies the missing proof. A test that also accepts the case it is supposed to distinguish cannot establish the distinction.

## What the audit of the audit establishes

The dependency-count argument for non-vacuity and the replacement argument for dispensability are invalid. A kernel replay of the RH development does not check either argument. The audit’s source-specific inspection may establish facts that these general rules cannot; those facts must be justified by that inspection.

The conditional claim about the final theorem is a different argument: if a sound checker accepts a closed proof of the intended RH statement from the stated axioms, then that statement has been derived from those axioms. Nothing above refutes that implication. An invalid argument in a defense does not make the defended theorem false, just as a true defended theorem does not make every argument in its defense valid.

## How it was checked

The audit’s [Section 5](https://github.com/ArtificialZeng/Riemann-hypothesis-Auditing/blob/031e422e9d525df83ec160142e9d8fba51159b9f/paper/sec5_inference.tex), [limitations](https://github.com/ArtificialZeng/Riemann-hypothesis-Auditing/blob/031e422e9d525df83ec160142e9d8fba51159b9f/paper/sec8_limits.tex), and [addendum](https://github.com/ArtificialZeng/Riemann-hypothesis-Auditing/blob/031e422e9d525df83ec160142e9d8fba51159b9f/paper/sec10_addendum.tex) were compared with explicit Lean counterexamples. The examples compile with Lean 4.35.0, import only `Lean`, and all eleven declarations in the recorded axiom reports have no axiom dependencies. Source, output, hashes, and reproduction commands are in [the evidence directory](evidence/invalidity-cubed/README.md).

A separate [verification receipt](evidence/invalidity-cubed/compact-verification.json) records a successful build and stock-kernel replay of the later compact RH edition. It concerns that edition, not a rerun of the original export audit.

## Limits

The counterexamples refute the audit’s stated general rules. They do not show that the release’s actual inequalities are reflexive or that its actual consumers have an undischarged hypothesis. The original 61.57 GB export check has not been repeated here. Mathematical interpretation, statement fidelity, and checker correctness remain distinct questions.

## Sources and evidence

- [The paper under review](paper/invalidity_of_the_invalidity.pdf), at upstream revision `031e422`.
- [The upstream repository](https://github.com/ArtificialZeng/Riemann-hypothesis-Auditing/tree/031e422e9d525df83ec160142e9d8fba51159b9f), including its original README and evidence.
- [This rebuttal](paper/invalidity_of_the_invalidity_of_the_invalidity.pdf) and its [editable source](paper/invalidity_of_the_invalidity_of_the_invalidity.html).
- [New counterexamples and reproduction](evidence/invalidity-cubed/README.md).

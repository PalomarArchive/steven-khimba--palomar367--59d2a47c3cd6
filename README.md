# Erdős Problem 367(i) in Lean

For a positive integer `m`, let `B(m)` be the product of the full prime powers
in `m` whose exponents are at least two.  This project proves that for every
fixed positive integer `k`,

`B(n) B(n+1) ... B(n+k-1) ≤ n^(2+e(n))`,

where `e(n)` tends to zero.

[Challenge.lean](Challenge.lean) states the definition and theorem
independently. [Solution.lean](Solution.lean) proves the same theorem, while
[comparator.json](comparator.json) asks Palomar to compare the theorem types.

## Proof outline

The product of the powerful parts of finitely many nonzero integers divides
their product and is itself powerful.  It is therefore at most the powerful
part of the full product.  For blocks of length at least three, the proof uses
the submitted proof of Erdős 935(i) with exponent `1/r`, then raises the bound
to the natural-number power `r`.  The cases of length one and two are handled
directly.  A credited Left to Solve bridge constructs

`e(n) = max 0 (log(P(n))/log(n) - 2)`

and proves that it tends to zero from the integer-power bounds.

The internal `Support935` module contains the complete proof used as input.
The final theorem has no conjectural hypothesis.  Its prior audit reported
only `propext`, `Classical.choice`, and `Quot.sound`.

The target type was separately checked by definitional equality against Formal
Conjectures at commit `9097e2f90e66d2f6244209cb1c07f7120d17ec53`.
See [formalization.yaml](formalization.yaml) and [NOTICE](NOTICE) for detailed
provenance, AI use, contributor credits, licences, and limitations.

Run `lake build Challenge Solution` with the pinned Lean toolchain.  Palomar's
mechanical workflow performs the authoritative rebuild, Comparator check, and
axiom audit for the submitted snapshot.

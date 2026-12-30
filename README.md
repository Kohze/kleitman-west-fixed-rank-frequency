# The frequency of signed-order failures at every fixed rank

**Robin Gounder** (Vaionex Corporation) and **Samuel Schmidt** (Vaionex Corporation and Cornell University)  
Research preprint · 30 December 2026 · [v1.1.0](https://github.com/Kohze/kleitman-west-fixed-rank-frequency/releases/tag/v1.1.0) · [Correspondence](mailto:robin@vaionex.com)

[PDF](https://github.com/Kohze/kleitman-west-fixed-rank-frequency/releases/download/v1.1.0/The-Frequency-of-Signed-Order-Failures-at-Every-Fixed-Rank.pdf) · [LaTeX](https://github.com/Kohze/kleitman-west-fixed-rank-frequency/blob/v1.1.0/The-Frequency-of-Signed-Order-Failures-at-Every-Fixed-Rank.tex) · [BibTeX](https://github.com/Kohze/kleitman-west-fixed-rank-frequency/blob/v1.1.0/The-Frequency-of-Signed-Order-Failures-at-Every-Fixed-Rank.bib) · [Download all files](https://github.com/Kohze/kleitman-west-fixed-rank-frequency/releases/download/v1.1.0/The-Frequency-of-Signed-Order-Failures-at-Every-Fixed-Rank-source.zip)

For every fixed rank r at least three, we derive an asymptotic formula of order n to the power r−1/3 for the number of cardinalities in the Johnson graph having no optimal signed lexicographic segment. An explicit recurrence for the coefficient separates failures inherited from the preceding rank and new ones near complete families.

The argument uses fixed-rank asymptotics and the companion papers on exact dense recursion, near-complete families and triples. The threshold on dimension is asymptotic and depends on rank. The coefficient is not asserted to apply to growing ranks.

## Changes in v1.1.0

Links the fixed-rank frequency argument to the revised companion papers. [Previous edition](https://github.com/Kohze/kleitman-west-fixed-rank-frequency/releases/tag/v1.0.0).

## Formal checks

The checks cover selected spectral identities, contact counts, insertion comparisons and cubic terms. The concentration and limiting arguments and the full theorems are written proofs.

[AllFrequency.lean](https://github.com/Kohze/kleitman-west-fixed-rank-frequency/blob/v1.1.0/lean/AllFrequency.lean) (19)

The [Lean log](https://github.com/Kohze/kleitman-west-fixed-rank-frequency/blob/v1.1.0/evidence/lean.txt) records 19 axiom reports, module source hashes and the kernel replay. The formalized declarations cover selected steps.

## Reproduce the checks

First check the unmodified source archive from its top-level directory with `python -B verify.py`. This verifies the manifest and the recorded reports. Use a fresh copy for the remaining commands because some regenerate files. Use Python 3.11 with assertions enabled. The numerical checks use only the standard library.

```text
python -B checks/allfreq.py
```

The program bounds the integral coefficients for ranks three through nine in integer arithmetic and checks contact counts for model families.

To repeat the kernel replay, use Lean 4.34.1 with a [built Mathlib checkout](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612) including dependencies in .lake/packages. The optional argument `--prefix` accepts the Lean installation directory containing bin.

```text
python -B checks/replay.py --mathlib PATH_TO_BUILT_MATHLIB
```

## Build the paper

Run the following command three times with a TeX installation including newtx and microtype.

```text
pdflatex -interaction=nonstopmode -halt-on-error The-Frequency-of-Signed-Order-Failures-at-Every-Fixed-Rank.tex
```

## Generative AI disclosure

OpenAI Codex contributed substantially to the mathematical development, checking, literature search, writing, formalization and numerical tests. This preprint awaits independent mathematical and author review.

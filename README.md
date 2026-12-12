# Rado’s boundedness conjecture fails in 32 variables

**Lynn Hughes** · Lean 4.35.0 · Apache-2.0

[Green’s Problem 21](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#problem.21)
asks whether the number of colours needed to avoid monochromatic solutions
of a homogeneous linear equation can be bounded solely in terms of the number
of variables, provided no nonempty subset of its coefficients sums to zero.

## Results

* **Green21.unbounded_32** gives, for every proposed bound r, a row of
  32 integer coefficients with no nonempty zero subsum whose least avoiding
  colour count exceeds r. The row can depend on r. Each row admits a finite
  avoiding colouring.
* **Green21.not_green_21** rules out any bound B depending only on the
  number of variables. Apply the first result with r = B(32).

The variables are positive integers. Repeated values are allowed. The
colouring is defined on all natural numbers, but its value at zero has no
effect. The proof does not determine the smallest possible failing arity.

## Reading the proof

[Challenge.lean](Challenge.lean) states both results independently.
[Solution.lean](Solution.lean) contains the entire proof. The two modules
share only their Mathlib dependency and are built separately.

1. Section 1 constructs four coefficient pairs, each repeated four times.
   Algebraic independence rules out vanishing subsums for sufficiently large
   parameters.
2. Sections 2–6 use a finite cyclic group, Fourier concentration and a
   fixed-point argument to detect the shifts forced by an avoiding colouring.
3. Sections 7–10 compress the resulting integer relations and derive a
   contradiction. The main family theorem is GreenNeg.force_family.
4. Section 11 constructs a finite avoiding colouring for every row under
   consideration, so the infimum defining minColours is attained. It then
   reindexes the construction by Fin 32 and proves both advertised claims.

## Reproduce the checks

With [Elan](https://github.com/leanprover/elan) installed, run from this directory.

```sh
lake exe cache get
lake build
```

For the [Palomar](https://palomar-registry.org/how-to-submit) comparison,
use Linux with bubblewrap and user namespaces enabled.

```sh
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
bash scripts/verify-comparator.sh
```

The two deliberate proof holes occur only in the Challenge. Both definitions
have bodies. Comparator checks both theorems and their dependencies against
the three standard axioms. The verification script also invokes NanoDa and
con-ron. For a public submission use the repository root and default paths
at [Palomar intake](https://submit.palomar-registry.org/).

## Provenance and review

The two definitions and positive question come from [Formal Conjectures,
revision 9c07ad1](https://github.com/google-deepmind/formal-conjectures/blob/9c07ad104a66d835e6318480010d5c17f940adec/FormalConjectures/GreensOpenProblems/21.lean).
The second theorem negates that question. The proof was developed with
Codex agents and ported from the original Lean 4.33.1 development.
Lynn Hughes directed the work. No independent human review is claimed.
See [formalization.yaml](formalization.yaml) for attribution and scope.

The checks in scripts/ and the Apache-2.0 license come from the
[Palomar starter](https://github.com/PalomarRegistry/PalomarTemplate/tree/2891de4c48955af824969a263d31b25e7a9a1406).

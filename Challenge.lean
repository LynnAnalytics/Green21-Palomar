/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib

@[expose] public section

/-!
# Green 21. Failure of Rado’s boundedness conjecture

A row fails Rado’s condition when no nonempty subset of the coefficients sums
to zero. For such a row, minColours counts the fewest colours needed to avoid
a monochromatic solution in positive integers. Entries may repeat.

The two definitions follow Formal Conjectures at revision
9c07ad104a66d835e6318480010d5c17f940adec. The second claim negates Green 21.
-/

namespace Green21

def RadoCondition {k : ℕ} (a : Fin k → ℤ) : Prop :=
  ∃ I : Finset (Fin k), I.Nonempty ∧ ∑ i ∈ I, a i = 0

noncomputable def minColours {k : ℕ} (a : Fin k → ℤ) : ℕ :=
  sInf {r | ∃ col : ℕ → Fin r, ∀ x : Fin k → ℕ, (∀ i, 0 < x i) →
    (∀ i j, col (x i) = col (x j)) → ∑ i, a i * x i ≠ 0}

end Green21

namespace Green21

/-- Every proposed colour bound fails already for some 32-variable row. -/
theorem unbounded_32 (r : ℕ) :
    ∃ a : Fin 32 → ℤ, ¬ RadoCondition a ∧ r < minColours a := by
  sorry

/-- Negation of the proposition in Formal Conjectures, Green's Problem 21. -/
theorem not_green_21 :
    ¬ (∃ B : ℕ → ℕ, ∀ (k : ℕ) (a : Fin k → ℤ),
      ¬ RadoCondition a → minColours a ≤ B k) := by
  sorry

end Green21

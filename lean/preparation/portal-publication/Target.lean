import Mathlib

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

/-!
Adapted from `FormalConjectures/ErdosProblems/724.lean` and
`FormalConjecturesForMathlib/Combinatorics/LatinSquare.lean` at commit
`9bc65daced6ad17f08f3fada894af359ce75c38b` of Formal Conjectures.
The definitions used by the conjecture are self-contained here, and the
original theorem statement is exposed as the publication's proposition.
-/

/-- A square with symbols in `Fin n` and no repeated symbol in any row or column. -/
structure Erdos724.LatinSquare (n : ℕ) where
  mat : Matrix (Fin n) (Fin n) (Fin n)
  row_injective : ∀ i, Function.Injective (mat i)
  col_injective : ∀ j, Function.Injective (mat.transpose j)

/-- The ordered pair of symbols determines its cell in two superimposed squares. -/
def Erdos724.IsOrthogonal {n : ℕ} (L M : Erdos724.LatinSquare n) : Prop :=
  Function.Injective fun p : Fin n × Fin n => (L.mat p.1 p.2, M.mat p.1 p.2)

/-- The maximum size of a pairwise orthogonal set of Latin squares of order `n`. -/
noncomputable def Erdos724.maxMOLS (n : ℕ) : ℕ :=
  sSup {k : ℕ | ∃ S : Finset (Erdos724.LatinSquare n), S.card = k ∧
    (S : Set (Erdos724.LatinSquare n)).Pairwise Erdos724.IsOrthogonal}

open Filter

/-- Erdős's square-root lower bound for all sufficiently large orders. -/
def wishpool_target_prop : Prop :=
  ∃ c > (0 : ℝ), ∀ᶠ n : ℕ in atTop, c * Real.sqrt (n : ℝ) ≤ (Erdos724.maxMOLS n : ℝ)

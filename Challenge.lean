import Mathlib

local notation "ℤ[i]" => GaussianInt

namespace GaussianPercolation

noncomputable def gnorm (z : ℤ[i]) : ℝ := ‖(z : ℂ)‖

def S : Set ℤ[i] := {z | z ≠ 0 ∧ Squarefree z}

theorem one_mem_S : (1 : ℤ[i]) ∈ S := ⟨one_ne_zero, squarefree_one⟩

def root : S := ⟨1, one_mem_S⟩

lemma gnorm_sub_comm (z w : ℤ[i]) : gnorm (z - w) = gnorm (w - z) := by
  rw [gnorm, gnorm, GaussianInt.toComplex_sub, GaussianInt.toComplex_sub]
  have h : ((z : ℂ) - (w : ℂ)) = -((w : ℂ) - (z : ℂ)) := by ring
  rw [h, norm_neg]

def G (D : ℕ) : SimpleGraph S where
  Adj z w := z ≠ w ∧ gnorm (((z : S) : ℤ[i]) - ((w : S) : ℤ[i])) ≤ (D : ℝ)
  symm := ⟨fun z w ⟨hne, hle⟩ => ⟨hne.symm, by rw [gnorm_sub_comm]; exact hle⟩⟩
  loopless := ⟨fun z h => h.1 rfl⟩

def comp (D : ℕ) : Set S := {z | (G D).Reachable root z}

theorem exists_infinite_component : ∃ D : ℕ, 1 ≤ D ∧ (comp D).Infinite := by
  sorry

theorem exists_unbounded_reachable :
    ∃ D : ℕ, 1 ≤ D ∧ ∀ R : ℝ, ∃ z : S, z ∈ comp D ∧ R < gnorm ((z : S) : ℤ[i]) := by
  sorry

end GaussianPercolation

import SphericalDesigns.Forcing.Limits

/-! Cut the infinite convolution only after extending the sources
by zero. This allows bounds independent of the lattice length. -/
namespace SphericalDesigns.Construction.Window
open Finset Counts Bridge Multipliers Latitude.Kernel
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 65536

def tail (M : ℝ) (J : ℕ) := 2*M/(11*(J:ℝ)^11)

lemma cut {D : ℤ → ℂ} {M B x : ℝ} {F : ℤ → ℝ}
    (d : Transform.Tail D M) (hx : HasSum F x) (b : 0 ≤ B)
    (hF : ∀ l, |F l| ≤ ‖D l‖*B) {J : ℕ} (p : 124 ≤ J)
    (m : ℕ) (σ : ℕ → ℤ) (inj : Function.Injective σ)
    (pick : ∀ l, |l| ≤ (J:ℤ) → F l ≠ 0 → ∃ j < m, σ j = l) :
    |x-∑ j ∈ range m, F (σ j)| ≤ tail M J * B := by
  obtain ⟨a,v⟩ := d.farBound J p
  have e := hasSum_sum (s:=range m) (f:=fun (j : ℕ) (l : ℤ) =>
    if l=σ j then F (σ j) else 0) (fun j _ => hasSum_ite_eq (σ j) (F (σ j)))
  rw [←Real.norm_eq_abs]
  refine ((hx.sub e).norm_le_of_bounded (a.hasSum.mul_right B) ?_).trans
    (mul_le_mul_of_nonneg_right v b)
  intro l
  dsimp only
  rw [Real.norm_eq_abs]
  by_cases u : ∃ j < m, σ j=l
  · obtain ⟨j,h,rfl⟩ := u
    rw [sum_eq_single_of_mem j (mem_range.mpr h)]
    · rw [if_pos rfl,sub_self,abs_zero,far]
      split <;> positivity
    · intro k _ ne
      exact if_neg (fun z => ne (inj z.symm))
  rw [sum_eq_zero (fun j h => if_neg (show ¬ l=σ j from
    fun z => u ⟨j,mem_range.mp h,z.symm⟩)),sub_zero,far]
  split
  · exact hF l
  · rename_i t
    have z : F l = 0 := by_contra fun q => u (pick l (le_of_not_gt t) q)
    rw [z,abs_zero,zero_mul]

lemma cut_empty {D : ℤ → ℂ} {M B x : ℝ} {F : ℤ → ℝ}
    (d : Transform.Tail D M) (hx : HasSum F x) (b : 0 ≤ B)
    (hF : ∀ l, |F l| ≤ ‖D l‖*B) {J : ℕ} (p : 124 ≤ J)
    (z : ∀ l, |l| ≤ (J:ℤ) → F l = 0) : |x| ≤ tail M J * B := by
  simpa only [range_zero,sum_empty,sub_zero] using
    cut d hx b hF p 0 (fun j => j) Nat.cast_injective (fun l h a => (a (z l h)).elim)

variable {n r : ℕ} {a b : ℤ}

lemma no_wrap (h : |a-b| < (2*n+1:ℕ)) (q : (a : Cycle n) = b) : a = b := by
  have t := (ZMod.intCast_eq_intCast_iff_dvd_sub ..).mp q.symm
  by_contra ne
  exact (not_le.mpr h) (Int.le_of_dvd (abs_pos.mpr (sub_ne_zero.mpr ne)) ((dvd_abs ..).mpr t))

lemma val_int (l : 0 ≤ a) (u : a < (2*n+1:ℕ)) : (a:Cycle n).val = a.toNat := by
  rw [←Int.toNat_of_nonneg l] at *
  rw [Int.cast_natCast,ZMod.val_natCast_of_lt (by omega),Int.toNat_natCast]

lemma source_value (v : Fin r → ℝ) (hr : r ≤ 2*n+1) (j : Fin r) :
    extend v (j.val:Cycle n) = v j := by
  have h : (j.val:Cycle n).val = j.val := ZMod.val_natCast_of_lt (by omega)
  unfold extend
  simp [h,j.isLt]

lemma support (v : Fin r → ℝ) (a : Cycle n) (h : extend v a ≠ 0) :
    ∃ d < r, a = (d:Cycle n) := by
  rw [extend] at h
  split at h
  · exact ⟨a.val,by assumption,(ZMod.natCast_zmod_val _).symm⟩
  · contradiction

end
end SphericalDesigns.Construction.Window

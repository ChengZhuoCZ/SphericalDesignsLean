import SphericalDesigns.Bridge.Kernels

/-! Direct infinite convolution on the integer line with a periodically
repeated source, extended by zero on the unused residues. -/
namespace SphericalDesigns.Construction.Bridge
open Real Finset Counts Latitude Kernel Operator
noncomputable section
set_option maxHeartbeats 1300000
variable {n r : ℕ} {c : Coeff} {f : ℝ → Pair}

def extend (v : Fin r → ℝ) (a : Cycle n) : ℝ :=
  if h : a.val < r then v ⟨a.val,h⟩ else 0

lemma extend_le {v : Fin r → ℝ} {M : ℝ} (m : 0 ≤ M) (h : ∀ j, |v j| ≤ M) (a : Cycle n) :
    |extend v a| ≤ M := by
  unfold extend
  split
  · exact h _
  · rwa [abs_zero]

lemma column_hasSum (h : Series c f) (b : Bool) (a : Cycle n) (j : ℕ) :
    HasSum (fun l : ℤ => if a-(l:Cycle n) = (j : Cycle n) then (c b l).re else 0)
      (column n c j b a) := by
  have e (l : ℤ) : (2*n+1:ℤ) ∣ l-((a.val:ℤ)-j) ↔ a-(l:Cycle n) = (j : Cycle n) := by
    rw [← Nat.cast_ofNat (R:=ℤ) (n:=2),← Nat.cast_mul,← Nat.cast_add_one,
      ← ZMod.intCast_eq_intCast_iff_dvd_sub]
    rw [Int.cast_sub,Int.cast_natCast,Int.cast_natCast,ZMod.natCast_zmod_val,sub_eq_iff_eq_add,
      sub_eq_iff_eq_add,add_comm (l:Cycle n)]
  have p : Summable (fun l : ℤ => if (2*n+1:ℤ) ∣ l-((a.val:ℤ)-j) then c b l else 0) := by
    apply Summable.of_norm_bounded (h.absSum b)
    intro l
    split <;> simp
  refine (Complex.hasSum_re p.hasSum).congr_fun ?_
  intro l
  simp only [e]
  split <;> rfl

lemma Series.infinite (h : Series c f) (hr : r ≤ 2*n+1) (v : Fin r → ℝ)
    (b : Bool) (a : Cycle n) :
    HasSum (fun l : ℤ => (c b l).re * extend v (a-(l:Cycle n))) (Bridge.convolve n r c v b a) := by
  rw [convolve_eval]
  have t := hasSum_sum (s:=univ) (f:=fun (j : Fin r) (l : ℤ) =>
     (if a-(l:Cycle n) = (j.val : Cycle n) then (c b l).re else 0) * v j)
    (fun j _ => (column_hasSum h b a j.val).mul_right (v j))
  refine t.congr_fun ?_
  intro l
  have e (j : Fin r) : (a-(l:Cycle n) = (j.val : Cycle n)) ↔ (a-(l:Cycle n):Cycle n).val = j.val := by
    have p : (j.val:Cycle n).val = j.val := ZMod.val_natCast_of_lt (by omega)
    exact ⟨fun z => by rw [z,p],fun z => by rw [←z,ZMod.natCast_zmod_val]⟩
  simp only [e,ite_mul,zero_mul]
  unfold extend
  split
  · next z =>
    let j : Fin r := ⟨_,z⟩
    rw [sum_eq_single j]
    · rw [if_pos (show _ = j.val from rfl)]
    · intro x _ ne
      exact if_neg (fun u => ne (Fin.ext u.symm))
    · simp
  · next z =>
    rw [mul_zero]
    symm
    apply sum_eq_zero
    intro j _
    rw [if_neg (by omega)]

lemma Series.bound (h : Series c f) (hr : r ≤ 2*n+1) {v : Fin r → ℝ}
    {M : ℝ} (m : 0 ≤ M) (hv : ∀ j, |v j| ≤ M) (b : Bool) (a : Cycle n) :
    |Bridge.convolve n r c v b a| ≤ (∑' l : ℤ, ‖c b l‖) * M := by
  rw [← Real.norm_eq_abs]
  refine (h.infinite hr v b a).norm_le_of_bounded ((h.absSum b).hasSum.mul_right M) ?_
  intro l
  rw [Real.norm_eq_abs,abs_mul]
  exact mul_le_mul (Complex.abs_re_le_norm _) (extend_le m hv _) (abs_nonneg _) (norm_nonneg _)

end
end SphericalDesigns.Construction.Bridge

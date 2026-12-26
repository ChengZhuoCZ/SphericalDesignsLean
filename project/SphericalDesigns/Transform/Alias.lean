import SphericalDesigns.Transform.Middle

/-! Sampling error at 512 abscissae, with physical Fourier sign. Only
the estimates at |k| ≥ 125 are used, including for the compact pulse. -/
namespace SphericalDesigns.Construction.Transform
open Real Finset Latitude.Kernel Latitude.Kernel.Operator
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1500000

def Tail (c : ℤ → ℂ) (M : ℝ) := ∀ j, 125 ≤ |j| → ‖c j‖ ≤ M/|(j:ℝ)|^12

variable {f : ℝ → ℂ} {c : ℤ → ℂ} {M : ℝ} {k : ℤ}

lemma Tail.nonneg (d : Tail c M) : 0 ≤ M := by
  have v := (norm_nonneg _).trans (d 125 (by decide))
  rw [le_div_iff₀ (by norm_num),zero_mul] at v
  exact v

lemma Tail.farBound (d : Tail c M) (J : ℕ) (p : 124 ≤ J) :
    Summable (far c J) ∧ (∑' j, far c J j) ≤ 2*M/(11*(J:ℝ)^11) := by
  let v := fun j => if 125 ≤ |j| then c j else 0
  have a (j : ℤ) (_ : j ≠ 0) : ‖v j‖ ≤ M/|(j:ℝ)|^12 := by
    unfold v
    split
    · exact d _ (by assumption)
    · rw [norm_zero]
      exact div_nonneg d.nonneg (by positivity)
  have e : far c J = far v J := by
    funext j
    unfold far
    split
    · rename_i h
      simp only [v,if_pos (show 125 ≤ |j| by omega)]
    · rfl
  rw [e]
  exact far_sum (absolute a) J (by omega) d.nonneg a

def err (M : ℝ) := 2*M/(11*380^11)

lemma alias_bound (hf : Continuous f) (ha : Summable (fun k => ‖physCoeff f k‖))
    (d : Tail (physCoeff f) M) (q : |k| ≤ 128) :
    ‖sample f hf 512 k-physCoeff f k‖ ≤ err M := by
  have hs : Summable (fun k => ‖coeff f k‖) := by
    simpa only [Function.comp_def,physCoeff,neg_neg] using ha.comp_injective (neg_injective (G:=ℤ))
  have h := (exact_alias hf hs 512 (by decide) k).sub (hasSum_ite_eq k (physCoeff f k))
  obtain ⟨p,v⟩ := d.farBound 380 (by decide)
  refine (h.norm_le_of_bounded p.hasSum ?_).trans ?_
  · intro j
    change ‖(if ((512:ℕ):ℤ) ∣ j-k then physCoeff f j else 0) -
      (if j=k then physCoeff f k else 0)‖ ≤ far (physCoeff f) 380 j
    by_cases z : j=k
    · subst j;simp [far];split <;> simp [norm_nonneg]
    rw [if_neg z]
    split
    · rename_i a
      have b := Int.le_of_dvd (abs_pos.mpr (sub_ne_zero.mpr z)) ((dvd_abs ..).mpr a)
      have r := abs_sub_le j 0 k
      simp only [sub_zero,zero_sub,abs_neg] at r
      rw [far,if_pos (show ((380:ℕ):ℤ) < |j| by omega),sub_zero]
    · unfold far;split <;> simp [norm_nonneg]
  · simpa only [err,Nat.cast_ofNat] using v

lemma sample_eq (hf : Continuous f) (k : ℤ) :
    (sample f hf 512 k).re = dft (fun j => blendF f (Stencil.grid j)) k := by
  have a : (512:ℂ)⁻¹ = (((512:ℝ)⁻¹:ℝ):ℂ) := by push_cast;rfl
  unfold sample dft
  rw [Nat.cast_ofNat,a,Complex.re_ofReal_mul,Complex.re_sum,←div_eq_inv_mul]
  apply congrArg (fun y : ℝ => y / 512)
  apply sum_congr rfl
  intro j hj
  have h := Stencil.range_grid (mem_range.mp hj)
  rw [Nat.cast_ofNat,←Stencil.on_circle,period_on hf (abs_le.mp h)]
  rfl

lemma Tail.approx (d : Tail (physCoeff f) M) (hf : Continuous f)
    (ha : Summable (fun k => ‖physCoeff f k‖)) (q : |k| ≤ 128) :
    |(physCoeff f k).re - dft (fun j => blendF f (Stencil.grid j)) k| ≤ err M := by
  rw [←sample_eq hf,abs_sub_comm,←Complex.sub_re]
  exact (Complex.abs_re_le_norm _).trans (alias_bound hf ha d q)

end
end SphericalDesigns.Construction.Transform

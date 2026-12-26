import SphericalDesigns.Transform.Precision

namespace SphericalDesigns.Construction.Transform
open Real Finset Stencil SphericalDesigns.VerifiedDot
noncomputable section
set_option maxHeartbeats 1300000

def product (X Y : ℕ) : ℤ :=
  packedDot 160 (2^64) (2^56) 512 (takeWords 160 512 65 0 X) (takeWords 160 512 57 0 Y)

lemma reverse (X : ℕ) :
    takeWords 160 512 65 0 X = revWord (2^160) (fun i => lane 160 65 X (511-i)) 512 := by
  rw [takeWords_eq (by decide : 0 < 160) _ (by decide : 65 ≤ 160),word_sum,rev_sum]
  rw [←sum_range_reflect _ 512]
  simp

lemma product_exact (X Y : ℕ) :
    product X Y = ∑ j ∈ range 512, limb X (511-j) * raw Y j := by
  have h : Fits 160 (2^64) (2^56) 512 := by decide +kernel
  have l (i : ℕ) : lane 160 65 X (511-i) ≤ 2*2^64 := by
    exact (lane_lt ..).le.trans (by decide)
  have r (i : ℕ) : lane 160 57 Y i ≤ 2*2^56 := by
    exact (lane_lt ..).le.trans (by decide)
  rw [product,reverse,takeWords_eq (by decide : 0 < 160) _ (by decide : 57 ≤ 160)]
  simpa only [limb,raw,signedLane,add_zero,Nat.cast_pow,Nat.cast_ofNat] using
    packed_exact (f:=fun i => lane 160 65 X (511-i)) (g:=lane 160 57 Y) h
      (fun i _ => l i) (fun i _ => r i)

def total (r : Rot) (X : Stream) := product r.x X.re - product r.y X.im
def mean (r : Rot) (X : Stream) := (total r X:ℝ)/(512*10^33)

lemma mean_eq (r : Rot) (X : Stream) :
    mean r X = (∑ j ∈ range 512, (X.value j * weight r j).re) / 512 := by
  rw [mean,total,product_exact,product_exact,←sum_sub_distrib,Int.cast_sum,sum_div,sum_div]
  refine sum_congr rfl (fun j _ => ?_)
  simp only [Complex.mul_re,Stream.value,scalar,weight,Rot.value,center,Int.cast_sub,Int.cast_mul]
  ring

def dft (v : ℕ → ℂ) (k : ℤ) := (∑ j ∈ range 512, (v j*step k^j).re)/512

lemma dft_dist {f g : ℕ → ℂ} {e : ℝ} (h : ∀ j < 512, ‖f j-g j‖ ≤ e) (k : ℤ) :
    |dft f k-dft g k| ≤ e := by
  rw [dft,dft,←sub_div,←sum_sub_distrib,abs_div,abs_of_pos (by norm_num : (0:ℝ)<512),
    div_le_iff₀ (by norm_num)]
  refine (abs_sum_le_sum_abs ..).trans ?_
  have aux (j : ℕ) (hj : j ∈ range 512) :
      |(f j*step k^j).re-(g j*step k^j).re| ≤ e := by
    rw [←Complex.sub_re,←sub_mul]
    refine (Complex.abs_re_le_norm _).trans ?_
    rw [norm_mul,norm_pow,step_norm,one_pow,mul_one]
    exact h j (mem_range.mp hj)
  simpa [mul_comm] using sum_le_sum aux

lemma mean_error {k : ℤ} {r : Rot} (p : Pass k r) (q : |k| ≤ 128) (X : Stream) :
    |dft X.value k - mean r X| ≤ 3/10^11 := by
  rw [dft,mean_eq,←sub_div,←sum_sub_distrib,abs_div,abs_of_pos (by norm_num : (0:ℝ)<512),
    div_le_iff₀ (by norm_num)]
  refine (abs_sum_le_sum_abs ..).trans ?_
  have aux (j : ℕ) (hj : j ∈ range 512) :
      |(X.value j*step k^j).re-(X.value j*weight r j).re| ≤ 3/10^11 := by
    rw [←Complex.sub_re,←mul_sub]
    refine (Complex.abs_re_le_norm _).trans ?_
    rw [norm_mul,norm_sub_rev]
    exact (mul_le_mul (stream_bound X j) (accuracy p q (mem_range.mp hj))
        (norm_nonneg _) (by norm_num)).trans (by norm_num)
  simpa [mul_comm] using sum_le_sum aux

lemma measured {k : ℤ} {r : Rot} (p : Pass k r) (q : |k| ≤ 128) {X : Stream}
    {v : ℕ → ℂ} {e : ℝ} (h : ∀ j < 512, ‖v j-X.value j‖ ≤ e) :
    |dft v k-mean r X| ≤ e+3/10^11 := by
  exact (abs_sub_le _ (dft X.value k) _).trans (add_le_add (dft_dist h k) (mean_error p q X))

end
end SphericalDesigns.Construction.Transform

import SphericalDesigns.Bessel.Equation

/-! Page 24. Exact unscaled integrals from the Wronskian and from
derivatives of adjacent products. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset
noncomputable section
set_option maxHeartbeats 1400000

def fn (r i k : ℕ) (v : ℝ) := v^r * jv i v * jv k v
def I (r i k : ℕ) (b : ℝ) := ∫ v in (0:ℝ)..b, fn r i k v
def wronskian (i k : ℕ) (v : ℝ) := radial' i v*radial k v - radial i v*radial' k v

@[fun_prop] lemma fn_cont (r i k : ℕ) : Continuous (fn r i k) := by unfold fn; fun_prop

lemma I_symm (r i k : ℕ) (b : ℝ) : I r i k b = I r k i b := by
  apply intervalIntegral.integral_congr
  intro x _
  unfold fn
  ring

lemma eigen_ne {i k : ℕ} (ne : i ≠ k) : eigen i - eigen k ≠ 0 := by
  rw [show eigen i - eigen k = ((i:ℝ)-k)*(i+k+1) by unfold eigen;ring]
  exact mul_ne_zero (sub_ne_zero.mpr (by exact_mod_cast ne)) (by positivity)

lemma wronskian_diff (i k : ℕ) (v : ℝ) :
    HasDerivAt (wronskian i k) ((eigen i - eigen k)*fn 0 i k v) v := by
  convert ((radial'_diff i v).mul (radial_diff k v)).sub
      ((radial_diff i v).mul (radial'_diff k v)) using 1
  simp only [fn,pow_zero,one_mul,radial]
  linarith only [congrArg (fun y => y*jv k v) (equation i v),
    congrArg (fun y => y*jv i v) (equation k v)]

theorem I_zero {i k : ℕ} (ne : i ≠ k) (b : ℝ) :
    I 0 i k b = b^2 * (dj i b*jv k b - jv i b*dj k b) / (eigen i - eigen k) := by
  have e := intervalIntegral.integral_eq_sub_of_hasDerivAt (a:=(0:ℝ)) (b:=b)
    (f:=wronskian i k) (f':=fun x => (eigen i - eigen k)*fn 0 i k x)
    (fun x _ => wronskian_diff i k x) ((continuous_const.mul (fn_cont ..)).intervalIntegrable ..)
  rw [intervalIntegral.integral_const_mul] at e
  rw [eq_div_iff (eigen_ne ne),mul_comm,I,e]
  simp only [wronskian,radial,radial']
  ring

theorem I_step (r i k : ℕ) (b : ℝ) :
    I (r+1) i (k+2) b = (2*k+3)*I r i (k+1) b - I (r+1) i k b := by
  rw [eq_sub_iff_add_eq,I,I,I,←intervalIntegral.integral_add
    ((fn_cont ..).intervalIntegrable ..) ((fn_cont ..).intervalIntegrable ..),
    ←intervalIntegral.integral_const_mul]
  apply intervalIntegral.integral_congr
  intro v _
  simp only [fn,pow_succ]
  linarith only [congrArg (fun y => v^r*jv i v*y) (jv_next k v)]

lemma pair_diff (r i : ℕ) (v : ℝ) : HasDerivAt (fn (r+1) i (i+1))
    (fn (r+1) i i v - fn (r+1) (i+1) (i+1) v + ((r:ℝ)-1)*fn r i (i+1) v) v := by
  convert ((((hasDerivAt_id' v).pow (r+1)).mul (jv_diff i v)).mul (jv_diff (i+1) v)) using 1
  simp only [Pi.mul_apply,Pi.pow_apply,fn,pow_succ,Nat.add_sub_cancel,Nat.cast_add,Nat.cast_one,mul_one]
  linarith only [congrArg (fun y => v^r*y) (adjacent_diff i v)]

theorem I_pair (r i : ℕ) (b : ℝ) :
    I (r+1) i i b = I (r+1) (i+1) (i+1) b + fn (r+1) i (i+1) b -
      ((r:ℝ)-1)*I r i (i+1) b := by
  have d := (fn_cont (r+1) i i).sub (fn_cont (r+1) (i+1) (i+1))
  have a := continuous_const (y:=((r:ℝ)-1)) |>.mul (fn_cont r i (i+1))
  have e := intervalIntegral.integral_eq_sub_of_hasDerivAt (a:=(0:ℝ)) (b:=b)
    (f:=fn (r+1) i (i+1))
    (f':=fun v => fn (r+1) i i v - fn (r+1) (i+1) (i+1) v + ((r:ℝ)-1)*fn r i (i+1) v)
    (fun x _ => pair_diff r i x) ((d.add a).intervalIntegrable ..)
  rw [intervalIntegral.integral_add (d.intervalIntegrable ..) (a.intervalIntegrable ..),
    intervalIntegral.integral_sub ((fn_cont ..).intervalIntegrable ..) ((fn_cont ..).intervalIntegrable ..),
    intervalIntegral.integral_const_mul,show fn (r+1) i (i+1) 0 = 0 by simp [fn]] at e
  unfold I
  linarith only [e]

theorem I_one (i : ℕ) (b : ℝ) :
    I 1 i i b = I 1 (i+1) (i+1) b + b*jv i b*jv (i+1) b + I 0 i (i+1) b := by
  simpa [fn] using I_pair 0 i b

theorem I_three (i : ℕ) (b : ℝ) :
    I 3 i i b = I 3 (i+1) (i+1) b + b^3*jv i b*jv (i+1) b - I 2 i (i+1) b := by
  have u := I_pair 2 i b
  norm_num [fn] at u
  exact u

lemma square_diff (i : ℕ) (v : ℝ) :
    HasDerivAt (fun x => (radial i x)^2/2)
      (((i:ℝ)+1)*fn 1 i i v - fn 2 i (i+1) v) v := by
  convert ((radial_diff i v).pow 2).div_const 2 using 1
  rw [radial_alt]
  norm_num [fn,radial]
  ring

theorem I_two (i : ℕ) (b : ℝ) :
    I 2 i (i+1) b = ((i:ℝ)+1)*I 1 i i b - b^2*jv i b^2/2 := by
  have d := (continuous_const (y:=(i:ℝ)+1)).mul (fn_cont 1 i i)
  have e := intervalIntegral.integral_eq_sub_of_hasDerivAt (a:=(0:ℝ)) (b:=b)
    (f:=fun x => radial i x^2/2) (f':=fun v => ((i:ℝ)+1)*fn 1 i i v - fn 2 i (i+1) v)
    (fun x _ => square_diff i x) ((d.sub (fn_cont ..)).intervalIntegrable ..)
  rw [intervalIntegral.integral_sub (d.intervalIntegrable ..) ((fn_cont ..).intervalIntegrable ..),
    intervalIntegral.integral_const_mul] at e
  simp only [radial] at e
  unfold I
  linarith only [e]

end
end SphericalDesigns.Construction.Bessel

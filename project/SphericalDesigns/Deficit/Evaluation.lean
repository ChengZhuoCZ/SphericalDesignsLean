import SphericalDesigns.Deficit.Tail
import SphericalDesigns.Deficit.Initial
import SphericalDesigns.Bridge.Regular

/-! Evaluation on the closed support of the polar multiplier. The
scaled arguments are uniformly separated from the first sinc zero. -/
namespace SphericalDesigns.Construction.Deficit
open Real PolarSinc Bridge
open Latitude.Kernel.Characteristic.Wide.PolarGrid
open Complex (I)
noncomputable section
set_option maxHeartbeats 1500000
variable {L n : ℕ} {i : Fin 26}

def discr (H e X u z t : ℝ) :=
  sinc ((u+e)/4)*sinc ((u-e)/4)/(16*cos (e/2)) +
    cos (u/2)*(H^2/(18*cos (e/2))*P z t - X/(4*H)*R z t)

lemma real_exact {H e X u z : ℝ} (hp : 0 < H) (ep : 0 < e) (eu : e ≤ 1/1000)
    (he : H*u = 3*z) :
    dExt H e X u = ((discr H e X u z (H*e/3):ℝ):ℂ) := by
  have hc : 0 < cos (e/2) := by linarith only [(cosine_half ep eu).1]
  have u1 : H*(u+e) = 3*(z+H*e/3) := by linarith
  have u2 : H*(u-e) = 3*(z-H*e/3) := by linarith
  let v := H*(phi (H*(u+e))-phi (H*(u-e)))/(4*e*cos (e/2)) -
    X*((sinc (H*(u+e)))⁻¹+(sinc (H*(u-e)))⁻¹)/(8*H)
  have b : bExt H e X u = (v:ℂ) := by
    simp only [bExt,v,Complex.ofReal_div,Complex.ofReal_sub,Complex.ofReal_mul,Complex.ofReal_add,
      Complex.ofReal_inv,Complex.ofReal_ofNat,Complex.ofReal_cos,← as_sinc,← as_phi]
  have a : aExt e u =
      ((sinc ((u+e)/4)*sinc ((u-e)/4)/(16*cos (e/2)):ℝ):ℂ) := by
    simp only [aExt,Complex.ofReal_div,Complex.ofReal_mul,Complex.ofReal_ofNat,
      Complex.ofReal_cos,← as_sinc]
    push_cast
    rfl
  have f : v = H^2/(18*cos (e/2))*P z (H*e/3) - X/(4*H)*R z (H*e/3) := by
    unfold v P R
    rw [u1,u2]
    field_simp
    ring
  rw [dExt,a,b,f,discr,Complex.ofReal_add,Complex.ofReal_mul,Complex.ofReal_cos,
    Complex.ofReal_div u,Complex.ofReal_ofNat]

def val (L n : ℕ) (x : ℝ) :=
  let H := quarter L n
  let e : ℝ := 1/L
  let u := ratio L n*x
  discr H e (firstMoment L n) u (π*x/6) (H*e/3) / u

lemma tiny (big : 1000 ≤ L) : 0 < (1/L:ℝ) ∧ (1/L:ℝ) ≤ 1/1000 := by
  have l : 1000 ≤ (L:ℝ) := by exact_mod_cast big
  exact ⟨one_div_pos.mpr (by linarith), one_div_le_one_div_of_le (by norm_num) l⟩

lemma shifted (g : Counts.Grid L n i) (big : 1000 ≤ L) {x : ℝ} (hx : |x| ≤ 21/20) :
    let z := π*x/6
    let t := quarter L n*(1/L)/3
    0 < t ∧ t ≤ 1/2000 ∧ |z+t| ≤ 3/5 ∧ |z-t| ≤ 3/5 := by
  have a : |π*x| ≤ (22/7)*(21/20) := by
    rw [abs_mul,abs_of_pos pi_pos]
    exact mul_le_mul (by linarith only [pi_lt_d20]) hx (abs_nonneg _) (by norm_num)
  have p : 0 < quarter L n := by linarith only [(quarter_range g).1]
  obtain ⟨ep,eu⟩ := tiny big
  have h := mul_le_mul (quarter_range g).2 eu ep.le (by norm_num)
  dsimp only
  rw [abs_le,abs_le]
  rw [abs_le] at a
  have v := mul_pos p ep
  exact ⟨by positivity,by linarith,⟨by linarith,by linarith⟩,⟨by linarith,by linarith⟩⟩

lemma smooth (g : Counts.Grid L n i) (big : 1000 ≤ L) (x : ℝ) :
    smoothG L (quarter L n) (ratio L n) x =
      I*Complex.exp (-3*I*(π:ℂ)*x/2)*(val L n x:ℂ) := by
  obtain ⟨hp,hu⟩ := quarter_range g
  have l : 950 ≤ (L:ℝ) := by exact_mod_cast g.large
  rw [smoothG,←Complex.ofReal_mul]
  by_cases x0 : x = 0
  · simp only [val,x0,mul_zero,div_zero,Complex.ofReal_zero,(actual_physical_disk l hp hu).2]
  have r := (params g).1.ne'
  rw [quotient_away (Complex.ofReal_ne_zero.mpr (mul_ne_zero r x0)) (physical_zero l hp hu),
    real_exact (by linarith only [hp] : 0 < quarter L n) (tiny big).1 (tiny big).2
    (show quarter L n * (ratio L n*x) = 3*(π*x/6) by unfold quarter; field_simp; ring),
    val,Complex.ofReal_div]
  rfl

end
end SphericalDesigns.Construction.Deficit

import SphericalDesigns.Dense.Correction
import SphericalDesigns.Dense.Permutations

/-! Reflections act on actual shifted Cartesian coordinates. These
identities remain valid when the speed is zero. -/
namespace SphericalDesigns.Dense
open Real Finset Polar
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

variable {A : Chart} {t : ℕ}

lemma shifted_z (w : Move A) (x : Node A) :
    coordinate 2 (shifted w x) = cos ‖velocity x w‖ * cos (theta x) -
      Real.sinc ‖velocity x w‖ * (w (x,true)/A.L)*sin (theta x) := by
  change cos ‖velocity x w‖ * cos (theta x) +
    Real.sinc ‖velocity x w‖ * ((w (x,true)/A.L)*(-sin (theta x))+(w (x,false)/A.L)*0) = _
  ring

def flat (w : Move A) (x : Node A) :=
  cos ‖velocity x w‖ * sin (theta x) + Real.sinc ‖velocity x w‖ * (w (x,true)/A.L)*cos (theta x)
def cross (w : Move A) (x : Node A) :=
  Real.sinc ‖velocity x w‖ * (w (x,false)/A.L)

lemma shifted_xy (w : Move A) (x : Node A) :
    plus (shifted w x) =
      ((flat w x*cos (phi x)-cross w x*sin (phi x):ℝ):ℂ) +
        Complex.I*((flat w x*sin (phi x)+cross w x*cos (phi x):ℝ):ℂ) := by
  have a : coordinate 0 (shifted w x) = flat w x*cos (phi x)-cross w x*sin (phi x) := by
    change cos ‖velocity x w‖*(sin (theta x)*cos (phi x)) + Real.sinc ‖velocity x w‖*
      ((w (x,true)/A.L)*(cos (theta x)*cos (phi x))+(w (x,false)/A.L)*(-sin (phi x))) = _
    unfold flat cross;ring
  have b : coordinate 1 (shifted w x) = flat w x*sin (phi x)+cross w x*cos (phi x) := by
    change cos ‖velocity x w‖*(sin (theta x)*sin (phi x)) + Real.sinc ‖velocity x w‖*
      ((w (x,true)/A.L)*(cos (theta x)*sin (phi x))+(w (x,false)/A.L)*cos (phi x)) = _
    unfold flat cross;ring
  rw [←a,←b];rfl

lemma same_speed (h : Layout A) (w : Move A) (x z : Node A) (e : square w z=square w x) :
    ‖velocity z w‖=‖velocity x w‖ := by
  apply mul_left_cancel₀ h.lp.ne'
  exact (sq_eq_sq₀ (by positivity) (by positivity)).mp (by rw [velocity_length w z h,
    velocity_length w x h,e])

lemma moved_Z (h : Layout A) (y : Rows t) (x : Node A) :
    let p := shifted (pullback A y)
    coordinate 2 (p (swapZ A x)) = -coordinate 2 (p x) ∧
    plus (p (swapZ A x)) = plus (p x) := by
  intro p
  let w := pullback A y
  let z := swapZ A x
  obtain ⟨a,b⟩ := z_angles x
  have u : w (z,true) = -w (x,true) := by
    simp only [w,z,pullback,PiLp.toLp_apply,a,b,(evaluate_flip y _ _).1,neg_div]
  have v : w (z,false) = w (x,false) := by
    simp only [w,z,pullback,PiLp.toLp_apply,a,b,(evaluate_flip y _ _).2]
  have k := same_speed h w x z (by rw [square,square,u,v,neg_sq])
  change coordinate 2 (shifted w z) = -coordinate 2 (shifted w x) ∧
    plus (shifted w z) = plus (shifted w x)
  change theta z = π-theta x at a
  change phi z = phi x at b
  simp only [shifted_z,shifted_xy,flat,cross,k,a,b,u,v,cos_pi_sub,sin_pi_sub,neg_div,
    neg_mul,mul_neg,neg_neg]
  constructor <;> first | exact True.intro | ring

lemma moved_Y (h : Layout A) (y : Rows t) (x : Node A) :
    let p := shifted (pullback A y)
    coordinate 2 (p (swapY A x)) = coordinate 2 (p x) ∧
    plus (p (swapY A x)) = conj (plus (p x)) := by
  intro p
  let w := pullback A y
  let z := swapY A x
  obtain ⟨a,b,c⟩ := y_angles x
  have u : w (z,true) = w (x,true) := by
    simp only [w,z,pullback,PiLp.toLp_apply,a,(evaluate_other y _ b c).1]
  have v : w (z,false) = -w (x,false) := by
    simp only [w,z,pullback,PiLp.toLp_apply,a,(evaluate_other y _ b c).2,neg_div]
  have k := same_speed h w x z (by rw [square,square,u,v,neg_sq])
  have r : cos (phi z) = cos (phi x) := by simpa [z] using b 1
  have s : sin (phi z) = -sin (phi x) := by simpa [z] using c 1
  change coordinate 2 (shifted w z) = coordinate 2 (shifted w x) ∧
    plus (shifted w z) = conj (plus (shifted w x))
  change theta z = theta x at a
  simp only [shifted_z,shifted_xy,flat,cross,k,a,r,s,u,v,neg_div,neg_mul,mul_neg,neg_neg]
  simp only [map_add,map_mul,Complex.conj_ofReal,Complex.conj_I,←neg_add,Complex.ofReal_neg]
  constructor <;> first | exact True.intro | ring

end
end SphericalDesigns.Dense

import SphericalDesigns.MomentWard
namespace SphericalDesigns
open Set MeasureTheory
noncomputable section
/-- D(k)=(2k-1)!!, including D(0)=1. -/
def oddProduct : ℕ → ℝ
  | 0 => 1
  | k+1 => (2*(k:ℝ)+1)*oddProduct k

lemma oddProduct_succ (a : ℕ) : oddProduct (a+1) = (2*(a:ℝ)+1)*oddProduct a := rfl

lemma oddProduct_pos (k : ℕ) : 0<oddProduct k := by
  induction k with
  | zero => exact zero_lt_one
  | succ k ih => rw [oddProduct]; positivity

def evenMom (a b c : ℕ) : ℝ := moment (2*a) (2*b) (2*c)

lemma evenMom_y (a b c : ℕ) :
    (2*(a:ℝ)+1)*evenMom a (b+1) c = (2*(b:ℝ)+1)*evenMom (a+1) b c := by
  simpa [evenMom,Nat.mul_succ] using moment_transfer (2*a) (2*b) (2*c)
lemma evenMom_z (a b c : ℕ) :
    (2*(a:ℝ)+1)*evenMom a b (c+1) = (2*(c:ℝ)+1)*evenMom (a+1) b c := by
  simpa only [evenMom, moment_yz_swap (2*a) (2*(c+1)) (2*b),
    moment_yz_swap (2*(a+1)) (2*c) (2*b)] using evenMom_y a c b

/-- All normalized surface moments with even exponents, including all boundary
indices. This is derived from actual Haar-area rotational symmetry on S². -/
theorem sphere_even_moment (a b c : ℕ) :
    evenMom a b c = oddProduct a * oddProduct b * oddProduct c / oddProduct (a+b+c+1) := by
  induction b generalizing a c with
  | zero =>
    induction c generalizing a with
    | zero =>
      simp [evenMom,pure_even,oddProduct]
      field_simp [(oddProduct_pos a).ne']
    | succ c ih =>
      have h := evenMom_z a 0 c
      rw [ih (a+1)] at h
      rw [show a+1+0+c+1 = a+0+(c+1)+1 by omega] at h
      apply mul_left_cancel₀ (show 2*(a:ℝ)+1≠0 by positivity)
      rw [h,oddProduct_succ a,oddProduct_succ c]
      ring
  | succ b ih =>
    have h := evenMom_y a b c
    rw [ih (a+1) c] at h
    rw [show a+1+b+c+1 = a+(b+1)+c+1 by omega] at h
    apply mul_left_cancel₀ (show 2*(a:ℝ)+1≠0 by positivity)
    rw [h,oddProduct_succ a,oddProduct_succ b]
    ring

/-- Coordinate reflection is an actual orthogonal symmetry of the normalized measure. -/
def coordFlip (i : Fin 3) : Ambient ≃ₗᵢ[ℝ] Ambient :=
    LinearIsometryEquiv.piLpCongrRight 2 (fun j => if i=j then (LinearIsometryEquiv.neg ℝ (E:=ℝ))
      else LinearIsometryEquiv.refl ℝ ℝ)
lemma coordFlip_apply (i j : Fin 3) (p : Sphere2) :
    coordinate j (sphereIso (coordFlip i) p) = if i=j then -coordinate j p else coordinate j p := by
  change (if i=j then (LinearIsometryEquiv.neg ℝ (E:=ℝ))
      else LinearIsometryEquiv.refl ℝ ℝ) (p.val j) = _
  split_ifs <;> rfl

theorem odd_x_moment (a b c : ℕ) : moment (2*a+1) b c = 0 := by
  let Q := coordFlip 0
  have h := (normalized_iso Q).integral_comp (sphereIso Q).measurableEmbedding (mon (2*a+1) b c)
  change (∫ p : Sphere2, (coordinate 0 (sphereIso Q p))^(2*a+1) *
    (coordinate 1 (sphereIso Q p))^b*(coordinate 2 (sphereIso Q p))^c ∂normalizedArea) = moment (2*a+1) b c at h
  simp only [Q,coordFlip_apply,if_true,show (0:Fin 3)≠1 by decide,show (0:Fin 3)≠2 by decide,
    if_false,neg_pow,Odd.neg_one_pow (show Odd (2*a+1) from ⟨a,by omega⟩),neg_one_mul,neg_mul,one_mul,integral_neg] at h
  change -moment (2*a+1) b c = moment (2*a+1) b c at h
  linarith
theorem odd_y_moment (a b c : ℕ) : moment a (2*b+1) c = 0 := by
  let Q := coordFlip 1
  have h := (normalized_iso Q).integral_comp (sphereIso Q).measurableEmbedding (mon a (2*b+1) c)
  change (∫ p : Sphere2, (coordinate 0 (sphereIso Q p))^a *
    (coordinate 1 (sphereIso Q p))^(2*b+1)*(coordinate 2 (sphereIso Q p))^c ∂normalizedArea) = moment a (2*b+1) c at h
  simp only [Q,coordFlip_apply,if_true,show (1:Fin 3)≠0 by decide,show (1:Fin 3)≠2 by decide,
    if_false,neg_pow,Odd.neg_one_pow (show Odd (2*b+1) from ⟨b,by omega⟩),mul_neg,neg_one_mul,neg_mul,one_mul,integral_neg] at h
  change -moment a (2*b+1) c = moment a (2*b+1) c at h
  linarith
theorem odd_z_moment (a b c : ℕ) : moment a b (2*c+1) = 0 := by
  let Q := coordFlip 2
  have h := (normalized_iso Q).integral_comp (sphereIso Q).measurableEmbedding (mon a b (2*c+1))
  change (∫ p : Sphere2, (coordinate 0 (sphereIso Q p))^a *
    (coordinate 1 (sphereIso Q p))^b*(coordinate 2 (sphereIso Q p))^(2*c+1) ∂normalizedArea) = moment a b (2*c+1) at h
  simp only [Q,coordFlip_apply,if_true,show (2:Fin 3)≠0 by decide,show (2:Fin 3)≠1 by decide,
    if_false,neg_pow,Odd.neg_one_pow (show Odd (2*c+1) from ⟨c,by omega⟩),mul_neg,neg_one_mul,neg_mul,one_mul,integral_neg] at h
  change -moment a b (2*c+1) = moment a b (2*c+1) at h
  linarith
end
end SphericalDesigns

import SphericalDesigns.Dense.SpotEnergy

/-! Lower bound with the full first-alias reserve. Both directions
are derivatives in unit tangent vectors, before division by L. -/
namespace SphericalDesigns.Dense
open Real Finset Polar
open Construction.Latitude.PhysicalMass954.BoxCert (polygonAngle)
noncomputable section
set_option maxHeartbeats 2300000
set_option maxRecDepth 8192

def reserve {t : ℕ} (A : Chart) (y : Rows t) :=
  ∑ j : Layer A, (A.atLayer j).w*fee (A.atLayer j) y ^ 2
def totalPower {t : ℕ} (A : Chart) (y : Rows t) :=
  ∑ x : Node A, power y (theta x) (phi x)

variable {t : ℕ} {A : Chart} {E O : Data} {ps : List Plan}

lemma reserve_nonneg (A : Chart) (y : Rows t) : 0 ≤ reserve A y :=
  sum_nonneg fun _ _ => by positivity

lemma equator_power (q : ℕ) (w : 2*(t+1) ≤ q) (y : Rows t) :
    q*(∑ m : Fin (t+1), Eval m (Width m) (coefficients y m) (π/2)^2) ≤
      ∑ i : Fin q, power y (π/2) (polygonAngle q 0 i) := by
  have h := isolated_energy w false (profile y (π/2) false) (fun _ => profile_zero ..)
  apply h.trans
  exact sum_le_sum fun _ _ => le_add_of_nonneg_left (sq_nonneg _)

lemma all_power (w : Layout A) (e : A.L=t+1) (y : Rows t) :
    (∑ m : Fin (t+1), ((∑ j : Layer A,
        (award (A.atLayer j) y true m+award (A.atLayer j) y false m))+
        A.mid*Eval m (Width m) (coefficients y m) (π/2)^2)) ≤ totalPower A y := by
  rw [totalPower,seed_sum A (power y) (power_flip y),sum_add_distrib,sum_comm,←mul_sum]
  exact add_le_add (sum_le_sum fun j _ => power_spot (w.place j) y)
    (equator_power _ (by rw [←e];exact w.mid) y)

lemma all_fee (A : Chart) (y : Rows t) :
    (∑ m : Fin (t+1), ∑ j : Layer A,
      (A.atLayer j).w*((A.atLayer j).primary m (Width m) (coefficients y m))^2) =
    reserve A y := by
  rw [sum_comm,reserve];simp only [fee_sq,mul_sum]

theorem Ready.frame (z : Ready A E O ps) (e : A.L=t+1) (y : Rows t) :
    A.margin*‖y‖^2 + 100*(A.L:ℝ)^2*reserve A y ≤ 100*totalPower A y := by
  have h (m : Fin (t+1)) : Radial A m (Width m) (coefficients y m) :=
    z.radial (by unfold Width;omega) (even_coeff y m) (zero_coeff y m)
  unfold Radial at h
  have u := sum_le_sum (s:=univ) fun m _ => h m
  rw [sum_add_distrib,←mul_sum,coefficients_norm,←mul_sum,all_fee,←mul_sum] at u
  exact u.trans (mul_le_mul_of_nonneg_left (all_power (layout z.geo) e y) (by norm_num))

end
end SphericalDesigns.Dense

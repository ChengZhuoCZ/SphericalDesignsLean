import SphericalDesigns.Aliases.Split
import SphericalDesigns.Dual.Six

/-! Pair the six first multiples with their actual real tests.
Phase 1/4 gives i, and the additional half-step negates the
contribution at either end. -/
namespace SphericalDesigns.Construction.Aliases
open Real Finset SphericalDesigns.Polar Orders
open Latitude.PhysicalMass954.BoxCert (sparseSource packRates pack_read anchorAngle)
open scoped RealInnerProductSpace ComplexConjugate
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 24576

variable {t q d : ℕ}

lemma inner_order (y x : OscRows t) :
    ⟪y,x⟫ = ∑ m : Fin t, ∑ k : Fin (Orders.width m+1),
      (conj (test y (degree m k))*test x (degree m k)).re := by
  have eq : ⟪y,x⟫ = ∑ s, (conj (test y s)*test x s).re := by
    rw [EuclideanSpace.inner_eq_star_dotProduct]
    unfold dotProduct
    simp only [Pi.star_apply,star_trivial,Fintype.sum_sigma]
    apply sum_congr rfl
    intro j _
    rw [Fintype.sum_prod_type]
    apply sum_congr rfl
    intro m _
    simp only [Fintype.sum_bool,test,Complex.mul_re,Complex.conj_re,Complex.conj_im]
    change x ⟨j,m,true⟩*y ⟨j,m,true⟩+x ⟨j,m,false⟩*y ⟨j,m,false⟩ = _
    ring
  rw [eq,←Equiv.sum_comp (bySlot t),Fintype.sum_sigma]
  rfl

lemma inactive (t d q : ℕ) (a s : ℝ) (h : 6 ≤ d ∨ q = 0) :
    principal t d q a s = 0 := by
  apply by_component
  intro j m
  rw [principal,pack_read,if_neg (by unfold retained;omega)]
  rfl

lemma read (d q : ℕ) (a s : ℝ) (m : Fin t) (k : Fin (Orders.width m+1)) :
    test (principal t d q a s) (degree m k) =
      if retained d q (m.val+1) then sparseSource q (m.val+1) k a s else 0 := by
  change Latitude.PhysicalMass954.BoxCert.complexTest (principal t d q a s)
    (degree m k).1 (degree m k).2 = _
  rw [principal,pack_read]
  simp only [degree,show m.val+k.val+1-(m.val+1) = k.val by omega]

lemma first_pair (y : OscRows t) (m : Fin t) (h : d < 6) (a s : ℝ) :
    ⟪y,principal t d (m.val+1) a s⟫ =
      ∑ k, (2 * ((m.val+1:ℕ):ℝ)) *
        ((coeff y m k * phase (m.val+1) (anchorAngle (m.val+1) s)).re * radialCol (m.val+1) k a) := by
  rw [inner_order,sum_eq_single_of_mem m (mem_univ m)]
  · refine sum_congr rfl fun k _ => ?_
    rw [read,if_pos ⟨h,rfl⟩,sparseSource,if_neg (Nat.succ_ne_zero _),if_pos (dvd_refl _),
      measured_latlon,realModeNorm,if_neg (Nat.succ_ne_zero _),coeff]
    simp only [Complex.mul_re,Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im,
      Complex.natCast_re,Complex.natCast_im,Complex.div_ofNat_re,Complex.div_ofNat_im]
    ring
  · intro j _ ne
    have diff : ¬retained d (m.val+1) (j.val+1) := fun a => ne (Fin.ext (Nat.succ.inj a.2))
    apply sum_eq_zero
    intro k _
    rw [read,if_neg diff,mul_zero,Complex.zero_re]

lemma phase_first (p : 0 < q) (s : ℝ) :
    phase q (anchorAngle q s) = Complex.exp (2*π*s*Complex.I) := by
  unfold phase anchorAngle
  congr 1
  push_cast
  have z : (q:ℂ) ≠ 0 := by exact_mod_cast p.ne'
  field_simp

lemma shifted (p : 0 < q) (s : ℝ) :
    phase q (anchorAngle q (s+1/2)) = -phase q (anchorAngle q s) := by
  rw [phase_first p,phase_first p]
  push_cast
  rw [show (2:ℂ)*π*((s:ℂ)+1/2)*Complex.I = 2*π*s*Complex.I+π*Complex.I by ring,
    Complex.exp_add,Complex.exp_pi_mul_I,mul_neg_one]

lemma at_zero (p : 0 < q) : phase q (anchorAngle q 0) = 1 := by simp [phase_first p]

lemma at_quarter (p : 0 < q) : phase q (anchorAngle q (1/4)) = Complex.I := by
  rw [phase_first p]
  push_cast
  rw [show (2:ℂ)*π*(1/4)*Complex.I = π/2*Complex.I by ring,Complex.exp_pi_div_two_mul_I]

end
end SphericalDesigns.Construction.Aliases


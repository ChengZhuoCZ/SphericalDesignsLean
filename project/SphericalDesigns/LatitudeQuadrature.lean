import SphericalDesigns.LatitudeOrbit

open Set Metric Polynomial MeasureTheory
open scoped BigOperators Polynomial
namespace SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 250000

def baseAt (z : ℝ) (hz : |z|<1) : Sphere2 :=
  ⟨axes3 (Real.sqrt (1-z^2)) 0 z,by
    have h0 := abs_lt.mp hz
    have h1 : 0≤1-z^2 := by nlinarith [mul_pos (by linarith : 0<1-z) (by linarith : 0<1+z)]
    rw [mem_sphere_zero_iff_norm]
    apply (sq_eq_sq₀ (norm_nonneg _) zero_le_one).mp
    rw [EuclideanSpace.norm_sq_eq,Fin.sum_univ_three]
    simp [Real.norm_eq_abs,Real.sq_sqrt h1]⟩

lemma baseAt_plus {z:ℝ} (hz:|z|<1) : plus (baseAt z hz)≠0 := by
  change (Real.sqrt (1-z^2):ℂ)+Complex.I*0≠0
  simp only [mul_zero,add_zero,ne_eq,Complex.ofReal_eq_zero]
  have h := abs_lt.mp hz
  exact (Real.sqrt_pos.mpr (by nlinarith [mul_pos (by linarith : 0<1-z) (by linarith : 0<1+z)])).ne'

def squareEq (t:ℕ) : Fin ((t+1)^2) ≃ Fin (t+1) × Fin (t+1) :=
  (finCongr (by rw [pow_two])).trans finProdFinEquiv.symm

def productNode {t:ℕ} (z: Fin (t+1)→ℝ) (inside:∀i,|z i|<1)
    (i j:Fin (t+1)) : Sphere2 := onRing (t+1) (baseAt (z i) (inside i)) j

lemma productNode_inj {t:ℕ} (z:Fin (t+1) → ℝ) (inside:∀i,|z i|<1) (inj:Function.Injective z) :
    Function.Injective (fun p: Fin (t+1)×Fin (t+1) => productNode z inside p.1 p.2) := by
  rintro ⟨i,j⟩ ⟨i',j'⟩ h
  have a := congrArg (fun p:Sphere2 => coordinate 2 p) h
  have hi : z i=z i' := a
  obtain rfl := inj hi
  have hj : j=j' := onRing_injective (t+1) (by omega) (baseAt (z i) (inside i)) (baseAt_plus (inside i)) h
  exact Prod.ext rfl hj

lemma zonal_at {z:ℝ} (h:|z|<1) (k:ℕ) (pos:Bool) :
    modeFun pos 0 k (baseAt z h) = (legendre k).eval (z:ℂ) := by
  simp only [modeFun,associated_zonal,ContinuousMap.mul_apply,ContinuousMap.pow_apply,pow_zero,
    one_mul,eval_at_latitude]
  rfl

lemma productNode_zero {t:ℕ} (z:Fin (t+1)→ℝ) (inside:∀i,|z i|<1)
    (hz:∀ k,0<k → k≤t → (∑ i, (legendre k).eval ((z i:ℝ):ℂ))=0)
    (pos:Bool) (m k:ℕ) (hp:0<m+k) (ht:m+k≤t):
    (∑ i:Fin (t+1), ∑ j:Fin (t+1),modeFun pos m k (productNode z inside i j))=0 := by
  have row (i: Fin (t+1)) :
      (∑ j:Fin (t+1),modeFun pos m k (productNode z inside i j)) =
      if (t+1)∣m then ((t+1:ℕ):ℂ)*modeFun pos m k (baseAt (z i) (inside i)) else 0 :=
    orbit_mode_sum (t+1) (Nat.succ_ne_zero _) pos m k (baseAt (z i) (inside i))
  trans ∑ i, (if (t+1)∣m then ((t+1:ℕ):ℂ)*modeFun pos m k (baseAt (z i) (inside i)) else 0)
  · exact Finset.sum_congr rfl fun i _ => row i
  by_cases hm:m=0
  · subst m
    simp only [dvd_zero,if_true,zonal_at,←Finset.mul_sum,hz k (by omega) (by omega),mul_zero]
  · have hdiv:¬(t+1)∣m := by intro h;have := Nat.le_of_dvd (Nat.pos_of_ne_zero hm) h;omega
    simp only [hdiv,if_false,Finset.sum_const_zero]

/-- An equal-weight Chebyshev quadrature on (-1,1) with exactly t+1 distinct
latitudes gives exactly (t+1)^2 distinct spherical design points. -/
theorem square_of_latitudes {t:ℕ} (z:Fin (t+1) → ℝ) (inside:∀ i,|z i|<1)
    (inj:Function.Injective z)
    (hz : ∀ k,0<k → k≤t → (∑ i, (legendre k).eval ((z i:ℝ):ℂ))=0) :
    HasSquareDesign t := by
  let node := fun p: Fin (t+1)×Fin (t+1) => productNode z inside p.1 p.2
  refine ⟨node ∘ squareEq t,(productNode_inj z inside inj).comp (squareEq t).injective,
     exactTo_of_zero_sample_sums (by positivity) _ ?_⟩
  intro pos m k hp ht
  simp only [Function.comp_apply]
  rw [(squareEq t).sum_comp (fun p=>modeFun pos m k (node p)),Fintype.sum_prod_type]
  exact productNode_zero z inside hz pos m k hp ht

end
end SphericalDesigns.Polar

import SphericalDesigns.BandChangeOfBasis
open Polynomial Finset Set MeasureTheory
open scoped Polynomial BigOperators Interval
namespace SphericalDesigns.Polar
noncomputable section

/-- The finite linear combination's full normalized squared continuous
gradient energy density, with both the north and east pieces. -/
def gradDensity (m k:ℕ)(a:Fin (k+1)→ℝ)(x:ℝ):ℝ:=
  ∑i,∑j,(a i*a j)*gradPair m i j x
lemma gradDensity_cont (m k:ℕ)(a:Fin (k+1)→ℝ):Continuous (gradDensity m k a):=
  continuous_finset_sum _ fun i _=> continuous_finset_sum _ fun j _=>
    continuous_const.mul (gradPair_cont ..)

theorem gradient_energy (m k:ℕ)(a:Fin (k+1)→ℝ):
  (∫x:ℝ in -1..1,gradDensity m k a x)=2*∑i,(a i)^2:=by
  classical
  have ci (i j:Fin (k+1)):Continuous (fun x=>(a i*a j)*gradPair m i j x):=continuous_const.mul (gradPair_cont ..)
  have term (i j:Fin (k+1)):(∫x:ℝ in -1..1,(a i*a j)*gradPair m i j x)=
      (if i=j then 2*(a i)^2 else 0):=by
    rw[intervalIntegral.integral_const_mul]
    have h:=gradient_orthonormal m i j
    by_cases eq:i=j
    · subst j; simp at h ⊢;linear_combination 2*(a i)^2*h
    · have ne:i.val≠j.val:=fun e=>eq (Fin.ext e)
      simp only[if_neg eq,if_neg ne] at *;linear_combination 2*(a i*a j)*h
  unfold gradDensity
  rw[intervalIntegral.integral_finset_sum (fun i _=>(continuous_finset_sum _ (fun j _=>ci i j)).intervalIntegrable _ _),Finset.mul_sum]
  apply sum_congr rfl;intro i _
  rw[intervalIntegral.integral_finset_sum (fun j _=>(ci i j).intervalIntegrable _ _)]
  simp [term]

lemma gradDensity_eval (m k:ℕ)(a:Fin (k+1)→ℝ)(θ:ℝ)(hs:Real.sin θ≠0):
   gradDensity m k a (Real.cos θ)=
     (∑i,a i*northCol (m+1) i θ)^2+(∑i,a i*eastCol (m+1) i θ)^2:=by
  unfold gradDensity
  simp only [←true_gradient_pair _ _ _ _ hs,sq,Finset.sum_mul,Finset.mul_sum,←Finset.sum_add_distrib]
  apply sum_congr rfl;intro i _;apply sum_congr rfl;intro j _;ring

/-- For y in the native order m+1 and v its exact expansion within the
larger order b+1 basis, continuous norm of y squared is at most
((m+1)/(b+1))² times the squared coefficient norm of v. No unproved norm
equivalence for this change of basis is assumed. -/
theorem native_coeff_norm {m b k d:ℕ}(hb:b≤m)(y:Fin (k+1)→ℝ)(v:Fin (d+1)→ℝ)
    (h:∀θ,channel (m+1) k y θ=channel (b+1) d v θ):
    (∑i,(y i)^2)≤(((m:ℝ)+1)/((b:ℝ)+1))^2*(∑i,(v i)^2):=by
  let z:=(((m:ℝ)+1)/((b:ℝ)+1))^2
  have az:1≤z:=by
    have s:(1:ℝ)≤((m:ℝ)+1)/((b:ℝ)+1):=(one_le_div (by positivity)).mpr (by exact_mod_cast Nat.succ_le_succ hb)
    exact one_le_pow₀ s
  have pt (x:ℝ)(hx:x∈Ioo (-1:ℝ) 1):gradDensity m k y x≤z*gradDensity b d v x:=by
    let θ:=Real.arccos x
    have co:Real.cos θ=x:=Real.cos_arccos hx.1.le hx.2.le
    have si:Real.sin θ≠0:=by rw[Real.sin_arccos];exact (Real.sqrt_pos.mpr (by nlinarith only [mul_pos (sub_pos.mpr hx.2) (sub_pos.mpr hx.1)])).ne'
    have e:=common_tangents (b:=b+1) (m:=m+1) (by omega) y v h θ
    push_cast at e
    rw[←co,gradDensity_eval _ _ _ θ si,gradDensity_eval _ _ _ θ si,e.1,e.2,mul_pow]
    nlinarith only[mul_nonneg (sub_nonneg.mpr az) (sq_nonneg (∑i,v i*northCol (b+1) i θ))]
  have r:=intervalIntegral.integral_mono_on_of_le_Ioo (μ:=volume) (by norm_num :(-1:ℝ)≤1)
    ((gradDensity_cont ..).intervalIntegrable _ _) ((continuous_const.mul (gradDensity_cont ..)).intervalIntegrable _ _) pt
  rw[intervalIntegral.integral_const_mul,gradient_energy,gradient_energy] at r
  dsimp only [z] at r
  linarith only[r]
end
end SphericalDesigns.Polar

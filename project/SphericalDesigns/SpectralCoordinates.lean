import SphericalDesigns.SphereOrthonormality
open MeasureTheory Finset
open scoped ComplexConjugate BigOperators
namespace SphericalDesigns.Polar
noncomputable section

lemma normMode_cont (m k:ℕ):Continuous (normMode m k):=
  continuous_const.mul (modeFun true m k).continuous

theorem spectral_pairing {ι:Type*} [Fintype ι] (l:ι→ℕ×ℕ) (hl:Function.Injective l)
    (a b:ι→ℂ):
    (∫p:Sphere2,(∑i,a i*normMode (l i).1 (l i).2 p)*
       conj (∑j,b j*normMode (l j).1 (l j).2 p) ∂normalizedArea)=∑i,a i*conj (b i):=by
  classical
  let g:=fun (i j:ι) (p:Sphere2)=>a i*conj (b j)*(normMode (l i).1 (l i).2 p*conj (normMode (l j).1 (l j).2 p))
  have c (i j:ι):Continuous (g i j):=continuous_const.mul ((normMode_cont ..).mul (Complex.continuous_conj.comp (normMode_cont ..)))
  have intg (i j:ι):Integrable (g i j) normalizedArea:=integrableOn_univ.mp ((c i j).continuousOn.integrableOn_compact isCompact_univ)
  have e (p:Sphere2) : (∑i,a i*normMode (l i).1 (l i).2 p)*conj (∑j,b j*normMode (l j).1 (l j).2 p)=∑i,∑j,g i j p:=by
    simp only [map_sum,map_mul,Finset.sum_mul,Finset.mul_sum]
    rw [Finset.sum_comm];apply sum_congr rfl;intro i _;apply sum_congr rfl;intro j _;unfold g;ring
  simp_rw[e]
  rw[integral_finset_sum]
  · apply sum_congr rfl;intro i _
    rw[integral_finset_sum _ (fun j _=>intg i j)]
    have elem (j:ι): (∫p:Sphere2,g i j p ∂normalizedArea) = if i=j then a i*conj (b j) else 0:=by
      simp only [g,integral_const_mul,normMode_pair]
      by_cases h:i=j
      · simp[h]
      · have hp:¬ ((l i).1=(l j).1 ∧ (l i).2=(l j).2):=fun t=>h (hl (Prod.ext t.1 t.2))
        simp[h,hp]
    simp [elem]
  · intro i _;exact integrable_finset_sum _ (fun j _=>intg i j)

theorem spectral_parseval {ι:Type*}[Fintype ι](l:ι→ℕ×ℕ)(hl:Function.Injective l)(a:ι→ℂ):
    (∫p:Sphere2,‖∑i,a i*normMode (l i).1 (l i).2 p‖^2 ∂normalizedArea)=∑i,‖a i‖^2:=by
  have h:=spectral_pairing l hl a a
  simp only [Complex.mul_conj,←Complex.sq_norm,←Complex.ofReal_sum,integral_complex_ofReal] at h
  exact Complex.ofReal_injective h
end
end SphericalDesigns.Polar

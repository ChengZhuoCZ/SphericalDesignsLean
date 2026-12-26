import SphericalDesigns.AdditionFormula
import SphericalDesigns.MeasuredColumns
import SphericalDesigns.ReproducingKernel

open Polynomial
open scoped RealInnerProductSpace ComplexConjugate BigOperators
namespace SphericalDesigns.Polar
noncomputable section

lemma dirDot (p q:Sphere2) : cDot (pointDir p) (pointDir q)=(⟪p.val,q.val⟫:ℝ):=by
  rw[EuclideanSpace.inner_eq_star_dotProduct]
  change (coordinate 2 p:ℂ)*(coordinate 2 q:ℂ)+
    (((coordinate 0 p:ℂ)+Complex.I*(coordinate 1 p:ℂ))*((coordinate 0 q:ℂ)-Complex.I*(coordinate 1 q:ℂ))+
    ((coordinate 0 p:ℂ)-Complex.I*(coordinate 1 p:ℂ))*((coordinate 0 q:ℂ)+Complex.I*(coordinate 1 q:ℂ)))/2=_
  simp only [dotProduct,Fin.sum_univ_three,Pi.star_apply,star_trivial,Complex.ofReal_add,Complex.ofReal_mul]
  change _ = (coordinate 0 q:ℂ)*(coordinate 0 p:ℂ)+(coordinate 1 q:ℂ)*(coordinate 1 p:ℂ)+
    (coordinate 2 q:ℂ)*(coordinate 2 p:ℂ)
  linear_combination -(coordinate 1 p:ℂ)*(coordinate 1 q:ℂ)*Complex.I_sq

def rwgt (l m:ℕ):ℝ:=((l-m).factorial:ℝ)/(l+m).factorial
lemma wcast (l m:ℕ) : (rwgt l m:ℂ)=addWeight l m:=by simp [rwgt,addWeight]
lemma fm_conj (p:Sphere2) (l m:ℕ):conj (fm (pointDir p) l m true)=fm (pointDir p) l m false:=by
  simp only [fm,solidMode,pointDir,ite_true,Bool.false_eq_true,ite_false]
  change conj ((plus p)^m*(legD m l).eval (coordinate 2 p:ℂ))=
    (minus p)^m*(legD m l).eval (coordinate 2 p:ℂ)
  rw[←rawWave_complex, map_mul,map_pow,conjugate_plus,Complex.conj_ofReal]
lemma fm0_real (p:Sphere2) (l:ℕ):fm (pointDir p) l 0 true=(rawWave 0 l (coordinate 2 p):ℂ):=by
  simp [fm,solidMode,pointDir,rawWave_complex,coord]
lemma normalizedWeight {l m:ℕ} (hm:m≤l): (waveNorm m (l-m))^2=(2*(l:ℝ)+1)*rwgt l m:=by
  rw[waveNorm_sq]
  rw[show 2*m+(l-m)=l+m by omega, Nat.cast_sub hm];unfold rwgt;ring

def realGram (p q:Sphere2) (l:ℕ):ℝ :=
    ((fm (pointDir p) l 0 true).re*(fm (pointDir q) l 0 true).re)+
     ∑ j∈Finset.range l,2*rwgt l (j+1)*
      ((fm (pointDir p) l (j+1) true).re*(fm (pointDir q) l (j+1) true).re+
       (fm (pointDir p) l (j+1) true).im*(fm (pointDir q) l (j+1) true).im)

lemma fullKernel_real (p q:Sphere2) (l:ℕ) : (fullKernel l (pointDir p) (pointDir q)).re=realGram p q l:=by
  unfold fullKernel realGram
  simp only [Complex.add_re,Complex.re_sum,fm0_real,Complex.mul_re,Complex.ofReal_re,
    Complex.ofReal_im,zero_mul,sub_zero]
  congr 1
  apply Finset.sum_congr rfl
  intro j hj
  simp only [mixedMode,←fm_conj,←wcast,Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero,
    Complex.add_re,Complex.conj_re,Complex.conj_im]
  ring

/-- The actual real feature basis: one zonal coordinate, then cosine/sine
coordinates normalized by sqrt(2)*waveNorm for each nonzero order. -/
abbrev HarmIdx (l:ℕ):=Unit ⊕ (Fin l × Bool)
def rval (l:ℕ) (p:Sphere2):HarmIdx l → ℝ
  | .inl _ => waveNorm 0 l*(fm (pointDir p) l 0 true).re
  | .inr ⟨j,b⟩ =>
       Real.sqrt 2 * waveNorm (j.val+1) (l-(j.val+1)) *
         (if b then (fm (pointDir p) l (j.val+1) true).im else (fm (pointDir p) l (j.val+1) true).re)

lemma realGram_scaled (p q:Sphere2) (l:ℕ):
   (∑ i:HarmIdx l, rval l p i*rval l q i)=(2*(l:ℝ)+1)*realGram p q l :=by
  rw[Fintype.sum_sum_type,Fintype.sum_prod_type]
  simp only [Fintype.sum_unique,rval,Fintype.sum_bool,ite_true,Bool.false_eq_true,ite_false]
  unfold realGram
  rw[mul_add,Finset.mul_sum,←Fin.sum_univ_eq_sum_range]
  congr 1
  · have h:=normalizedWeight (l:=l) (m:=0) (Nat.zero_le l)
    simp [rwgt,Nat.factorial_ne_zero] at h
    linear_combination (fm (pointDir p) l 0 true).re*(fm (pointDir q) l 0 true).re*h
  · apply Finset.sum_congr rfl
    intro j _
    have h:=normalizedWeight (l:=l) (m:=j.val+1) j.isLt
    have r: (Real.sqrt 2)^2=2:=Real.sq_sqrt (by norm_num)
    rw[show Real.sqrt 2*waveNorm (j.val+1) (l-(j.val+1))*(fm (pointDir p) l (j.val+1) true).im*
       (Real.sqrt 2*waveNorm (j.val+1) (l-(j.val+1))*(fm (pointDir q) l (j.val+1) true).im)
        =(Real.sqrt 2)^2*waveNorm (j.val+1) (l-(j.val+1))^2*
          ((fm (pointDir p) l (j.val+1) true).im*(fm (pointDir q) l (j.val+1) true).im) by ring]
    rw[show Real.sqrt 2*waveNorm (j.val+1) (l-(j.val+1))*(fm (pointDir p) l (j.val+1) true).re*
       (Real.sqrt 2*waveNorm (j.val+1) (l-(j.val+1))*(fm (pointDir q) l (j.val+1) true).re)
        =(Real.sqrt 2)^2*waveNorm (j.val+1) (l-(j.val+1))^2*
         ((fm (pointDir p) l (j.val+1) true).re*(fm (pointDir q) l (j.val+1) true).re) by ring]
    rw[r,h];ring

theorem realAddition (p q:Sphere2) (n:ℕ):
  (∑ i:HarmIdx (n+1), rval (n+1) p i*rval (n+1) q i)=
    (2*((n+1:ℕ):ℝ)+1)*(realLegendre (n+1)).eval ⟪p.val,q.val⟫ :=by
  rw[realGram_scaled,←fullKernel_real,actualAddition,dirDot]
  have h:=rawWave_complex 0 (n+1) ⟪p.val,q.val⟫
  simpa [rawWave,legD] using congrArg (fun z:ℂ => (2*((n+1:ℕ):ℝ)+1)*z.re) h.symm

end
end SphericalDesigns.Polar

import SphericalDesigns.RealAddition
namespace SphericalDesigns.Polar
open Real Finset
noncomputable section
def bareMer(l m:ℕ)(θ:ℝ):ℝ:=sin θ^m*rawWave m l (cos θ)
lemma mer_eq(θ:ℝ)(l m:ℕ)(b:Bool):fm (meridian θ) l m b=(bareMer l m θ:ℂ):=by
 cases b <;>simp only[fm,meridian,solidMode,if_true,if_false,Bool.false_eq_true,bareMer,Complex.ofReal_mul,
   Complex.ofReal_pow,rawWave_complex]
def evalArg(θ w:ℝ):ℝ:=cos θ^2+(w+w⁻¹)*sin θ^2/2
def axialTerm (l m:ℕ)(θ w:ℝ):ℝ:=rwgt l m*(bareMer l m θ)^2*(w^m+(w⁻¹)^m)
theorem positive_addition(n:ℕ)(θ w:ℝ)(hp:0<w):
   (bareMer (n+1) 0 θ)^2 + (∑j∈range (n+1),axialTerm (n+1) (j+1) θ w) =
    rawWave 0 (n+1) (evalArg θ w):=by
 let l:=n+1
 have hw:(w:ℂ)≠0:=Complex.ofReal_ne_zero.mpr hp.ne'
 have eq:=addition_meridian (meridian θ) n θ (w:ℂ) hw
 have cd:cDot (meridian θ) (turnZ (w:ℂ) hw (meridian θ))=(evalArg θ w:ℂ):=by
   unfold evalArg cDot meridian turnZ;push_cast;ring
 rw[cd] at eq
 have right:(legendre (n+1)).eval (evalArg θ w:ℂ)=(rawWave 0 (n+1) (evalArg θ w):ℂ):=by
  rw[rawWave_complex];rfl
 rw[right] at eq
 apply Complex.ofReal_injective
 calc _ = fullKernel (n+1) (meridian θ) (turnZ (w:ℂ) hw (meridian θ)):=by
        simp only[fullKernel,fm_turnZ,if_true,pow_zero,one_mul,Complex.ofReal_add,Complex.ofReal_pow,
          Complex.ofReal_sum,mer_eq,mixedMode,Bool.false_eq_true,if_false]
        congr 1
        · ring
        · apply sum_congr rfl;intro j _
          unfold axialTerm;push_cast;rw[wcast];ring
      _= _:=eq
theorem positive_mode_bound{n m:ℕ}(hm:m<n+1)(θ w:ℝ)(hp:0<w):
 rwgt (n+1) (m+1)*bareMer (n+1) (m+1) θ^2*w^(m+1)≤rawWave 0 (n+1) (evalArg θ w):=by
 have pos(j:ℕ):0≤rwgt (n+1) (j+1):=by unfold rwgt;positivity
 rw[←positive_addition n θ w hp]
 have one:axialTerm (n+1) (m+1) θ w≤∑j∈range (n+1),axialTerm (n+1) (j+1) θ w:=
   single_le_sum (f:=fun j=>axialTerm (n+1) (j+1) θ w) (fun j _=>mul_nonneg (mul_nonneg (pos j) (sq_nonneg _)) (add_nonneg (pow_nonneg hp.le _) (pow_nonneg (inv_nonneg.mpr hp.le) _))) (mem_range.mpr hm)
 have left:rwgt (n+1) (m+1)*bareMer (n+1) (m+1) θ^2*w^(m+1)≤axialTerm (n+1) (m+1) θ w:=by
    unfold axialTerm
    apply mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (by positivity)) (mul_nonneg (pos m) (sq_nonneg _))
 exact (left.trans one).trans (le_add_of_nonneg_left (sq_nonneg _))
#print axioms positive_mode_bound
end
end SphericalDesigns.Polar

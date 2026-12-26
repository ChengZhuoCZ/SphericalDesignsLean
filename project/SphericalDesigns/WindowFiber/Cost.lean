import SphericalDesigns.WindowFiber.Entries
namespace SphericalDesigns.Wind
open Real Complex Finset
noncomputable section
set_option maxHeartbeats 650000
/-- These are manuscript pages 32–33: the real damping inequalities retain
the signs of both difference-square directions. -/
def γ(i:Bool):ℝ:=if i then 79/1000 else 154/1000
def η(i:Bool):ℝ:=if i then 94/1000 else 201/1000
def perm(i:Bool)(k:ℕ):ℝ:=if i then (if k=0 then 966/1000 else if k=1 then 512/1000 else if k=2 then 918/1000 else 1835/1000) else (if k=0 then 152/100 else if k=1 then 516/1000 else if k=2 then 648/1000 else 191/100)
def Z:ℝ:=102/10000
def S:ℝ:=55/1000
def δ:ℝ:=Z+S
def rem:ℝ:=2*(201/1000)*(2*(Real.exp δ-1-δ)+(Real.exp δ-1)^2)
theorem remainder_strict:(21/10000:ℝ)+rem<5672/1000000:=by
 have upper:=Real.exp_bound' (n:=7) (x:=δ) (by norm_num[δ,Z,S]) (by norm_num[δ,Z,S]) (by decide)
 norm_num[sum_range_succ,Nat.factorial,δ,Z,S] at upper
 have e:1≤Real.exp δ:=Real.one_le_exp (by norm_num[δ,Z,S])
 have h:Real.exp δ-1≤673725/10000000:=by dsimp[δ,Z,S];linarith only[upper]
 have sq: (Real.exp δ-1)^2≤(673725/10000000:ℝ)^2:=(sq_le_sq₀ (by linarith) (by norm_num)).mpr h
 unfold rem;change _<_
 have hh:δ=652/10000:=by norm_num[δ,Z,S]
 linarith only[h,sq,hh]
lemma dealt(i:Bool)(a b c d:ℝ)(ha:0≤a)(hb:0≤b)(hc:0≤c)(hd:0≤d):
 realCoeff i false false*a^2+realCoeff i true false*b^2+realCoeff i false true*c^2+realCoeff i true true*d^2≤
 γ i*a^2-η i*b^2-2*γ i*Z*a*c-2*γ i*S*a*d-2*η i*Z*b*d-2*η i*S*b*c:=by
 have py(x y w s:ℝ)(hw0:0<w)(ss:0≤s):
    2*s*x*y≤s*w*x^2+s/w*y^2:=by
   have t:=mul_nonneg ss (sq_nonneg (w*x-y))
   apply (mul_le_mul_iff_left₀ hw0).mp
   field_simp [hw0.ne'] at t ⊢ <;>nlinarith only[t]
 have one:=py a c (perm i 0) (γ i*Z) (by cases i <;>norm_num[perm]) (by cases i <;>norm_num[γ,Z])
 have two:=py a d (perm i 1) (γ i*S) (by cases i <;>norm_num[perm]) (by cases i <;>norm_num[γ,S])
 have three:=py b d (perm i 2) (η i*Z) (by cases i <;>norm_num[perm]) (by cases i <;>norm_num[η,Z])
 have four:=py b c (perm i 3) (η i*S) (by cases i <;>norm_num[perm]) (by cases i <;>norm_num[η,S])
 cases i <;>norm_num[γ,η,Z,S,perm,realCoeff,coeff] at one two three four ⊢ <;>nlinarith only[one,two,three,four,sq_nonneg a,sq_nonneg b,sq_nonneg c,sq_nonneg d]
/-- Positivity of the *joint* real symmetric 2×2 block over complex data;
it is not assumed that either component form is separately positive. -/
theorem hermitian2{A D B:ℝ}(apos:0<A)(det:0<A*D-B^2)(x y:ℂ):
 0≤A*‖x‖^2+2*B*(x.re*y.re+x.im*y.im)+D*‖y‖^2:=by
 have one (u v:ℝ):0≤A*u^2+2*B*u*v+D*v^2:=by
  apply (mul_nonneg_iff_of_pos_left apos).mp
  nlinarith only[sq_nonneg (A*u+B*v),mul_nonneg det.le (sq_nonneg v)]
 simp only[Complex.sq_norm,Complex.normSq_apply]
 linarith only[one x.re y.re,one x.im y.im]
#print axioms remainder_strict
#print axioms dealt
#print axioms hermitian2
end
end SphericalDesigns.Wind

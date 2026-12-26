import SphericalDesigns.WindCells.AllFrom
import Mathlib.Analysis.Complex.RealDeriv
namespace SphericalDesigns.Mask.Sample
open Real Finset Coefficients
noncomputable section
set_option maxHeartbeats 1300000
def cG(j ch:Bool)(m L:ℝ)(f:ℝ→ℂ)(s:ℝ):ℂ:=
 ⟨trueG j ch m L (fun y=>(f y).re) s,trueG j ch m L (fun y=>(f y).im) s⟩
def N (z:ℂ):ℝ:=z.re^2+z.im^2
lemma N_exact(z:ℂ):N z=Complex.normSq z:=by rw[N,Complex.normSq_apply];ring
lemma N_pair(z z':ℂ)(b:Bool):
 N (if b then (z-z')/2 else (z+z')/2) =
 (averagePair b z.re z'.re)^2+(averagePair b z.im z'.im)^2:=by
 cases b <;>simp[N,averagePair,Complex.div_ofNat_re,Complex.div_ofNat_im]
lemma parts_pack(v h u k:ℂ)(i:Fin 4):
 N (pack2 v h u k i)=(pack2 v.re h.re u.re k.re i)^2+(pack2 v.im h.im u.im k.im i)^2:=by
 fin_cases i <;> simp [pack2,N,Complex.div_ofNat_re,Complex.div_ofNat_im]
lemma parts_der {f:ℝ→ℂ}{v:ℂ}{s:ℝ}(h:HasDerivAt f v s):
 HasDerivAt (fun y=>(f y).re) v.re s ∧ HasDerivAt (fun y=>(f y).im) v.im s:=
 ⟨Complex.reCLM.hasFDerivAt.comp_hasDerivAt s h,Complex.imCLM.hasFDerivAt.comp_hasDerivAt s h⟩
/-- Complex-valued form for a single true Fourier mode; the same two
physical sites and the same four normalized complex amplitudes are used
for both filters and signs. -/
theorem source_complex (central:bounded 0 2592 true)(ordinary:bounded 2592 9216 false)
 {m L c a b:ℝ}{v u:ℂ}{f:ℝ→ℂ}(mass:310≤m)(lp:0<L)(wc:0<wScale L c)
 (hi:xScale m L c≤1152/1000)(da:|a-c|≤3/5)(db:|b-c|≤3/5)
 (fa:HasDerivAt f v a)(fb:HasDerivAt f u b):
 let X:=((xScale m L a:ℝ):ℂ)*f a;let Y:=((xScale m L b:ℝ):ℂ)*f b
 fourReal (fun j ch=>(betaN ch:ℝ)/1000*N ((cG j ch m L f a+cG j ch m L f b)/2)+
  (etaN ch:ℝ)/1000*N ((cG j ch m L f a-cG j ch m L f b)/2))+
 wScale L c*((Bwin (xScale m L a))^2/50*(N v+N X)+(Bwin (xScale m L b))^2/50*(N u+N Y)) ≤
 wScale L c*∑i:Fin 4,boundR (decide (xScale m L c<324/1000)) i*N (pack2 v X u Y i):=by
 dsimp only
 have R:=source_eleven central ordinary mass lp wc hi da db (parts_der fa).1 (parts_der fb).1
 have I:=source_eleven central ordinary mass lp wc hi da db (parts_der fa).2 (parts_der fb).2
 dsimp only at R I
 simp only [parts_pack]
 simp only [N,cG,Complex.div_ofNat_re,Complex.div_ofNat_im,Complex.add_re,Complex.sub_re,Complex.add_im,Complex.sub_im,Complex.mul_re,Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero,zero_add,add_zero,mul_add,sum_add_distrib,fourReal]
 unfold fourReal at R I
 linarith only[R,I]
#print axioms source_complex
end
end SphericalDesigns.Mask.Sample

import SphericalDesigns.WindCells.ComplexPhysical
import SphericalDesigns.WindowFiber.EquationNine
import SphericalDesigns.BandChangeOfBasis
namespace SphericalDesigns.Mask.Tail
open Real Finset Coefficients Sample SphericalDesigns.Polar SphericalDesigns.Wind
noncomputable section
set_option maxRecDepth 12000
set_option maxHeartbeats 1500000
def nativePsi (m k L:ℕ)(w:Fin (k+1)→ℂ)(y:ℝ):ℂ:=
 ⟨channel m k (fun i=>(w i).re) (y/L),channel m k (fun i=>(w i).im) (y/L)⟩
def coeffWord (j:Bool):ZWord:=if j then mtwo else mone
lemma coeffWord_length(j:Bool):(coeffWord j).length≤151:=by cases j <;> decide +kernel
lemma coeffWord_eval(j:Bool)(x:ℝ):filtSel j x=eval x (coeffWord j)/den:=by cases j <;> rfl
lemma actual_mode_repr {m k L:ℕ}(top:m+k<L)(hi:151<m)(j:Bool)(a:Fin (k+1)→ℝ):
 ∃A:Frequencies L→ℂ,∀y, Wind.modeFun A y=
 (filt (filtSel j) m L (fun y=>channel m k a (y/L)) y:ℂ):=by
 let q:=channelPoly m k a
 let p:=coeffWord j
 have pl:p.length<m:=lt_of_le_of_lt (coeffWord_length _) hi
 have b:=reciprocal_in_band ((m:ℝ)/(L:ℝ)) p m k q (channel_degree ..) pl
 obtain ⟨A,hA⟩:=mixed_to_signal top.le b
 let d:=Real.sqrt m/(den:ℝ)
 refine ⟨(d:ℂ)•A,?_⟩;intro y
 rw[Mlinear,hA,filt,channel_poly,coeffWord_eval]
 dsimp only[rawMasked,q,p,d,xScale,wScale]
 push_cast
 rw[show (m:ℝ)/(L:ℝ)/Real.sin (y/L)=(m:ℝ)/((L:ℝ)*Real.sin (y/L)) by ring]
 ring
lemma signed_native_repr {m k L:ℕ}(top:m+k<L)(hi:151<m)(j:Bool)(w:Fin (k+1)→ℂ):
 ∃A:Frequencies L→ℂ, Wind.modeFun A=zfilter j m L (nativePsi m k L w):=by
 obtain ⟨A,hA⟩:=actual_mode_repr top hi j (fun i=>(w i).re)
 obtain ⟨B,hB⟩:=actual_mode_repr top hi j (fun i=>(w i).im)
 refine ⟨A+Complex.I•B,?_⟩
 funext y
 rw[Mplus,Mlinear,hA,hB]
 apply Complex.ext <;> simp only[zfilter,nativePsi,filt,Complex.ofReal_mul,Complex.mul_re,Complex.mul_im,Complex.add_re,Complex.add_im,Complex.I_re,Complex.I_im,Complex.ofReal_re,Complex.ofReal_im] <;>ring
lemma char_jet (v y:ℝ):HasDerivAt (Xchar v) (Complex.I*(v:ℂ)*Xchar v y) y:=by
 let c:ℂ:=(v:ℂ)*Complex.I
 have z:=(((hasDerivAt_id (y:ℂ)).const_mul c).cexp).comp_ofReal
 convert z using 1 <;> first | rfl | (simp only[id_eq,Function.comp_apply,Xchar,c];ring)
lemma G_deriv {L:ℕ}(A:Frequencies L→ℂ)(r y:ℝ):
 Gsignal A r false y=deriv (Wind.modeFun A) y:=by
 have z:=HasDerivAt.fun_sum (u:=univ) (fun (i:Frequencies L) _=>(char_jet (valK i) y).const_mul (A i))
 rw[show deriv (Wind.modeFun A) y=_ from z.deriv]
 unfold Gsignal Wind.modeFun
 apply sum_congr rfl;intro i _;simp[how];ring
lemma G_value {L:ℕ}(A:Frequencies L→ℂ)(r y:ℝ):
 Gsignal A r true y=(r:ℂ)*Wind.modeFun A y:=by
 simp only[Gsignal,Wind.modeFun,mul_sum,how,ite_true,Bool.false_eq_true,ite_false,mul_one];apply sum_congr rfl;intros;ring
lemma G_matches {m k L:ℕ}(j i:Bool)(w:Fin (k+1)→ℂ)(A:Frequencies L→ℂ)
 (matchA:Wind.modeFun A=zfilter j m L (nativePsi m k L w))(y:ℝ):
 Gsignal A (valRadius j) i y=originalCG j i m L (nativePsi m k L w) y:=by
 have rateE:valRadius j=Sample.rate j:=by cases j <;>norm_num [valRadius,Sample.rate,rN]
 cases i
 · rw[G_deriv,matchA];rfl
 · rw[G_value,matchA,rateE];rfl
/-- Signed complex equation (9) applied to the *literal* two polynomial
multipliers of the paper. The existential Fourier coefficients have been
constructed and eliminated; no Fourier-support premise remains. -/
theorem true_filtered_sampling {m k L M:ℕ}[NeZero M](top:m+k<L)(hi:151<m)(lm:L<M)
 (al:1057/1000≤(M:ℝ)/L)(ah:(M:ℝ)/L≤1060/1000)(j:Bool)(w:Fin (k+1)→ℂ)
 (z s:Shift M)(hz:∀r,|z r|≤Z)(hs:∀r,|s r|≤S):
 let U:=fun d=>originalCG j d m L (nativePsi m k L w)
 (21/10000:ℝ)*(∫ y in (0:ℝ)..Tperiod L,‖U false y‖^2+‖U true y‖^2)≤
 mesh L M*∑p:Bool×Bool×ZMod M,wSigned p.1 p.2.1*
 ‖mix p.2.1 (U p.1 (site L z s false p.2.2)) (U p.1 (site L z s true p.2.2))‖^2:=by
 obtain ⟨A,ha⟩:=signed_native_repr top hi j w
 have H:=equation_nine (by omega:0<L) lm al ah j A z s hz hs
 simpa only[G_matches j _ w A ha] using H
#print axioms true_filtered_sampling
end
end SphericalDesigns.Mask.Tail

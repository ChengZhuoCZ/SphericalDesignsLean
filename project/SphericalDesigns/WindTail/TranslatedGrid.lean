import SphericalDesigns.WindTail.FilteredBands
namespace SphericalDesigns.Mask.Tail
open Real Finset Sample Coefficients SphericalDesigns.Wind
noncomputable section
set_option maxHeartbeats 1000000
def shiftCoef {L:ℕ}(c:ℝ)(A:Frequencies L→ℂ)(i:Frequencies L):ℂ:=A i*Xchar (valK i) c
lemma shift_G {L:ℕ}(c:ℝ)(A:Frequencies L→ℂ)(r:ℝ)(b:Bool)(y:ℝ):
 Gsignal (shiftCoef c A) r b y=Gsignal A r b (y+c):=by
 unfold Gsignal modeFun shiftCoef
 apply sum_congr rfl;intro i _
 unfold Xchar
 rw[Complex.ofReal_add,mul_add,Complex.exp_add];ring
lemma same_energy {L:ℕ}(lp:0<L)(c:ℝ)(A:Frequencies L→ℂ)(r:ℝ):
 (∫y in (0:ℝ)..Tperiod L,‖Gsignal (shiftCoef c A) r false y‖^2+‖Gsignal (shiftCoef c A) r true y‖^2)=
 (∫y in (0:ℝ)..Tperiod L,‖Gsignal A r false y‖^2+‖Gsignal A r true y‖^2):=by
 rw[integral_gradient lp,integral_gradient lp];congr 1
 apply sum_congr rfl;intro i _
 have x:‖Xchar (valK i) c‖=1:=by simp[Xchar,Complex.norm_exp,Complex.mul_re,Complex.mul_im]
 simp[shiftCoef,norm_mul,x]
/-- Section 32 with the paper's physical origin h*(j+3/4). Translation is
a unitary shift of the actual modal coefficients, not a shift of Dirichlet
or of one end of the integration interval. -/
theorem native_translated {m k L M:ℕ}[NeZero M](top:m+k<L)(hi:151<m)(lm:L<M)
 (al:1057/1000≤(M:ℝ)/L)(ah:(M:ℝ)/L≤1060/1000)(j:Bool)(w:Fin (k+1)→ℂ)
 (z s:Shift M)(hz:∀r,|z r|≤Z)(hs:∀r,|s r|≤S)(c:ℝ):
 let U:=fun d=>originalCG j d m L (nativePsi m k L w)
 (21/10000:ℝ)*(∫ y in (0:ℝ)..Tperiod L,‖U false y‖^2+‖U true y‖^2)≤
 mesh L M*∑p:Bool×Bool×ZMod M,wSigned p.1 p.2.1*
 ‖mix p.2.1 (U p.1 (site L z s false p.2.2+c)) (U p.1 (site L z s true p.2.2+c))‖^2:=by
 obtain ⟨A,ha⟩:=signed_native_repr top hi j w
 have lp:0<L:=by omega
 have H:=equation_nine lp lm al ah j (shiftCoef c A) z s hz hs
 rw[same_energy lp] at H
 simp_rw[shift_G,G_matches j _ w A ha] at H
 exact H
#print axioms native_translated
end
end SphericalDesigns.Mask.Tail

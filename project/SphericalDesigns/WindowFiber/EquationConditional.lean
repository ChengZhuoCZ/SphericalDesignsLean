import SphericalDesigns.WindowFiber.Inward
import SphericalDesigns.WindowFiber.Period
namespace SphericalDesigns.Wind
open Real Finset Complex
noncomputable section
set_option maxHeartbeats 1800000
lemma grad_pair_true {L:ℕ}(A:Frequencies L→ℂ)(r y:ℝ):
 Gsignal A r false y=deriv (modeFun A) y ∧ Gsignal A r true y=(r:ℂ)*modeFun A y:=by
 have cp(v:Frequencies L):HasDerivAt (Xchar (valK v)) (((valK v:ℂ)*I)*Xchar (valK v) y) y:=by
   unfold Xchar
   simpa [mul_comm] using (((hasDerivAt_id y).ofReal_comp.const_mul ((valK v:ℂ)*I)).cexp)
 have h:=HasDerivAt.fun_sum (u:=univ) (fun v _=>(cp v).const_mul (A v))
 constructor
 · change _=deriv (fun x=>∑v,A v*Xchar (valK v) x) y
   rw[h.deriv];unfold Gsignal modeFun;apply sum_congr rfl;intro v _;simp[how];ring
 · unfold Gsignal modeFun;rw[mul_sum];apply sum_congr rfl;intro v _;simp[how];ring
/-- The full paper inequality (9), with the true shifted coordinates, physical
step size, continuous unweighted L² integral, both gradient directions,
two offset radii and signed half-difference retained. -/
theorem integral_of_certificates {L M:ℕ}[NeZero M](l:0<L)(lm:L<M)(al:1057/1000≤(M:ℝ)/L)(ah:(M:ℝ)/L≤1060/1000)
 (ds:∀(j:Fin 32),passDiag (diagBox j)=true)(pa:∀(i:Fin 2)(j:Fin 32),seedPair i j=true)
 (R:Bool)(A:Frequencies L→ℂ)(z s:Shift M)(hz:∀j,|z j|≤Z)(hs:∀j,|s j|≤S):
 (21/10000:ℝ)*(∫y in (0:ℝ)..Tperiod L,‖Gsignal A (valRadius R) false y‖^2+‖Gsignal A (valRadius R) true y‖^2)≤
 mesh L M*∑p:Bool×Bool×ZMod M,wSigned p.1 p.2.1*
   ‖mix p.2.1 (Gsignal A (valRadius R) p.1 (site L z s false p.2.2))
       (Gsignal A (valRadius R) p.1 (site L z s true p.2.2))‖^2:=by
 have h:=true_shifted_of_certificate l lm al ah ds pa R A z s hz hs
 simp_rw[actual_pair l] at h
 have hm:(0:ℝ)<M:=by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne M)
 have d:0≤mesh L M:=by unfold mesh Tperiod;positivity
 have k:=mul_le_mul_of_nonneg_left h d
 rw[integral_gradient l]
 apply le_trans (le_of_eq ?_) k
 unfold mesh;field_simp <;>ring
#print axioms integral_of_certificates
#print axioms grad_pair_true
end
end SphericalDesigns.Wind

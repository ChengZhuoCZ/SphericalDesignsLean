import SphericalDesigns.WindowFiber.All
import SphericalDesigns.WindowFiber.EquationConditional
namespace SphericalDesigns.Wind
open Real Finset Complex
noncomputable section
set_option maxHeartbeats 1800000
/-- The full paper inequality (9), with the true shifted coordinates, physical
step size, continuous unweighted L² integral, both gradient directions,
two offset radii and signed half-difference retained. -/
theorem equation_nine {L M:ℕ}[NeZero M](l:0<L)(lm:L<M)(al:1057/1000≤(M:ℝ)/L)(ah:(M:ℝ)/L≤1060/1000)
 (R:Bool)(A:Frequencies L→ℂ)(z s:Shift M)(hz:∀j,|z j|≤Z)(hs:∀j,|s j|≤S):
 (21/10000:ℝ)*(∫y in (0:ℝ)..Tperiod L,‖Gsignal A (valRadius R) false y‖^2+‖Gsignal A (valRadius R) true y‖^2)≤
 mesh L M*∑p:Bool×Bool×ZMod M,wSigned p.1 p.2.1*
   ‖mix p.2.1 (Gsignal A (valRadius R) p.1 (site L z s false p.2.2))
       (Gsignal A (valRadius R) p.1 (site L z s true p.2.2))‖^2:=
 integral_of_certificates l lm al ah all_diag_checked all_pair_checked R A z s hz hs
#print axioms equation_nine
end
end SphericalDesigns.Wind

import SphericalDesigns.WindTail.ReflectedEnergy
import SphericalDesigns.WindTail.DisjointSamples
namespace SphericalDesigns.Mask.Tail
open Real Finset Set MeasureTheory Coefficients
open scoped Interval
noncomputable section
set_option maxHeartbeats 1600000
/-- L² energy of a complex high order is summed componentwise, not bounded
by extra polarization factors. At this step a is one real coefficient vector. -/
theorem negative_sample_energy {r k L:ℕ}(top:r+2+k<L)(a:Fin (k+1)→ℝ)(s:Finset ℕ)(y:ℕ→ℝ)
 (sep:∀i∈s,∀j∈s,i<j→y i+1≤y j)
 (inside:∀j∈s,π*L≤y j-1/2 ∧ y j+1/2≤2*π*L)
 (ratio:∀j∈s,∀z∈Icc (y j-1/2) (y j+1/2),|wScale L (y j)|≤101/100*|wScale L z|):
 (∑j∈s,|wScale L (y j)| *fieldPair r k L a false (y j))
 ≤404/100*(2*∑i,(a i)^2):=by
 let N:=scaledField L (Nsum r k a);let E:=scaledField L (Esum r k a)
 have lp:0<L:=by omega
 have lpr:0<(L:ℝ):=by exact_mod_cast lp
 have ww:Continuous (fun z=>|wScale L z|):=by unfold wScale;fun_prop
 have df:Differentiable ℝ (Nsum r k a):=fun z=>(native_jets r k a z).1.differentiableAt
 have dg:Differentiable ℝ (Esum r k a):=fun z=>(native_jets r k a z).2.differentiableAt
 have nd:Differentiable ℝ N:=fun z=>(scaled_der (L:=L) (df (z/L)).hasDerivAt).differentiableAt
 have ed:Differentiable ℝ E:=fun z=>(scaled_der (L:=L) (dg (z/L)).hasDerivAt).differentiableAt
 have nc:Continuous (deriv N):=scaled_jet_cont (native_jet_cont ..).1 df
 have ec:Continuous (deriv E):=scaled_jet_cont (native_jet_cont ..).2 dg
 have nc':Continuous N:=nd.continuous
 have ec':Continuous E:=ed.continuous
 have ord:π*(L:ℝ)≤2*π*L:=by nlinarith only[mul_nonneg pi_pos.le lpr.le]
 let J:=(∫z in π*L..(2*π*L),|wScale L z| *fieldPair r k L a false z)
 let K:=(∫z in π*L..(2*π*L),|wScale L z| *fieldPair r k L a true z)
 have hJ:J=2*∑i,(a i)^2:=(reflected_integral _ _ _ _ lp false).trans (scaled_field_energy lp _)
 have hK:K≤2*∑i,(a i)^2:=(reflected_integral _ _ _ _ lp true).le.trans (scaled_derivative_energy top _)
 have sums:=fun (f:ℝ→ℝ)(fd:Differentiable ℝ f)(dc:Continuous (deriv f))=>
   sum_weighted_samples (fun z=>(fd z).hasDerivAt) dc ww (fun _=>abs_nonneg _) s y sep ord inside ratio
 have n:=sums N nd nc;have e:=sums E ed ec
 have sum_eq:
  (∫z in π*L..(2*π*L),|wScale L z| *((N z)^2+(deriv N z)^2))+
  (∫z in π*L..(2*π*L),|wScale L z| *((E z)^2+(deriv E z)^2))=J+K:=by
   have intg(f:ℝ→ℝ)(c:Continuous f):IntervalIntegrable (fun z=>|wScale L z| *f z) volume (π*L) (2*π*L):=(ww.mul c).intervalIntegrable _ _
   simp only[J,K,fieldPair,Bool.false_eq_true,ite_false,ite_true]
   rw[←intervalIntegral.integral_add (intg _ ((nc'.pow 2).add (nc.pow 2))) (intg _ ((ec'.pow 2).add (ec.pow 2))),
      ←intervalIntegral.integral_add (intg _ ((nc'.pow 2).add (ec'.pow 2))) (intg _ ((nc.pow 2).add (ec.pow 2)))]
   apply intervalIntegral.integral_congr;intro z _;dsimp only;change _=_;dsimp only[N,E];ring
 simp only[fieldPair,Bool.false_eq_true,ite_false,mul_add,sum_add_distrib]
 change (∑j∈s,|wScale L (y j)| *(N (y j))^2)+(∑j∈s,|wScale L (y j)| *(E (y j))^2)≤_
 linarith only[n,e,sum_eq,hJ,hK]
#print axioms negative_sample_energy
end
end SphericalDesigns.Mask.Tail

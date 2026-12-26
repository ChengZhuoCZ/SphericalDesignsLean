import SphericalDesigns.Box954.JacobianContinuity
import SphericalDesigns.Box954.ResidualContinuity
import SphericalDesigns.Box954.AgreeNumbering
import SphericalDesigns.Box954.CoupledCLM
import SphericalDesigns.ExactOpaque
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
open scoped InnerProductSpace InnerProduct
noncomputable section
set_option maxHeartbeats 1200000
set_option maxRecDepth 32768
private lemma lin_solve {X Y:Type*}[NormedAddCommGroup X][NormedSpace ℝ X]
 [NormedAddCommGroup Y][NormedSpace ℝ Y] (a:X→L[ℝ]Y)(b:Y→L[ℝ]X)
 (right:∀v,a (b v)=v)(v:Y):a.toLinearMap (b.toLinearMap v)=v:=right v
private lemma generic_right {X F:Type*} [NormedAddCommGroup X][InnerProductSpace ℝ X][CompleteSpace X]
 [NormedAddCommGroup F][InnerProductSpace ℝ F][FiniteDimensional ℝ F]
 (a:X→L[ℝ]F)(ok:IsUnit (CanonicalRight.gram a))(v:F):
 a.toLinearMap ((CanonicalRight.solve a).toLinearMap v)=v:=
 lin_solve a (CanonicalRight.solve a) (CanonicalRight.solves a ok) v
private lemma chart_as_lin (q:chartCell): (chartJ q).toLinearMap=actualJ q:=
 LinearMap.coe_toContinuousLinearMap (actualJ q)
/-- The two remaining quantitative estimates are named for the exact
manuscript objects. They are not assumed by any unconditional degree proof. -/
theorem full_of_spec_and_seed(guards:AtSite.readyGuards)
 (lower:∀q y,Real.sqrt (0.0017:ℝ)*‖y‖≤‖((chartJ q)†) y‖)
 (seed:∀q y,⟪y,seedValue q⟫_ℝ≤(0.034+0.0001/Real.sqrt 0.0017)*‖((chartJ q)†) y‖):
 HasSquareDesign 953:=by
 let R(q:chartCell):FF→L[ℝ]EE:=CanonicalRight.solve (chartJ q)
 have p:0<Real.sqrt (0.0017:ℝ):=by positivity
 have unit(q):IsUnit (CanonicalRight.gram (chartJ q)):=CanonicalRight.unit_of_coercive (chartJ q) p (lower q)
 have rcont:Continuous R:=CanonicalRight.cont jac_cont unit
 have qc:Continuous (pairChart (E:=EE)):=((continuous_fst.comp continuous_subtype_val).subtype_mk _)
 have wc:Continuous (fun z:productDomain EE=>z.val.2):=continuous_snd.comp continuous_subtype_val
 have small(z:productDomain EE):‖z.val.2‖≤(85/1000:ℝ):=by simpa only[Metric.mem_closedBall,dist_zero_right] using z.property.2
 have right(q:chartCell)(v:FF):chartJ q (CanonicalRight.solve (chartJ q) v)=v:=CanonicalRight.solves (chartJ q) (unit q) v
 refine full_from_clm (E:=EE) guards chartV
   (fun z=>by rw[show (∑j,(chartV z j).energy)=‖z.val.2‖^2 from energy_is_true_norm _]
              exact pow_le_pow_left₀ (norm_nonneg _) (small z) 2)
   (fun j i=>(continuous_motion_coord (⟨j,.inl i⟩:CloudVertex) true).comp wc)
   (fun j i=>(continuous_motion_coord (⟨j,.inl i⟩:CloudVertex) false).comp wc)
   (fun j i=>(continuous_motion_coord (⟨j,.inr i⟩:CloudVertex) true).comp wc)
   (fun j i=>(continuous_motion_coord (⟨j,.inr i⟩:CloudVertex) false).comp wc)
   chartJ (fun q=>CanonicalRight.solve (chartJ q)) ?_ ?_ ?_
 · intro q v; term_without_expected right q v
 · intro z;rw[numbered_agrees]
   change ‖R (pairChart z) (oscValue (pairChart z) z.val.2-actualJ (pairChart z) z.val.2)‖≤85/1000
   let q:=pairChart z
   let w:=z.val.2
   have h:=physical_taylor q w
   have wcap:‖w‖^2≤0.085^2:=by rw[show (0.085:ℝ)=85/1000 by norm_num];exact pow_le_pow_left₀ (norm_nonneg _) (small z) 2
   have rem:=h.trans (mul_le_mul_of_nonneg_left wcap (by positivity))
   have zer:=CanonicalRight.exact_dual (chartJ q) (unit q) (seedValue q) (by positivity) (seed q)
   have op:=CanonicalRight.norm_bound (chartJ q) p (lower q)
   have e:=uniform_nonlinear_radius (R q) _ _ op zer rem
   have cancel:seedValue q+(oscValue q w-seedValue q-actualJ q w)=oscValue q w-actualJ q w:=by abel
   rw[cancel] at e
   rw[show (0.085:ℝ)=85/1000 by norm_num] at e
   term_without_expected e
 · have cv:=value_cont qc wc
   have jj:Continuous (fun z:productDomain EE=>actualJ (pairChart z) z.val.2):=(jac_cont.comp qc).clm_apply wc
   rw[show (fun z:productDomain EE=> -R (pairChart z) (trueMovement chartV z-chartJ (pairChart z) z.val.2))=
     (fun z:productDomain EE=> -R (pairChart z) (oscValue (pairChart z) z.val.2-actualJ (pairChart z) z.val.2)) by funext z;rw[numbered_agrees];rfl]
   exact (((rcont.comp qc).clm_apply (cv.sub jj)).neg)
#print axioms full_of_spec_and_seed
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

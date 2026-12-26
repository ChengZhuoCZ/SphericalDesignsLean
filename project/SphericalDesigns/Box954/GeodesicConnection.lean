import SphericalDesigns.Mass954.LatitudeDrift
import SphericalDesigns.SphericalChart
open scoped RealInnerProductSpace
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Real Finset SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 950000
/-- Uses the original spherical exponential, not a surrogate colatitude
chart. In the local tangent frame u is the signed southerly component of
the scaled motion, while R is its nonnegative Euclidean magnitude. -/
theorem physical_exponential_drift (p:Sphere2)(w:Ambient)(orth:⟪p.val,w⟫=0)
 {θ L R u:ℝ}(hL:950≤L)(hR:0≤R)(small:R≤85/1000)(l:43/10≤L*θ)(h:43/10≤L*(π-θ))
 (P:p.val 2=cos θ)(N:‖w‖=R/L)(U:w 2= -(u/L)*sin θ)(comp:|u|≤R):
 |L*(arccos ((exponential p w orth).val 2)-θ)-u|≤(13/100)*R^2 ∧
 |L*(arccos ((exponential p w orth).val 2)-θ)|≤R:=by
 have Lp:0<L:=by linarith
 have lo:0≤θ:=by by_contra! a;have:=mul_neg_of_pos_of_neg Lp a;linarith
 have hi:θ≤π:=by by_contra! a;have:=mul_neg_of_pos_of_neg Lp (by linarith:π-θ<0);linarith
 have coord:(exponential p w orth).val 2=cos (R/L)*cos θ+Real.sinc (R/L)*(-(u/L)*sin θ):=by
  change Real.cos ‖w‖*p.val 2+Real.sinc ‖w‖*w 2=_
  rw[P,U,N]
 by_cases zero:R=0
 · have ui:u=0:=by rw[zero] at comp;exact abs_nonpos_iff.mp comp
   rw[coord,zero,ui];simp[arccos_cos lo hi]
 · have Rpos:0<R:=lt_of_le_of_ne hR (Ne.symm zero)
   have a:|u/R|≤1:=by rw[abs_div,abs_of_pos Rpos,div_le_one Rpos];exact comp
   have wel:(u/R)*R=u:=div_mul_cancel₀ _ zero
   have cap:0≤R/L:=div_nonneg hR Lp.le
   have elm:cos (R/L)*cos θ+Real.sinc (R/L)*(-(u/L)*sin θ)=movedZ θ (u/R) (R/L):=by
    unfold movedZ;rw[Real.sinc_of_ne_zero (div_ne_zero zero Lp.ne')];field_simp [zero,Lp.ne'];ring
   rw[coord,elm]
   change |L*(movedθ θ (u/R) (R/L)-θ)-u| ≤ _ ∧ |L*(movedθ θ (u/R) (R/L)-θ)| ≤ _
   have d:=actual_geodesic_drift hL hR small a l h
   rw[wel] at d
   have yl:R/L≤θ:=(div_le_iff₀ Lp).mpr (by nlinarith only[l,small])
   have yh:θ+R/L≤π:=by have t:R/L≤π-θ:=(div_le_iff₀ Lp).mpr (by nlinarith only[h,small]);linarith
   have e:=enclosed_θ a cap yl yh
   refine ⟨d,?_⟩;rw[abs_mul,abs_of_pos Lp,mul_comm (L:ℝ),←le_div_iff₀ Lp]
   exact abs_le.mpr ⟨by linarith only[e.1],by linarith only[e.2]⟩
/-- South components have zero sum on THIS polygon, not just globally. -/
theorem polygon_drift {I:Type*}[Fintype I](δ u R:I→ℝ)(z:∑i,u i=0)
 (h:∀i,|δ i-u i|≤13/100*R i^2):
 |∑i,δ i|≤13/100*∑i,R i^2:=by
 have e:(∑i,δ i)=(∑i,(δ i-u i)):=by rw[sum_sub_distrib,z,sub_zero]
 rw[e,mul_sum]
 exact (abs_sum_le_sum_abs ..).trans (sum_le_sum fun i _ => h i)
#print axioms physical_exponential_drift
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954

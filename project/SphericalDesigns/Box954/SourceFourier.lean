import SphericalDesigns.PolygonPhase
import SphericalDesigns.Box954.CanonicalVertices
import SphericalDesigns.MeasuredColumns
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
noncomputable section
lemma ringSource(q:ℕ)(hq:q≠0)(m k:ℕ)(θ s:ℝ):
 (∑i:Fin q,measuredMode m k (latlon θ (polygonAngle q s i)))=
   if q∣m then (q:ℂ)*measuredMode m k (latlon θ (anchorAngle q s)) else 0:=by
 simp_rw[measured_latlon,phaseat]
 have h:=regular_ring_alias q m (rootUnity q) (Complex.isPrimitiveRoot_exp q hq)
 rw[←Fin.sum_univ_eq_sum_range] at h
 simp only[←pow_mul] at h
 rw[←Finset.mul_sum,←Finset.sum_mul,h]
 split_ifs <;>ring
def siteAngle(q:chartCell)(j:Fin 504)(b:Bool):ℝ:=phi j (chartSign j
 (siteZ j (q.val true j)+(if b then physicalSpread j (q.val true j) (q.val false j) else -physicalSpread j (q.val true j) (q.val false j))))
def sparseSource(n m k:ℕ)(θ s:ℝ):ℂ:=
 if n=0 then 0 else if n∣m then (n:ℂ)*measuredMode m k (latlon θ (anchorAngle n s)) else 0
lemma ringSourceAll(n m k:ℕ)(θ s:ℝ):
 (∑i:Fin n,measuredMode m k (latlon θ (polygonAngle n s i)))=sparseSource n m k θ s:=by
 by_cases z:n=0
 · subst n;simp [sparseSource]
 · simpa only[sparseSource,if_neg z] using ringSource n z m k θ s
/-- No interpolation or fitted centers: this is exactly the Fourier
residual on the two original staggered polygons of each of 504 groups. -/
theorem original_seed_alias(q:chartCell)(m k:ℕ):
 (∑i:CloudVertex,measuredMode m k (seed954 (globalOffset q) i))=
 ∑j:Fin 504,(sparseSource (firstSize j) m k (siteAngle q j true) (phaseA j)+
             sparseSource (secondSize j) m k (siteAngle q j false) (phaseB j)):=by
 rw[Fintype.sum_sigma];apply sum_congr rfl;intro j _
 rw[Fintype.sum_sum_type]
 apply congrArg₂ (·+·)
 · rw[←ringSourceAll];apply sum_congr rfl;intro i _
   simp only[seed954,globalOffset,siteAngle,if_true,actual_phase_A]
 · rw[←ringSourceAll];apply sum_congr rfl;intro i _
   simp only[seed954,globalOffset,siteAngle,Bool.false_eq_true,if_false,actual_phase_B,sub_eq_add_neg]
#print axioms original_seed_alias
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

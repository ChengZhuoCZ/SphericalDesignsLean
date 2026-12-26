import SphericalDesigns.Box954.CanonicalVertices
import SphericalDesigns.Box954.ActualTangents
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1000000
lemma tanLength(θ f u v:ℝ):‖tangentAt θ f u v‖=sqrt (u^2+v^2)/954:=by
 have z:=congrArg Real.sqrt (tangent_norm θ f u v)
 rw[Real.sqrt_sq (mul_nonneg (by norm_num : (0:ℝ)≤954) (norm_nonneg _))] at z
 linarith only[z]
lemma moveAngle(θ f u v:ℝ):
 arccos ((exponential (latlon θ f) (tangentAt θ f u v) (tangent_normal ..)).val 2)
   =latitudeAfter 954 θ u v:=by
 unfold latitudeAfter
 congr 1
 change cos ‖tangentAt θ f u v‖*cos θ+sinc ‖tangentAt θ f u v‖*(-(u/954)*sin θ)=_
 rw[tanLength];ring
lemma canonical_delta{n:ℕ}(θ:ℝ)(f u v:Fin n→ℝ)(z:∑i,u i=0)(i:Fin n):
 (geometricRing θ f u v z).δ i=954*(latitudeAfter 954 θ (u i) (v i)-θ):=by
 change 954*(arccos ((exponential (latlon θ (f i)) (tangentAt θ (f i) (u i) (v i)) _).val 2)-θ)=_
 rw[moveAngle]
theorem actual_local_delta(j:Fin 504)(o u v:ℝ):
 954*(latitudeAfter 954 (phi j (chartSign j o)) (chartSign j u) v-phi j (chartSign j o))=
 chartSign j (954*(latitudeAfter 954 (localPhi j o) u v-localPhi j o)):=by
 unfold chartSign
 by_cases s:252≤j.val
 · rw[if_pos s,if_pos s,if_pos s,←south_global_angle j s,latitudeAfter_mirror];ring
 · have idx:geoSlot j=j:=by apply Fin.ext;change min j.val (503-j.val)=j.val;omega
   simp [s,localPhi,idx]
def canonDelta(q:chartCell)(V:(j:Fin 504)→LocalDirections j)(j:Fin 504):VertexAt j→ℝ
 | .inl i=>(canonSite q phaseA phaseB j (V j)).a.δ i
 | .inr i=>(canonSite q phaseA phaseB j (V j)).b.δ i
/-- For the SAME numbered moved spherical point, its true global signed
colatitude increment equals the signed local increment that drove all the
box coefficients, with the necessary reversal in the southern chart. -/
theorem shared_delta(q:chartCell)(V:(j:Fin 504)→LocalDirections j)(i:CloudVertex):
 954*(arccos ((exponential (seed954 (globalOffset q) i) (actualVelocity q V i) (actualOrtho q V i)).val 2)-
 phi i.1 (chartSign i.1 (globalOffset q i.1 i.2)))=chartSign i.1 (canonDelta q V i.1 i.2):=by
 rcases i with ⟨j,i⟩
 have a:=actual_local_delta j (globalOffset q j i) (vNorth (V j) i) (vEast (V j) i)
 change 954*(arccos ((exponential (latlon _ _) (tangentAt _ _ _ _) _).val 2)-_)=_
 rw[moveAngle,a]
 congr 1
 cases i <;>exact (canonical_delta ..).symm
#print axioms shared_delta
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

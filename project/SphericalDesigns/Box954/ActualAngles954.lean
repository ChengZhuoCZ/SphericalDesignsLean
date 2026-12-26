import SphericalDesigns.Box954.JoinedSphere
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Complex Finset SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 900000
def actualPoint(q:chartCell)(V:(j:Fin 504)→LocalDirections j)(i:CloudVertex):Sphere2:=
  exponential (seed954 (globalOffset q) i) (actualVelocity q V i) (actualOrtho q V i)
def localSourceSign(j:Fin 504):ℝ:=if 252≤j.val then -1 else 1
lemma chartSign_eq(j:Fin 504)(x:ℝ):chartSign j x=localSourceSign j*x:=by
 unfold chartSign localSourceSign;split_ifs <;>ring
def chartBase(j:Fin 504):ℝ:=((j.val:ℝ)+3/4)*(2*π*954/1009)
private lemma recenter_angle(a b c d e:ℝ)(h:954*(a-(b+c*d)/954)=c*e):954*a=b+c*(d+e):=by linear_combination (norm:=ring) h
private lemma angle_formula(j:Fin 504)(a d e:ℝ)(h:954*(a-phi j (chartSign j d))=chartSign j e):
 954*a=chartBase j+localSourceSign j*(d+e):=by
 have u:=chartSign_eq j d;have v:=chartSign_eq j e
 rw[u,v] at h
 exact recenter_angle a (chartBase j) (localSourceSign j) d e h
lemma actual_angle(q:chartCell)(V:(j:Fin 504)→LocalDirections j)(j:Fin 504)(i:VertexAt j):
 954*Real.arccos ((actualPoint q V ⟨j,i⟩).val 2)=chartBase j+
  localSourceSign j*(globalOffset q j i+canonDelta q V j i):=
 angle_formula j (Real.arccos ((actualPoint q V ⟨j,i⟩).val 2)) (globalOffset q j i) (canonDelta q V j i)
  (shared_delta q V ⟨j,i⟩)
#print axioms actual_angle
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

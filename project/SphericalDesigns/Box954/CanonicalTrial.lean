import SphericalDesigns.PolygonAngles
import SphericalDesigns.Box954.CanonicalRing
import SphericalDesigns.Box954.TrialDomain
import SphericalDesigns.Box954.FamilyContinuity
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1100000
/-- Trial directions live in the same fixed finite-dimensional linear space
for all latitude boxes. Only the mean meridional component on each polygon
is prescribed, consistently with the manuscript's correction space. -/
structure LocalDirections(j:Fin 504) where
 an:Fin (firstSize j)→ℝ
 ae:Fin (firstSize j)→ℝ
 bn:Fin (secondSize j)→ℝ
 be:Fin (secondSize j)→ℝ
 zeroA:∑i,an i=0
 zeroB:∑i,bn i=0
def LocalDirections.energy{j:Fin 504}(V:LocalDirections j):ℝ:=
 (∑i,((V.an i)^2+(V.ae i)^2))+(∑i,((V.bn i)^2+(V.be i)^2))
def canonSite(q:chartCell)(a b:Fin 504→ℝ)(j:Fin 504)(v:LocalDirections j):AtSite j:=
 let X:=q.val true j;let Y:=q.val false j
 let s:=physicalSpread j X Y;let z:=siteZ j X
 {X:=X,Y:=Y,s:=s,inside:=in_physical q.property j,
  shape:=spread_shape j (in_physical q.property j),
  a:=geometricRing (localPhi j (z+s)) (polygonAngle _ (a j)) v.an v.ae v.zeroA,
  b:=geometricRing (localPhi j (z-s)) (polygonAngle _ (b j)) v.bn v.be v.zeroB}
lemma canonical_energy(q:chartCell)(a b:Fin 504→ℝ)(j:Fin 504)(v:LocalDirections j):
 (canonSite q a b j v).E=v.energy:=by unfold AtSite.E canonSite LocalDirections.energy;dsimp only;rw[geometric_power,geometric_power]
variable {T:Type*}[TopologicalSpace T]
theorem canon_charts(q:T→chartCell)(hq:Continuous q)(a b:Fin 504→ℝ)
 (v:(t:T)→(j:Fin 504)→LocalDirections j)
 (az:∀j i,Continuous (fun t=>(v t j).an i))(ax:∀j i,Continuous (fun t=>(v t j).ae i))
 (bz:∀j i,Continuous (fun t=>(v t j).bn i))(bx:∀j i,Continuous (fun t=>(v t j).be i)):
 AtSite.FamilyCharts (fun t j=>canonSite (q t) a b j (v t j)):=by
 have hz(c:Bool)(j:Fin 504):Continuous (fun t=>(q t).val c j):=
    (continuous_apply j).comp ((continuous_apply c).comp (continuous_subtype_val.comp hq))
 have hs(j:Fin 504):Continuous (fun t=>physicalSpread j ((q t).val true j) ((q t).val false j)):=
    continuous_spread j (hz true j) (hz false j)
 have base(j:Fin 504):Continuous (fun t=>siteZ j ((q t).val true j)):=(hz true j).div_const _
 constructor
 · exact hz true
 · exact hz false
 · exact hs
 · intro j i
   apply continuous_tangent _ continuous_const (az j i) (ax j i)
   exact (continuous_const.add ((base j).add (hs j))).div_const _
 · intro j i
   apply continuous_tangent _ continuous_const (bz j i) (bx j i)
   exact (continuous_const.add ((base j).sub (hs j))).div_const _
 · exact az
 · exact bz
#print axioms canonical_energy
#print axioms canon_charts
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

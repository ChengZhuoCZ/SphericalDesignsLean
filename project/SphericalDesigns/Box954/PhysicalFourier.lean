import SphericalDesigns.Box954.FourierPairing
import SphericalDesigns.Box954.PhysicalHarmonicColumn
import SphericalDesigns.Box954.SourceFourier
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
open scoped RealInnerProductSpace ComplexConjugate
noncomputable section
private theorem readSum{I:Type*}[Fintype I](t:ℕ)(A:I→FullRows t)(d:Fin t)(m:Fin (d.val+1)):
 complexTest (observeRows t A) d m=∑i,toMode t d m (A i):=by
 rw[←map_sum,readMode];rfl
theorem concrete_source_component(q:chartCell)(d:Fin 953)(m:Fin (d.val+1)):
 let a:=m.val+1;let k:=d.val+1-a
 complexTest (seedValue q) d m=
 ∑j:Fin 504,(sparseSource (firstSize j) a k (siteAngle q j true) (phaseA j)+
             sparseSource (secondSize j) a k (siteAngle q j false) (phaseB j)):=by
 dsimp only;rw[seedValue,readSum,←original_seed_alias]
 apply sum_congr rfl;intro i _;exact complexRead 953 d m (originalSeed q i)
def laneCoeff(q:chartCell)(i:CloudVertex)(north:Bool)(d:Fin 953)(m:Fin (d.val+1)):ℂ:=
 let a:=m.val+1;let k:=d.val+1-a;let th:=vertexTheta q i;let ph:=vertexAz i
 if north then (localSourceSign i.1/954:ℝ) • (((realModeNorm a*northCol a k th:ℝ):ℂ)*phase a ph)
 else (1/954:ℝ) • (((realModeNorm a*eastCol a k th:ℝ):ℂ)*Complex.I*phase a ph)
theorem actual_lane_expansion(q:chartCell)(y:OscRows 953)(i:CloudVertex)(b:Bool):
 rawProbe q y (i,b)=∑d,∑m,((conj (complexTest y d m))*laneCoeff q i b d m).re:=by
 rw[rawProbe,actual_pair_modes]
 apply sum_congr rfl;intro d _;apply sum_congr rfl;intro m _
 have h:=true_polar_column q i d m
 cases b
 · rw[h.2];rfl
 · rw[h.1];rfl
#print axioms concrete_source_component
#print axioms actual_lane_expansion
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

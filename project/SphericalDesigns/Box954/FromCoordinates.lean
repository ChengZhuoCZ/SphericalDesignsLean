import SphericalDesigns.Box954.ActualSite
import SphericalDesigns.Box954.ActualTangents
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1300000
def splitRoot(j:Fin 504)(x y:ℝ):ℝ:=sqrt (1/4+2*siteV j x y-(siteZ j x)^2)
theorem original_split_root(j:Fin 504){x y:ℝ}
 (h:(Transition.Geom.atRing (Transition.Geom.Tables.grid sourceIndex) (distIx j)).represented x y):
 (splitRoot j x y)^2=1/4+2*siteV j x y-(siteZ j x)^2:=by
 apply Real.sq_sqrt
 by_cases w:(distIx j).val=0
 · simp only[siteV,if_pos w];ring_nf <;> exact le_refl _
 · have v:=Transition.Geom.Raw.physical _ (Transition.Geom.Tables.all_grid sourceIndex (distIx j))
       (show 0<(distIx j).val by omega) h (original_lower j) (original_top j)
   change 0≤1/4+2*(if (distIx j).val=0 then _ else y/(mass j.val:ℝ))-(x/(mass j.val:ℝ))^2
   rw[if_neg w]; exact le_of_lt (lt_trans (by norm_num : (0:ℝ)<1/4000) v.1)
structure Velocity(j:Fin 504) where
 dirA : Fin (firstSize j) → ℝ
 merA : Fin (firstSize j) → ℝ
 zonA : Fin (firstSize j) → ℝ
 dirB : Fin (secondSize j) → ℝ
 merB : Fin (secondSize j) → ℝ
 zonB : Fin (secondSize j) → ℝ
 zeroA : ∑i,merA i=0
 zeroB : ∑i,merB i=0
def Velocity.power{j}(V:Velocity j):ℝ:=
 (∑i,(V.merA i^2+V.zonA i^2))+(∑i,(V.merB i^2+V.zonB i^2))
def fromCoordinates(j:Fin 504)(X Y:ℝ)
 (ok:(Transition.Geom.atRing (Transition.Geom.Tables.grid sourceIndex) (distIx j)).represented X Y)
 (V:Velocity j):AtSite j where
 X:=X
 Y:=Y
 s:=splitRoot j X Y
 inside:=ok
 shape:=original_split_root j ok
 a:=physicalRing (localPhi j (siteZ j X+splitRoot j X Y)) V.dirA V.merA V.zonA V.zeroA
 b:=physicalRing (localPhi j (siteZ j X-splitRoot j X Y)) V.dirB V.merB V.zonB V.zeroB
theorem coordinates_power(j:Fin 504)(X Y:ℝ)(ok)(V:Velocity j):
 (fromCoordinates j X Y ok V).E=V.power:=by
 unfold AtSite.E fromCoordinates Velocity.power
 rw[physicalRing_power,physicalRing_power]
theorem coordinates_deltaA(j:Fin 504)(X Y:ℝ)(ok)(V:Velocity j)(i:Fin (firstSize j)):
 (fromCoordinates j X Y ok V).a.δ i =
 let θ:=localPhi j (siteZ j X+splitRoot j X Y)
 954*(latitudeAfter 954 θ (V.merA i) (V.zonA i)-θ):=physicalRing_delta .. 
theorem coordinates_deltaB(j:Fin 504)(X Y:ℝ)(ok)(V:Velocity j)(i:Fin (secondSize j)):
 (fromCoordinates j X Y ok V).b.δ i =
 let θ:=localPhi j (siteZ j X-splitRoot j X Y)
 954*(latitudeAfter 954 θ (V.merB i) (V.zonB i)-θ):=physicalRing_delta ..
theorem coordinate_global_budget (X Y:Fin 504→ℝ) (ok:∀j:Fin 504,(Transition.Geom.atRing (Transition.Geom.Tables.grid sourceIndex) (distIx j)).represented (X j) (Y j))(V:(j:Fin 504)→Velocity j):
 (∑j,(fromCoordinates j (X j) (Y j) (ok j) (V j)).E)=∑j,(V j).power:=by
 apply sum_congr rfl;intro j _;exact coordinates_power ..
/-- No numerical proxy: the two true, nonlinearly moved polygon moments
equal the left-hand side used in the signed analytic forcing. -/
theorem factor_is_true_moment {j:Fin 504}(P:AtSite j)(b:ℕ):
 P.base b+P.moved b =
 ((∑i,(siteZ j P.X+P.s+P.a.δ i)^b)+(∑i,(siteZ j P.X-P.s+P.b.δ i)^b))/(b.factorial:ℝ)
  - siteMass j*originLinear b (siteZ j P.X) (siteV j P.X P.Y):=by
 simpa only[AtSite.base,AtSite.moved,siteZ,siteV,siteMass,signedRemainder] using
  (actual_moved_power j b P.shape P.a.δ P.b.δ).symm
#print axioms factor_is_true_moment
#print axioms original_split_root
#print axioms coordinates_deltaA
#print axioms coordinate_global_budget
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

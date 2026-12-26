import SphericalDesigns.Interval.LightGeometrySound
import SphericalDesigns.Interval.LightGeometry.P00
import SphericalDesigns.Interval.LightGeometry.P01
import SphericalDesigns.Interval.LightGeometry.P02
import SphericalDesigns.Interval.LightGeometry.P03
import SphericalDesigns.Interval.LightGeometry.P04
import SphericalDesigns.Interval.LightGeometry.P05
import SphericalDesigns.Interval.LightGeometry.P06
import SphericalDesigns.Interval.LightGeometry.P07
import SphericalDesigns.Interval.LightGeometry.P08
import SphericalDesigns.Interval.LightGeometry.P09
import SphericalDesigns.Interval.LightGeometry.P10
namespace SphereCert.Geometry
open Certificates
theorem original699:GeometryRange 301 999:=(joinRanges (joinRanges (joinRanges (joinRanges (joinRanges (joinRanges (joinRanges (joinRanges (joinRanges (joinRanges pack0 pack1) pack2) pack3) pack4) pack5) pack6) pack7) pack8) pack9) pack10)
/-- Complete geometric threshold only. No assertion here about Jacobians or the nonlinear existence test. -/
theorem actual_sites_every_degree (t:ℕ) (hl:301≤t) (hu:t≤999) :
    ∃ gs:List Ring, (gs.map (fun g=>g.q+g.r)).sum=(t+1)^2 ∧
      (∀g∈gs,3<((t+1:ℕ):ℝ)*Real.sin (g.a/den:ℝ) ∧ (g.q:ℝ)<4*(t+1:ℕ)*Real.sin (g.a/den:ℝ) ∧
        (0<g.r → 3<((t+1:ℕ):ℝ)*Real.sin (g.b/den:ℝ) ∧ (g.r:ℝ)<4*(t+1:ℕ)*Real.sin (g.b/den:ℝ))) ∧
      (∀p∈gs.zip gs.tail,(lastA p.1:ℝ)/den+1/((t+1:ℕ):ℝ)<(p.2.a:ℝ)/den) ∧
      (∀g,(g,gs.length/2)∈gs.zipIdx → (g.a:ℝ)/den+1/((2*(t+1):ℕ):ℝ)<(g.b:ℝ)/den) := by
  obtain ⟨gs,v⟩:=original699 t hl hu
  exact ⟨gs,(verified_properties v).1.2.2,real_sites v,real_group_gaps v,real_central_gap v⟩
#print axioms original699
#print axioms actual_sites_every_degree
end SphereCert.Geometry

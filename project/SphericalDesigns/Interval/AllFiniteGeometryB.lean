import SphericalDesigns.Interval.LightBSound
import SphericalDesigns.Interval.LightGeometryB.B00
import SphericalDesigns.Interval.LightGeometryB.B01
import SphericalDesigns.Interval.LightGeometryB.B02
import SphericalDesigns.Interval.LightGeometryB.B03
import SphericalDesigns.Interval.LightGeometryB.B04
import SphericalDesigns.Interval.LightGeometryB.B05
import SphericalDesigns.Interval.LightGeometryB.B06
import SphericalDesigns.Interval.LightGeometryB.B07
import SphericalDesigns.Interval.LightGeometryB.B08
import SphericalDesigns.Interval.LightGeometryB.B09
import SphericalDesigns.Interval.LightGeometryB.B10
namespace SphereCert.Geometry
open BlueCert
theorem original44:BlueRange 257 300:=(joinBlue (joinBlue (joinBlue (joinBlue (joinBlue (joinBlue (joinBlue (joinBlue (joinBlue (joinBlue gr0 gr1) gr2) gr3) gr4) gr5) gr6) gr7) gr8) gr9) gr10)
theorem all44geometry (t:ℕ) (hl:257≤t) (hu:t≤300):
    ∃gs:List Ring,(gs.map (fun g=>g.q+g.r)).sum=(t+1)^2 ∧
    (∀g∈gs,1<2*(t+1:ℕ)*Real.sin (g.a/den:ℝ)*Real.sin (Real.pi/(2*g.q)) ∧
    (0<g.r → 1<2*(t+1:ℕ)*Real.sin (g.b/den:ℝ)*Real.sin (Real.pi/(2*g.r)))) ∧
    (∀p∈gs.zip gs.tail,(lastA p.1:ℝ)/den+1/((t+1:ℕ):ℝ)<(p.2.a:ℝ)/den) := by
  obtain ⟨gs,v⟩:=original44 t hl hu
  exact ⟨gs,(blueProperties v).1,blueRings v,blueGaps v⟩
#print axioms all44geometry
end SphereCert.Geometry

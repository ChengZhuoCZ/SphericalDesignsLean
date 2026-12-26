import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows606 : Fast.Chunk cfg 606 2 :=
  Fast.Band.valid (r:=7) (k:=40) (s:=1) (by decide +kernel)
theorem rows608 : Fast.Chunk cfg 608 2 :=
  Fast.Band.valid (r:=7) (k:=42) (s:=1) (by decide +kernel)
theorem rows610 : Fast.Chunk cfg 610 2 :=
  Fast.Band.valid (r:=7) (k:=44) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104

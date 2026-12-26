import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows579 : Fast.Chunk cfg 579 1 :=
  Fast.Band.valid (r:=11) (k:=38) (s:=2) (by decide +kernel)
theorem rows580 : Fast.Chunk cfg 580 1 :=
  Fast.Band.valid (r:=11) (k:=40) (s:=2) (by decide +kernel)
theorem rows581 : Fast.Chunk cfg 581 1 :=
  Fast.Band.valid (r:=11) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

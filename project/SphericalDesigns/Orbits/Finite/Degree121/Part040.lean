import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows120 : Fast.Chunk cfg 120 1 :=
  Fast.Band.valid (r:=2) (k:=2) (s:=2) (by decide +kernel)
theorem rows121 : Fast.Chunk cfg 121 1 :=
  Fast.Band.valid (r:=2) (k:=4) (s:=2) (by decide +kernel)
theorem rows122 : Fast.Chunk cfg 122 1 :=
  Fast.Band.valid (r:=2) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

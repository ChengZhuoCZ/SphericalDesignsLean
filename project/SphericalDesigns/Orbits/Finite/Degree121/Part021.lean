import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows63 : Fast.Chunk cfg 63 1 :=
  Fast.Band.valid (r:=1) (k:=6) (s:=2) (by decide +kernel)
theorem rows64 : Fast.Chunk cfg 64 1 :=
  Fast.Band.valid (r:=1) (k:=8) (s:=2) (by decide +kernel)
theorem rows65 : Fast.Chunk cfg 65 1 :=
  Fast.Band.valid (r:=1) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

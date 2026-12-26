import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows292 : Fast.Chunk cfg 292 4 :=
  Fast.Band.valid (r:=6) (k:=16) (s:=2) (by decide +kernel)
theorem rows296 : Fast.Chunk cfg 296 4 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=2) (by decide +kernel)
theorem rows300 : Fast.Chunk cfg 300 4 :=
  Fast.Band.valid (r:=6) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119

import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows71 : Fast.Chunk cfg 71 4 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=2) (by decide +kernel)
theorem rows75 : Fast.Chunk cfg 75 4 :=
  Fast.Band.valid (r:=1) (k:=32) (s:=2) (by decide +kernel)
theorem rows79 : Fast.Chunk cfg 79 4 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119

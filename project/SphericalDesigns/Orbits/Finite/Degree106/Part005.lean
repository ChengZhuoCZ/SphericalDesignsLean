import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows30 : Fast.Chunk cfg 30 2 :=
  Fast.Band.valid (r:=0) (k:=31) (s:=1) (by decide +kernel)
theorem rows32 : Fast.Chunk cfg 32 2 :=
  Fast.Band.valid (r:=0) (k:=33) (s:=1) (by decide +kernel)
theorem rows34 : Fast.Chunk cfg 34 2 :=
  Fast.Band.valid (r:=0) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106

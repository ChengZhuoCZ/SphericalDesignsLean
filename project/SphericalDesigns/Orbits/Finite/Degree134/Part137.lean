import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows411 : Fast.Chunk cfg 411 1 :=
  Fast.Band.valid (r:=3) (k:=31) (s:=1) (by decide +kernel)
theorem rows412 : Fast.Chunk cfg 412 1 :=
  Fast.Band.valid (r:=3) (k:=32) (s:=1) (by decide +kernel)
theorem rows413 : Fast.Chunk cfg 413 1 :=
  Fast.Band.valid (r:=3) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134

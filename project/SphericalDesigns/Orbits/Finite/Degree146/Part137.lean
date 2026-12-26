import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows411 : Fast.Chunk cfg 411 1 :=
  Fast.Band.valid (r:=2) (k:=126) (s:=1) (by decide +kernel)
theorem rows412 : Fast.Chunk cfg 412 1 :=
  Fast.Band.valid (r:=2) (k:=127) (s:=1) (by decide +kernel)
theorem rows413 : Fast.Chunk cfg 413 1 :=
  Fast.Band.valid (r:=2) (k:=128) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

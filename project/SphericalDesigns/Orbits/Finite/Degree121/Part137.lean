import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows411 : Fast.Chunk cfg 411 1 :=
  Fast.Band.valid (r:=7) (k:=54) (s:=2) (by decide +kernel)
theorem rows412 : Fast.Chunk cfg 412 1 :=
  Fast.Band.valid (r:=7) (k:=56) (s:=2) (by decide +kernel)
theorem rows413 : Fast.Chunk cfg 413 1 :=
  Fast.Band.valid (r:=7) (k:=58) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

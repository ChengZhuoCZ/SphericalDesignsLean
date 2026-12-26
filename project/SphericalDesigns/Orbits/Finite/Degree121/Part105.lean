import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows315 : Fast.Chunk cfg 315 1 :=
  Fast.Band.valid (r:=5) (k:=62) (s:=2) (by decide +kernel)
theorem rows316 : Fast.Chunk cfg 316 1 :=
  Fast.Band.valid (r:=5) (k:=64) (s:=2) (by decide +kernel)
theorem rows317 : Fast.Chunk cfg 317 1 :=
  Fast.Band.valid (r:=5) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

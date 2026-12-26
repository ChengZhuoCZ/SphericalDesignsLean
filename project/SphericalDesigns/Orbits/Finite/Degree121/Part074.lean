import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows222 : Fast.Chunk cfg 222 1 :=
  Fast.Band.valid (r:=3) (k:=92) (s:=2) (by decide +kernel)
theorem rows223 : Fast.Chunk cfg 223 1 :=
  Fast.Band.valid (r:=3) (k:=94) (s:=2) (by decide +kernel)
theorem rows224 : Fast.Chunk cfg 224 1 :=
  Fast.Band.valid (r:=3) (k:=96) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

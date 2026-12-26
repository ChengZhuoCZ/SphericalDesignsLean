import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows312 : Fast.Chunk cfg 312 1 :=
  Fast.Band.valid (r:=5) (k:=56) (s:=2) (by decide +kernel)
theorem rows313 : Fast.Chunk cfg 313 1 :=
  Fast.Band.valid (r:=5) (k:=58) (s:=2) (by decide +kernel)
theorem rows314 : Fast.Chunk cfg 314 1 :=
  Fast.Band.valid (r:=5) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

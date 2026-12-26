import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows310 : Fast.Chunk cfg 310 2 :=
  Fast.Band.valid (r:=5) (k:=52) (s:=2) (by decide +kernel)
theorem rows312 : Fast.Chunk cfg 312 2 :=
  Fast.Band.valid (r:=5) (k:=56) (s:=2) (by decide +kernel)
theorem rows314 : Fast.Chunk cfg 314 2 :=
  Fast.Band.valid (r:=5) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125

import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows312 : Fast.Chunk cfg 312 1 :=
  Fast.Band.valid (r:=2) (k:=61) (s:=1) (by decide +kernel)
theorem rows313 : Fast.Chunk cfg 313 1 :=
  Fast.Band.valid (r:=2) (k:=62) (s:=1) (by decide +kernel)
theorem rows314 : Fast.Chunk cfg 314 1 :=
  Fast.Band.valid (r:=2) (k:=63) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130

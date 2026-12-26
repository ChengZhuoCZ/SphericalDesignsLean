import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows312 : Fast.Chunk cfg 312 1 :=
  Fast.Band.valid (r:=2) (k:=87) (s:=1) (by decide +kernel)
theorem rows313 : Fast.Chunk cfg 313 1 :=
  Fast.Band.valid (r:=2) (k:=88) (s:=1) (by decide +kernel)
theorem rows314 : Fast.Chunk cfg 314 1 :=
  Fast.Band.valid (r:=2) (k:=89) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116

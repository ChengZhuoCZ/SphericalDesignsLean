import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows300 : Fast.Chunk cfg 300 1 :=
  Fast.Band.valid (r:=2) (k:=49) (s:=1) (by decide +kernel)
theorem rows301 : Fast.Chunk cfg 301 1 :=
  Fast.Band.valid (r:=2) (k:=50) (s:=1) (by decide +kernel)
theorem rows302 : Fast.Chunk cfg 302 1 :=
  Fast.Band.valid (r:=2) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130

import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows300 : Fast.Chunk cfg 300 1 :=
  Fast.Band.valid (r:=2) (k:=29) (s:=1) (by decide +kernel)
theorem rows301 : Fast.Chunk cfg 301 1 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=1) (by decide +kernel)
theorem rows302 : Fast.Chunk cfg 302 1 :=
  Fast.Band.valid (r:=2) (k:=31) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140

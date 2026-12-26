import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows301 : Fast.Chunk cfg 301 3 :=
  Fast.Band.valid (r:=5) (k:=54) (s:=2) (by decide +kernel)
theorem rows304 : Fast.Chunk cfg 304 3 :=
  Fast.Band.valid (r:=5) (k:=60) (s:=2) (by decide +kernel)
theorem rows307 : Fast.Chunk cfg 307 3 :=
  Fast.Band.valid (r:=5) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129

import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows174 : Fast.Chunk cfg 174 1 :=
  Fast.Band.valid (r:=1) (k:=50) (s:=1) (by decide +kernel)
theorem rows175 : Fast.Chunk cfg 175 1 :=
  Fast.Band.valid (r:=1) (k:=51) (s:=1) (by decide +kernel)
theorem rows176 : Fast.Chunk cfg 176 1 :=
  Fast.Band.valid (r:=1) (k:=52) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124

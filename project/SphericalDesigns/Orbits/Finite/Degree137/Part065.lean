import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows195 : Fast.Chunk cfg 195 1 :=
  Fast.Band.valid (r:=2) (k:=122) (s:=2) (by decide +kernel)
theorem rows196 : Fast.Chunk cfg 196 1 :=
  Fast.Band.valid (r:=2) (k:=124) (s:=2) (by decide +kernel)
theorem rows197 : Fast.Chunk cfg 197 1 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137

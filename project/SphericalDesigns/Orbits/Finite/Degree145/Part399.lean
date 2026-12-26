import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1197 : Fast.Chunk cfg 1197 1 :=
  Fast.Band.valid (r:=23) (k:=50) (s:=2) (by decide +kernel)
theorem rows1198 : Fast.Chunk cfg 1198 1 :=
  Fast.Band.valid (r:=23) (k:=52) (s:=2) (by decide +kernel)
theorem rows1199 : Fast.Chunk cfg 1199 1 :=
  Fast.Band.valid (r:=24) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

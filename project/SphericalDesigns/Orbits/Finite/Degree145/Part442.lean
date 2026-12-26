import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1326 : Fast.Chunk cfg 1326 1 :=
  Fast.Band.valid (r:=30) (k:=14) (s:=2) (by decide +kernel)
theorem rows1327 : Fast.Chunk cfg 1327 1 :=
  Fast.Band.valid (r:=30) (k:=16) (s:=2) (by decide +kernel)
theorem rows1328 : Fast.Chunk cfg 1328 1 :=
  Fast.Band.valid (r:=30) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

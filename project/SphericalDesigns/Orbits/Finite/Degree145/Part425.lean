import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1275 : Fast.Chunk cfg 1275 1 :=
  Fast.Band.valid (r:=27) (k:=14) (s:=2) (by decide +kernel)
theorem rows1276 : Fast.Chunk cfg 1276 1 :=
  Fast.Band.valid (r:=27) (k:=16) (s:=2) (by decide +kernel)
theorem rows1277 : Fast.Chunk cfg 1277 1 :=
  Fast.Band.valid (r:=27) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

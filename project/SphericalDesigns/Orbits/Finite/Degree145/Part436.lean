import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1308 : Fast.Chunk cfg 1308 1 :=
  Fast.Band.valid (r:=29) (k:=8) (s:=2) (by decide +kernel)
theorem rows1309 : Fast.Chunk cfg 1309 1 :=
  Fast.Band.valid (r:=29) (k:=10) (s:=2) (by decide +kernel)
theorem rows1310 : Fast.Chunk cfg 1310 1 :=
  Fast.Band.valid (r:=29) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

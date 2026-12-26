import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1233 : Fast.Chunk cfg 1233 1 :=
  Fast.Band.valid (r:=25) (k:=18) (s:=2) (by decide +kernel)
theorem rows1234 : Fast.Chunk cfg 1234 1 :=
  Fast.Band.valid (r:=25) (k:=20) (s:=2) (by decide +kernel)
theorem rows1235 : Fast.Chunk cfg 1235 1 :=
  Fast.Band.valid (r:=25) (k:=22) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1311 : Fast.Chunk cfg 1311 1 :=
  Fast.Band.valid (r:=29) (k:=14) (s:=2) (by decide +kernel)
theorem rows1312 : Fast.Chunk cfg 1312 1 :=
  Fast.Band.valid (r:=29) (k:=16) (s:=2) (by decide +kernel)
theorem rows1313 : Fast.Chunk cfg 1313 1 :=
  Fast.Band.valid (r:=29) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

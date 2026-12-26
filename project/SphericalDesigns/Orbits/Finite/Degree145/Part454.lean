import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1362 : Fast.Chunk cfg 1362 1 :=
  Fast.Band.valid (r:=34) (k:=6) (s:=2) (by decide +kernel)
theorem rows1363 : Fast.Chunk cfg 1363 1 :=
  Fast.Band.valid (r:=34) (k:=8) (s:=2) (by decide +kernel)
theorem rows1364 : Fast.Chunk cfg 1364 1 :=
  Fast.Band.valid (r:=35) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

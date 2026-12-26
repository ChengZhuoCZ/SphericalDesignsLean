import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1212 : Fast.Chunk cfg 1212 1 :=
  Fast.Band.valid (r:=24) (k:=26) (s:=2) (by decide +kernel)
theorem rows1213 : Fast.Chunk cfg 1213 1 :=
  Fast.Band.valid (r:=24) (k:=28) (s:=2) (by decide +kernel)
theorem rows1214 : Fast.Chunk cfg 1214 1 :=
  Fast.Band.valid (r:=24) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1248 : Fast.Chunk cfg 1248 1 :=
  Fast.Band.valid (r:=26) (k:=2) (s:=2) (by decide +kernel)
theorem rows1249 : Fast.Chunk cfg 1249 1 :=
  Fast.Band.valid (r:=26) (k:=4) (s:=2) (by decide +kernel)
theorem rows1250 : Fast.Chunk cfg 1250 1 :=
  Fast.Band.valid (r:=26) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

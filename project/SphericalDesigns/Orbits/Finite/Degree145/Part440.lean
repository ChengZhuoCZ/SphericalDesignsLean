import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1320 : Fast.Chunk cfg 1320 1 :=
  Fast.Band.valid (r:=30) (k:=2) (s:=2) (by decide +kernel)
theorem rows1321 : Fast.Chunk cfg 1321 1 :=
  Fast.Band.valid (r:=30) (k:=4) (s:=2) (by decide +kernel)
theorem rows1322 : Fast.Chunk cfg 1322 1 :=
  Fast.Band.valid (r:=30) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

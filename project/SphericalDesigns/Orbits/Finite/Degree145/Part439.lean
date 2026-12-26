import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1317 : Fast.Chunk cfg 1317 1 :=
  Fast.Band.valid (r:=29) (k:=26) (s:=2) (by decide +kernel)
theorem rows1318 : Fast.Chunk cfg 1318 1 :=
  Fast.Band.valid (r:=29) (k:=28) (s:=2) (by decide +kernel)
theorem rows1319 : Fast.Chunk cfg 1319 1 :=
  Fast.Band.valid (r:=30) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

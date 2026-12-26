import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1317 : Fast.Chunk cfg 1317 1 :=
  Fast.Band.valid (r:=15) (k:=13) (s:=1) (by decide +kernel)
theorem rows1318 : Fast.Chunk cfg 1318 1 :=
  Fast.Band.valid (r:=15) (k:=14) (s:=1) (by decide +kernel)
theorem rows1319 : Fast.Chunk cfg 1319 1 :=
  Fast.Band.valid (r:=15) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

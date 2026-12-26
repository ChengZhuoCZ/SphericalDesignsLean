import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1329 : Fast.Chunk cfg 1329 1 :=
  Fast.Band.valid (r:=16) (k:=2) (s:=1) (by decide +kernel)
theorem rows1330 : Fast.Chunk cfg 1330 1 :=
  Fast.Band.valid (r:=16) (k:=3) (s:=1) (by decide +kernel)
theorem rows1331 : Fast.Chunk cfg 1331 1 :=
  Fast.Band.valid (r:=16) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

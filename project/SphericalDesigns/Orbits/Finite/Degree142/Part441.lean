import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1323 : Fast.Chunk cfg 1323 1 :=
  Fast.Band.valid (r:=15) (k:=19) (s:=1) (by decide +kernel)
theorem rows1324 : Fast.Chunk cfg 1324 1 :=
  Fast.Band.valid (r:=15) (k:=20) (s:=1) (by decide +kernel)
theorem rows1325 : Fast.Chunk cfg 1325 1 :=
  Fast.Band.valid (r:=15) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

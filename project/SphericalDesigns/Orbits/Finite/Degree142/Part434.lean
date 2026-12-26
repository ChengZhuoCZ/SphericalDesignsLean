import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1302 : Fast.Chunk cfg 1302 1 :=
  Fast.Band.valid (r:=14) (k:=29) (s:=1) (by decide +kernel)
theorem rows1303 : Fast.Chunk cfg 1303 1 :=
  Fast.Band.valid (r:=14) (k:=30) (s:=1) (by decide +kernel)
theorem rows1304 : Fast.Chunk cfg 1304 1 :=
  Fast.Band.valid (r:=15) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1263 : Fast.Chunk cfg 1263 1 :=
  Fast.Band.valid (r:=13) (k:=29) (s:=1) (by decide +kernel)
theorem rows1264 : Fast.Chunk cfg 1264 1 :=
  Fast.Band.valid (r:=13) (k:=30) (s:=1) (by decide +kernel)
theorem rows1265 : Fast.Chunk cfg 1265 1 :=
  Fast.Band.valid (r:=13) (k:=31) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

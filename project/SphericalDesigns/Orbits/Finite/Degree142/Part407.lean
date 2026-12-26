import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1221 : Fast.Chunk cfg 1221 1 :=
  Fast.Band.valid (r:=12) (k:=34) (s:=1) (by decide +kernel)
theorem rows1222 : Fast.Chunk cfg 1222 1 :=
  Fast.Band.valid (r:=12) (k:=35) (s:=1) (by decide +kernel)
theorem rows1223 : Fast.Chunk cfg 1223 1 :=
  Fast.Band.valid (r:=12) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

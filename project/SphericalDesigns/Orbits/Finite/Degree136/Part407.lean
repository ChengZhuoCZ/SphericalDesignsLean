import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1221 : Fast.Chunk cfg 1221 1 :=
  Fast.Band.valid (r:=15) (k:=7) (s:=1) (by decide +kernel)
theorem rows1222 : Fast.Chunk cfg 1222 1 :=
  Fast.Band.valid (r:=15) (k:=8) (s:=1) (by decide +kernel)
theorem rows1223 : Fast.Chunk cfg 1223 1 :=
  Fast.Band.valid (r:=15) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

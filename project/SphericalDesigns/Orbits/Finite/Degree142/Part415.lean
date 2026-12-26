import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1245 : Fast.Chunk cfg 1245 1 :=
  Fast.Band.valid (r:=13) (k:=11) (s:=1) (by decide +kernel)
theorem rows1246 : Fast.Chunk cfg 1246 1 :=
  Fast.Band.valid (r:=13) (k:=12) (s:=1) (by decide +kernel)
theorem rows1247 : Fast.Chunk cfg 1247 1 :=
  Fast.Band.valid (r:=13) (k:=13) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

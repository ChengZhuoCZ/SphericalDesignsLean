import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1245 : Fast.Chunk cfg 1245 1 :=
  Fast.Band.valid (r:=25) (k:=42) (s:=2) (by decide +kernel)
theorem rows1246 : Fast.Chunk cfg 1246 1 :=
  Fast.Band.valid (r:=25) (k:=44) (s:=2) (by decide +kernel)
theorem rows1247 : Fast.Chunk cfg 1247 1 :=
  Fast.Band.valid (r:=26) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

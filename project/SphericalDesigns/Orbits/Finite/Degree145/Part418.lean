import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1254 : Fast.Chunk cfg 1254 1 :=
  Fast.Band.valid (r:=26) (k:=14) (s:=2) (by decide +kernel)
theorem rows1255 : Fast.Chunk cfg 1255 1 :=
  Fast.Band.valid (r:=26) (k:=16) (s:=2) (by decide +kernel)
theorem rows1256 : Fast.Chunk cfg 1256 1 :=
  Fast.Band.valid (r:=26) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

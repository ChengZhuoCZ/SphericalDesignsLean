import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1266 : Fast.Chunk cfg 1266 1 :=
  Fast.Band.valid (r:=26) (k:=38) (s:=2) (by decide +kernel)
theorem rows1267 : Fast.Chunk cfg 1267 1 :=
  Fast.Band.valid (r:=26) (k:=40) (s:=2) (by decide +kernel)
theorem rows1268 : Fast.Chunk cfg 1268 1 :=
  Fast.Band.valid (r:=27) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1266 : Fast.Chunk cfg 1266 1 :=
  Fast.Band.valid (r:=30) (k:=14) (s:=2) (by decide +kernel)
theorem rows1267 : Fast.Chunk cfg 1267 1 :=
  Fast.Band.valid (r:=30) (k:=16) (s:=2) (by decide +kernel)
theorem rows1268 : Fast.Chunk cfg 1268 1 :=
  Fast.Band.valid (r:=30) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141

import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1206 : Fast.Chunk cfg 1206 1 :=
  Fast.Band.valid (r:=24) (k:=14) (s:=2) (by decide +kernel)
theorem rows1207 : Fast.Chunk cfg 1207 1 :=
  Fast.Band.valid (r:=24) (k:=16) (s:=2) (by decide +kernel)
theorem rows1208 : Fast.Chunk cfg 1208 1 :=
  Fast.Band.valid (r:=24) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

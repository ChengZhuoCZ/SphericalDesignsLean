import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1206 : Fast.Chunk cfg 1206 1 :=
  Fast.Band.valid (r:=26) (k:=22) (s:=2) (by decide +kernel)
theorem rows1207 : Fast.Chunk cfg 1207 1 :=
  Fast.Band.valid (r:=26) (k:=24) (s:=2) (by decide +kernel)
theorem rows1208 : Fast.Chunk cfg 1208 1 :=
  Fast.Band.valid (r:=26) (k:=26) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141

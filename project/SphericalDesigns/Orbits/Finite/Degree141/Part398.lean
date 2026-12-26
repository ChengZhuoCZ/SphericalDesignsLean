import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1194 : Fast.Chunk cfg 1194 1 :=
  Fast.Band.valid (r:=25) (k:=40) (s:=2) (by decide +kernel)
theorem rows1195 : Fast.Chunk cfg 1195 1 :=
  Fast.Band.valid (r:=26) (k:=0) (s:=2) (by decide +kernel)
theorem rows1196 : Fast.Chunk cfg 1196 1 :=
  Fast.Band.valid (r:=26) (k:=2) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141

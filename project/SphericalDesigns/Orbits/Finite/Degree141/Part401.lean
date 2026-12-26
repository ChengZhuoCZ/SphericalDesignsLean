import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1203 : Fast.Chunk cfg 1203 1 :=
  Fast.Band.valid (r:=26) (k:=16) (s:=2) (by decide +kernel)
theorem rows1204 : Fast.Chunk cfg 1204 1 :=
  Fast.Band.valid (r:=26) (k:=18) (s:=2) (by decide +kernel)
theorem rows1205 : Fast.Chunk cfg 1205 1 :=
  Fast.Band.valid (r:=26) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141

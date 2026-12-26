import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1209 : Fast.Chunk cfg 1209 1 :=
  Fast.Band.valid (r:=26) (k:=28) (s:=2) (by decide +kernel)
theorem rows1210 : Fast.Chunk cfg 1210 1 :=
  Fast.Band.valid (r:=26) (k:=30) (s:=2) (by decide +kernel)
theorem rows1211 : Fast.Chunk cfg 1211 1 :=
  Fast.Band.valid (r:=26) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141

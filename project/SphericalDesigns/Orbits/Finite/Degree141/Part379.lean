import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1137 : Fast.Chunk cfg 1137 1 :=
  Fast.Band.valid (r:=23) (k:=22) (s:=2) (by decide +kernel)
theorem rows1138 : Fast.Chunk cfg 1138 1 :=
  Fast.Band.valid (r:=23) (k:=24) (s:=2) (by decide +kernel)
theorem rows1139 : Fast.Chunk cfg 1139 1 :=
  Fast.Band.valid (r:=23) (k:=26) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141

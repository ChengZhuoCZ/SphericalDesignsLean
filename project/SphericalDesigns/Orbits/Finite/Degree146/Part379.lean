import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1137 : Fast.Chunk cfg 1137 1 :=
  Fast.Band.valid (r:=10) (k:=28) (s:=1) (by decide +kernel)
theorem rows1138 : Fast.Chunk cfg 1138 1 :=
  Fast.Band.valid (r:=10) (k:=29) (s:=1) (by decide +kernel)
theorem rows1139 : Fast.Chunk cfg 1139 1 :=
  Fast.Band.valid (r:=10) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

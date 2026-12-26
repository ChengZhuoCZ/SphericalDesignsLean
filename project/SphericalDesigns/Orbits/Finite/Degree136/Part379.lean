import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1137 : Fast.Chunk cfg 1137 1 :=
  Fast.Band.valid (r:=12) (k:=22) (s:=1) (by decide +kernel)
theorem rows1138 : Fast.Chunk cfg 1138 1 :=
  Fast.Band.valid (r:=12) (k:=23) (s:=1) (by decide +kernel)
theorem rows1139 : Fast.Chunk cfg 1139 1 :=
  Fast.Band.valid (r:=12) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

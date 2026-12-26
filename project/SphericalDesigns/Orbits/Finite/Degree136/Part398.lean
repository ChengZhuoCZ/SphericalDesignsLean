import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1194 : Fast.Chunk cfg 1194 1 :=
  Fast.Band.valid (r:=14) (k:=5) (s:=1) (by decide +kernel)
theorem rows1195 : Fast.Chunk cfg 1195 1 :=
  Fast.Band.valid (r:=14) (k:=6) (s:=1) (by decide +kernel)
theorem rows1196 : Fast.Chunk cfg 1196 1 :=
  Fast.Band.valid (r:=14) (k:=7) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1203 : Fast.Chunk cfg 1203 1 :=
  Fast.Band.valid (r:=14) (k:=14) (s:=1) (by decide +kernel)
theorem rows1204 : Fast.Chunk cfg 1204 1 :=
  Fast.Band.valid (r:=14) (k:=15) (s:=1) (by decide +kernel)
theorem rows1205 : Fast.Chunk cfg 1205 1 :=
  Fast.Band.valid (r:=14) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

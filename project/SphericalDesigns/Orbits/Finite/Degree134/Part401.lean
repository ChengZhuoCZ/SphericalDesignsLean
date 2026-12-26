import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1203 : Fast.Chunk cfg 1203 1 :=
  Fast.Band.valid (r:=16) (k:=4) (s:=1) (by decide +kernel)
theorem rows1204 : Fast.Chunk cfg 1204 1 :=
  Fast.Band.valid (r:=16) (k:=5) (s:=1) (by decide +kernel)
theorem rows1205 : Fast.Chunk cfg 1205 1 :=
  Fast.Band.valid (r:=16) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134

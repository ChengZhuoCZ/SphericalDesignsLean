import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1125 : Fast.Chunk cfg 1125 1 :=
  Fast.Band.valid (r:=12) (k:=34) (s:=1) (by decide +kernel)
theorem rows1126 : Fast.Chunk cfg 1126 1 :=
  Fast.Band.valid (r:=12) (k:=35) (s:=1) (by decide +kernel)
theorem rows1127 : Fast.Chunk cfg 1127 1 :=
  Fast.Band.valid (r:=12) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134

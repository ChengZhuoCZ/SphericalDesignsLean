import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1077 : Fast.Chunk cfg 1077 1 :=
  Fast.Band.valid (r:=11) (k:=33) (s:=1) (by decide +kernel)
theorem rows1078 : Fast.Chunk cfg 1078 1 :=
  Fast.Band.valid (r:=11) (k:=34) (s:=1) (by decide +kernel)
theorem rows1079 : Fast.Chunk cfg 1079 1 :=
  Fast.Band.valid (r:=11) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134

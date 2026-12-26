import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1146 : Fast.Chunk cfg 1146 1 :=
  Fast.Band.valid (r:=13) (k:=16) (s:=1) (by decide +kernel)
theorem rows1147 : Fast.Chunk cfg 1147 1 :=
  Fast.Band.valid (r:=13) (k:=17) (s:=1) (by decide +kernel)
theorem rows1148 : Fast.Chunk cfg 1148 1 :=
  Fast.Band.valid (r:=13) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134

import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1098 : Fast.Chunk cfg 1098 1 :=
  Fast.Band.valid (r:=12) (k:=7) (s:=1) (by decide +kernel)
theorem rows1099 : Fast.Chunk cfg 1099 1 :=
  Fast.Band.valid (r:=12) (k:=8) (s:=1) (by decide +kernel)
theorem rows1100 : Fast.Chunk cfg 1100 1 :=
  Fast.Band.valid (r:=12) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134

import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows996 : Fast.Chunk cfg 996 1 :=
  Fast.Band.valid (r:=10) (k:=7) (s:=1) (by decide +kernel)
theorem rows997 : Fast.Chunk cfg 997 1 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=1) (by decide +kernel)
theorem rows998 : Fast.Chunk cfg 998 1 :=
  Fast.Band.valid (r:=10) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134

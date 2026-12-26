import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows921 : Fast.Chunk cfg 921 1 :=
  Fast.Band.valid (r:=8) (k:=66) (s:=1) (by decide +kernel)
theorem rows922 : Fast.Chunk cfg 922 1 :=
  Fast.Band.valid (r:=8) (k:=67) (s:=1) (by decide +kernel)
theorem rows923 : Fast.Chunk cfg 923 1 :=
  Fast.Band.valid (r:=8) (k:=68) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134

import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows921 : Fast.Chunk cfg 921 1 :=
  Fast.Band.valid (r:=7) (k:=61) (s:=1) (by decide +kernel)
theorem rows922 : Fast.Chunk cfg 922 1 :=
  Fast.Band.valid (r:=7) (k:=62) (s:=1) (by decide +kernel)
theorem rows923 : Fast.Chunk cfg 923 1 :=
  Fast.Band.valid (r:=7) (k:=63) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows921 : Fast.Chunk cfg 921 1 :=
  Fast.Band.valid (r:=10) (k:=12) (s:=1) (by decide +kernel)
theorem rows922 : Fast.Chunk cfg 922 1 :=
  Fast.Band.valid (r:=10) (k:=13) (s:=1) (by decide +kernel)
theorem rows923 : Fast.Chunk cfg 923 1 :=
  Fast.Band.valid (r:=10) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126

import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows921 : Fast.Chunk cfg 921 1 :=
  Fast.Band.valid (r:=24) (k:=20) (s:=2) (by decide +kernel)
theorem rows922 : Fast.Chunk cfg 922 1 :=
  Fast.Band.valid (r:=24) (k:=22) (s:=2) (by decide +kernel)
theorem rows923 : Fast.Chunk cfg 923 1 :=
  Fast.Band.valid (r:=24) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

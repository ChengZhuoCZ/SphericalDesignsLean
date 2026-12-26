import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows822 : Fast.Chunk cfg 822 1 :=
  Fast.Band.valid (r:=19) (k:=12) (s:=2) (by decide +kernel)
theorem rows823 : Fast.Chunk cfg 823 1 :=
  Fast.Band.valid (r:=19) (k:=14) (s:=2) (by decide +kernel)
theorem rows824 : Fast.Chunk cfg 824 1 :=
  Fast.Band.valid (r:=19) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

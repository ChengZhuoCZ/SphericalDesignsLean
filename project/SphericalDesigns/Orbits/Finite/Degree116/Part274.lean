import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows822 : Fast.Chunk cfg 822 1 :=
  Fast.Band.valid (r:=10) (k:=13) (s:=1) (by decide +kernel)
theorem rows823 : Fast.Chunk cfg 823 1 :=
  Fast.Band.valid (r:=10) (k:=14) (s:=1) (by decide +kernel)
theorem rows824 : Fast.Chunk cfg 824 1 :=
  Fast.Band.valid (r:=10) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116

import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows822 : Fast.Chunk cfg 822 1 :=
  Fast.Band.valid (r:=7) (k:=60) (s:=1) (by decide +kernel)
theorem rows823 : Fast.Chunk cfg 823 1 :=
  Fast.Band.valid (r:=7) (k:=61) (s:=1) (by decide +kernel)
theorem rows824 : Fast.Chunk cfg 824 1 :=
  Fast.Band.valid (r:=7) (k:=62) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138

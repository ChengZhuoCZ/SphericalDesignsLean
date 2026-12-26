import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows818 : Fast.Chunk cfg 818 2 :=
  Fast.Band.valid (r:=11) (k:=16) (s:=1) (by decide +kernel)
theorem rows820 : Fast.Chunk cfg 820 2 :=
  Fast.Band.valid (r:=11) (k:=18) (s:=1) (by decide +kernel)
theorem rows822 : Fast.Chunk cfg 822 2 :=
  Fast.Band.valid (r:=11) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112

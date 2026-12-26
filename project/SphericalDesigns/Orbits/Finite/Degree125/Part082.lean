import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows488 : Fast.Chunk cfg 488 2 :=
  Fast.Band.valid (r:=9) (k:=60) (s:=2) (by decide +kernel)
theorem rows490 : Fast.Chunk cfg 490 2 :=
  Fast.Band.valid (r:=9) (k:=64) (s:=2) (by decide +kernel)
theorem rows492 : Fast.Chunk cfg 492 2 :=
  Fast.Band.valid (r:=9) (k:=68) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125

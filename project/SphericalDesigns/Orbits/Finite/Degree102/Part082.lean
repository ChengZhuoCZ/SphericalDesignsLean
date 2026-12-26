import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows488 : Fast.Chunk cfg 488 2 :=
  Fast.Band.valid (r:=5) (k:=54) (s:=1) (by decide +kernel)
theorem rows490 : Fast.Chunk cfg 490 2 :=
  Fast.Band.valid (r:=5) (k:=56) (s:=1) (by decide +kernel)
theorem rows492 : Fast.Chunk cfg 492 2 :=
  Fast.Band.valid (r:=5) (k:=58) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102

import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows492 : Fast.Chunk cfg 492 2 :=
  Fast.Band.valid (r:=10) (k:=36) (s:=2) (by decide +kernel)
theorem rows494 : Fast.Chunk cfg 494 2 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)
theorem rows496 : Fast.Chunk cfg 496 2 :=
  Fast.Band.valid (r:=11) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows573 : Fast.Chunk cfg 573 1 :=
  Fast.Band.valid (r:=4) (k:=78) (s:=1) (by decide +kernel)
theorem rows574 : Fast.Chunk cfg 574 1 :=
  Fast.Band.valid (r:=4) (k:=79) (s:=1) (by decide +kernel)
theorem rows575 : Fast.Chunk cfg 575 1 :=
  Fast.Band.valid (r:=4) (k:=80) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138

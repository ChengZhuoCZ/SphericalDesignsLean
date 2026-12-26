import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows570 : Fast.Chunk cfg 570 2 :=
  Fast.Band.valid (r:=7) (k:=4) (s:=1) (by decide +kernel)
theorem rows572 : Fast.Chunk cfg 572 2 :=
  Fast.Band.valid (r:=7) (k:=6) (s:=1) (by decide +kernel)
theorem rows574 : Fast.Chunk cfg 574 2 :=
  Fast.Band.valid (r:=7) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110

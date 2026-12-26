import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows572 : Fast.Chunk cfg 572 2 :=
  Fast.Band.valid (r:=5) (k:=68) (s:=1) (by decide +kernel)
theorem rows574 : Fast.Chunk cfg 574 1 :=
  Fast.Band.valid (r:=5) (k:=70) (s:=1) (by decide +kernel)
theorem rows575 : Fast.Chunk cfg 575 2 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120

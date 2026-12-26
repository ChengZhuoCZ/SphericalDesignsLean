import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows569 : Fast.Chunk cfg 569 3 :=
  Fast.Band.valid (r:=17) (k:=18) (s:=2) (by decide +kernel)
theorem rows572 : Fast.Chunk cfg 572 3 :=
  Fast.Band.valid (r:=17) (k:=24) (s:=2) (by decide +kernel)
theorem rows575 : Fast.Chunk cfg 575 3 :=
  Fast.Band.valid (r:=18) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097

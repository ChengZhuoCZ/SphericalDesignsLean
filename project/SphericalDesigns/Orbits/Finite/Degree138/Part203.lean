import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows609 : Fast.Chunk cfg 609 1 :=
  Fast.Band.valid (r:=5) (k:=15) (s:=1) (by decide +kernel)
theorem rows610 : Fast.Chunk cfg 610 1 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=1) (by decide +kernel)
theorem rows611 : Fast.Chunk cfg 611 1 :=
  Fast.Band.valid (r:=5) (k:=17) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138

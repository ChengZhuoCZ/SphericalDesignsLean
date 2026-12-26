import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows644 : Fast.Chunk cfg 644 2 :=
  Fast.Band.valid (r:=17) (k:=32) (s:=2) (by decide +kernel)
theorem rows646 : Fast.Chunk cfg 646 1 :=
  Fast.Band.valid (r:=17) (k:=36) (s:=2) (by decide +kernel)
theorem rows647 : Fast.Chunk cfg 647 2 :=
  Fast.Band.valid (r:=18) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

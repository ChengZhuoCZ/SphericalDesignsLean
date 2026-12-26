import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows645 : Fast.Chunk cfg 645 1 :=
  Fast.Band.valid (r:=6) (k:=10) (s:=1) (by decide +kernel)
theorem rows646 : Fast.Chunk cfg 646 1 :=
  Fast.Band.valid (r:=6) (k:=11) (s:=1) (by decide +kernel)
theorem rows647 : Fast.Chunk cfg 647 1 :=
  Fast.Band.valid (r:=6) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130

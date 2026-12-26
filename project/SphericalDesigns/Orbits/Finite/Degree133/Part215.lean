import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows645 : Fast.Chunk cfg 645 1 :=
  Fast.Band.valid (r:=11) (k:=38) (s:=2) (by decide +kernel)
theorem rows646 : Fast.Chunk cfg 646 1 :=
  Fast.Band.valid (r:=11) (k:=40) (s:=2) (by decide +kernel)
theorem rows647 : Fast.Chunk cfg 647 1 :=
  Fast.Band.valid (r:=11) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

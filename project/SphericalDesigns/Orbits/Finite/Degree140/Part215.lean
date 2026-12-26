import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows645 : Fast.Chunk cfg 645 1 :=
  Fast.Band.valid (r:=5) (k:=41) (s:=1) (by decide +kernel)
theorem rows646 : Fast.Chunk cfg 646 1 :=
  Fast.Band.valid (r:=5) (k:=42) (s:=1) (by decide +kernel)
theorem rows647 : Fast.Chunk cfg 647 1 :=
  Fast.Band.valid (r:=5) (k:=43) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140

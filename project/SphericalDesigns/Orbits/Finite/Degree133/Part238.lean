import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows714 : Fast.Chunk cfg 714 1 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=2) (by decide +kernel)
theorem rows715 : Fast.Chunk cfg 715 1 :=
  Fast.Band.valid (r:=13) (k:=2) (s:=2) (by decide +kernel)
theorem rows716 : Fast.Chunk cfg 716 1 :=
  Fast.Band.valid (r:=13) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

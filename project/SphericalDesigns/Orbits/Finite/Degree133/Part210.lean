import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows630 : Fast.Chunk cfg 630 1 :=
  Fast.Band.valid (r:=11) (k:=8) (s:=2) (by decide +kernel)
theorem rows631 : Fast.Chunk cfg 631 1 :=
  Fast.Band.valid (r:=11) (k:=10) (s:=2) (by decide +kernel)
theorem rows632 : Fast.Chunk cfg 632 1 :=
  Fast.Band.valid (r:=11) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

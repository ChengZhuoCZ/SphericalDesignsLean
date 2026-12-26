import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows642 : Fast.Chunk cfg 642 1 :=
  Fast.Band.valid (r:=11) (k:=32) (s:=2) (by decide +kernel)
theorem rows643 : Fast.Chunk cfg 643 1 :=
  Fast.Band.valid (r:=11) (k:=34) (s:=2) (by decide +kernel)
theorem rows644 : Fast.Chunk cfg 644 1 :=
  Fast.Band.valid (r:=11) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

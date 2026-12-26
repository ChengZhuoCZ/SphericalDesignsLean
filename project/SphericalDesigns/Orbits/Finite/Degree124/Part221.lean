import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows663 : Fast.Chunk cfg 663 1 :=
  Fast.Band.valid (r:=6) (k:=34) (s:=1) (by decide +kernel)
theorem rows664 : Fast.Chunk cfg 664 1 :=
  Fast.Band.valid (r:=6) (k:=35) (s:=1) (by decide +kernel)
theorem rows665 : Fast.Chunk cfg 665 1 :=
  Fast.Band.valid (r:=6) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124

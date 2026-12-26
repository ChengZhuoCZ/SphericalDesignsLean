import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows663 : Fast.Chunk cfg 663 1 :=
  Fast.Band.valid (r:=5) (k:=9) (s:=1) (by decide +kernel)
theorem rows664 : Fast.Chunk cfg 664 1 :=
  Fast.Band.valid (r:=5) (k:=10) (s:=1) (by decide +kernel)
theorem rows665 : Fast.Chunk cfg 665 1 :=
  Fast.Band.valid (r:=5) (k:=11) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

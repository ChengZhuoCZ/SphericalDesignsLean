import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows663 : Fast.Chunk cfg 663 1 :=
  Fast.Band.valid (r:=10) (k:=48) (s:=2) (by decide +kernel)
theorem rows664 : Fast.Chunk cfg 664 1 :=
  Fast.Band.valid (r:=10) (k:=50) (s:=2) (by decide +kernel)
theorem rows665 : Fast.Chunk cfg 665 1 :=
  Fast.Band.valid (r:=10) (k:=52) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

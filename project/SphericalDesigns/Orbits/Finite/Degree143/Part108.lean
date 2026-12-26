import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows647 : Fast.Chunk cfg 647 2 :=
  Fast.Band.valid (r:=14) (k:=8) (s:=2) (by decide +kernel)
theorem rows649 : Fast.Chunk cfg 649 2 :=
  Fast.Band.valid (r:=14) (k:=12) (s:=2) (by decide +kernel)
theorem rows651 : Fast.Chunk cfg 651 2 :=
  Fast.Band.valid (r:=14) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143

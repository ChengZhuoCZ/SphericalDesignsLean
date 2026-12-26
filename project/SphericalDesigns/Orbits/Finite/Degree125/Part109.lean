import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows647 : Fast.Chunk cfg 647 2 :=
  Fast.Band.valid (r:=16) (k:=0) (s:=2) (by decide +kernel)
theorem rows649 : Fast.Chunk cfg 649 2 :=
  Fast.Band.valid (r:=16) (k:=4) (s:=2) (by decide +kernel)
theorem rows651 : Fast.Chunk cfg 651 2 :=
  Fast.Band.valid (r:=16) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125

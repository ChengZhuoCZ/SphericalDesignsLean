import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows647 : Fast.Chunk cfg 647 2 :=
  Fast.Band.valid (r:=8) (k:=32) (s:=1) (by decide +kernel)
theorem rows649 : Fast.Chunk cfg 649 2 :=
  Fast.Band.valid (r:=8) (k:=34) (s:=1) (by decide +kernel)
theorem rows651 : Fast.Chunk cfg 651 2 :=
  Fast.Band.valid (r:=8) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104

import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows630 : Fast.Chunk cfg 630 1 :=
  Fast.Band.valid (r:=7) (k:=50) (s:=1) (by decide +kernel)
theorem rows631 : Fast.Chunk cfg 631 2 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=1) (by decide +kernel)
theorem rows633 : Fast.Chunk cfg 633 2 :=
  Fast.Band.valid (r:=8) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106

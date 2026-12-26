import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows612 : Fast.Chunk cfg 612 2 :=
  Fast.Band.valid (r:=7) (k:=32) (s:=1) (by decide +kernel)
theorem rows614 : Fast.Chunk cfg 614 2 :=
  Fast.Band.valid (r:=7) (k:=34) (s:=1) (by decide +kernel)
theorem rows616 : Fast.Chunk cfg 616 2 :=
  Fast.Band.valid (r:=7) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106

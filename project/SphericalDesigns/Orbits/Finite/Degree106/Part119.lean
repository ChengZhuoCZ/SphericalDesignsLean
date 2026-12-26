import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows706 : Fast.Chunk cfg 706 2 :=
  Fast.Band.valid (r:=9) (k:=32) (s:=1) (by decide +kernel)
theorem rows708 : Fast.Chunk cfg 708 1 :=
  Fast.Band.valid (r:=9) (k:=34) (s:=1) (by decide +kernel)
theorem rows709 : Fast.Chunk cfg 709 2 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106

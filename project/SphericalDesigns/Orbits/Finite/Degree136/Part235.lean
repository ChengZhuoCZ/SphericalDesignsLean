import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows705 : Fast.Chunk cfg 705 1 :=
  Fast.Band.valid (r:=6) (k:=4) (s:=1) (by decide +kernel)
theorem rows706 : Fast.Chunk cfg 706 1 :=
  Fast.Band.valid (r:=6) (k:=5) (s:=1) (by decide +kernel)
theorem rows707 : Fast.Chunk cfg 707 1 :=
  Fast.Band.valid (r:=6) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

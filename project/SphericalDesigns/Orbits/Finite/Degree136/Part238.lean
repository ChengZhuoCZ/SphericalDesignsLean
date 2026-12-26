import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows714 : Fast.Chunk cfg 714 1 :=
  Fast.Band.valid (r:=6) (k:=13) (s:=1) (by decide +kernel)
theorem rows715 : Fast.Chunk cfg 715 1 :=
  Fast.Band.valid (r:=6) (k:=14) (s:=1) (by decide +kernel)
theorem rows716 : Fast.Chunk cfg 716 1 :=
  Fast.Band.valid (r:=6) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows630 : Fast.Chunk cfg 630 2 :=
  Fast.Band.valid (r:=7) (k:=8) (s:=1) (by decide +kernel)
theorem rows632 : Fast.Chunk cfg 632 2 :=
  Fast.Band.valid (r:=7) (k:=10) (s:=1) (by decide +kernel)
theorem rows634 : Fast.Chunk cfg 634 2 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118

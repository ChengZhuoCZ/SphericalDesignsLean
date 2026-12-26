import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows632 : Fast.Chunk cfg 632 2 :=
  Fast.Band.valid (r:=17) (k:=8) (s:=2) (by decide +kernel)
theorem rows634 : Fast.Chunk cfg 634 2 :=
  Fast.Band.valid (r:=17) (k:=12) (s:=2) (by decide +kernel)
theorem rows636 : Fast.Chunk cfg 636 2 :=
  Fast.Band.valid (r:=17) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows458 : Fast.Chunk cfg 458 5 :=
  Fast.Band.valid (r:=17) (k:=0) (s:=2) (by decide +kernel)
theorem rows463 : Fast.Chunk cfg 463 4 :=
  Fast.Band.valid (r:=17) (k:=10) (s:=2) (by decide +kernel)
theorem rows467 : Fast.Chunk cfg 467 5 :=
  Fast.Band.valid (r:=18) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085

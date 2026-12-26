import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows467 : Fast.Chunk cfg 467 3 :=
  Fast.Band.valid (r:=11) (k:=12) (s:=2) (by decide +kernel)
theorem rows470 : Fast.Chunk cfg 470 3 :=
  Fast.Band.valid (r:=11) (k:=18) (s:=2) (by decide +kernel)
theorem rows473 : Fast.Chunk cfg 473 3 :=
  Fast.Band.valid (r:=11) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113

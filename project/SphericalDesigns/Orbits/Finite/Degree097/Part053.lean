import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows467 : Fast.Chunk cfg 467 3 :=
  Fast.Band.valid (r:=12) (k:=24) (s:=2) (by decide +kernel)
theorem rows470 : Fast.Chunk cfg 470 3 :=
  Fast.Band.valid (r:=12) (k:=30) (s:=2) (by decide +kernel)
theorem rows473 : Fast.Chunk cfg 473 3 :=
  Fast.Band.valid (r:=12) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097

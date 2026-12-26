import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows519 : Fast.Chunk cfg 519 1 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=1) (by decide +kernel)
theorem rows520 : Fast.Chunk cfg 520 1 :=
  Fast.Band.valid (r:=4) (k:=21) (s:=1) (by decide +kernel)
theorem rows521 : Fast.Chunk cfg 521 1 :=
  Fast.Band.valid (r:=4) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

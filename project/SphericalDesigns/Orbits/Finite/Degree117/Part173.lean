import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows519 : Fast.Chunk cfg 519 1 :=
  Fast.Band.valid (r:=10) (k:=40) (s:=2) (by decide +kernel)
theorem rows520 : Fast.Chunk cfg 520 1 :=
  Fast.Band.valid (r:=10) (k:=42) (s:=2) (by decide +kernel)
theorem rows521 : Fast.Chunk cfg 521 1 :=
  Fast.Band.valid (r:=10) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

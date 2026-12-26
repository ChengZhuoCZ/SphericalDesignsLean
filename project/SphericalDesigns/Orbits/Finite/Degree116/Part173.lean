import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows519 : Fast.Chunk cfg 519 1 :=
  Fast.Band.valid (r:=5) (k:=15) (s:=1) (by decide +kernel)
theorem rows520 : Fast.Chunk cfg 520 1 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=1) (by decide +kernel)
theorem rows521 : Fast.Chunk cfg 521 1 :=
  Fast.Band.valid (r:=5) (k:=17) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116

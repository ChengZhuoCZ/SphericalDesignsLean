import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows519 : Fast.Chunk cfg 519 1 :=
  Fast.Band.valid (r:=3) (k:=115) (s:=1) (by decide +kernel)
theorem rows520 : Fast.Chunk cfg 520 1 :=
  Fast.Band.valid (r:=3) (k:=116) (s:=1) (by decide +kernel)
theorem rows521 : Fast.Chunk cfg 521 1 :=
  Fast.Band.valid (r:=3) (k:=117) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

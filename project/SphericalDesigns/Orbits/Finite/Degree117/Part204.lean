import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows612 : Fast.Chunk cfg 612 1 :=
  Fast.Band.valid (r:=13) (k:=4) (s:=2) (by decide +kernel)
theorem rows613 : Fast.Chunk cfg 613 1 :=
  Fast.Band.valid (r:=13) (k:=6) (s:=2) (by decide +kernel)
theorem rows614 : Fast.Chunk cfg 614 1 :=
  Fast.Band.valid (r:=13) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

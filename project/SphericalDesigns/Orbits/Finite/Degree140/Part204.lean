import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows612 : Fast.Chunk cfg 612 1 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=1) (by decide +kernel)
theorem rows613 : Fast.Chunk cfg 613 1 :=
  Fast.Band.valid (r:=5) (k:=9) (s:=1) (by decide +kernel)
theorem rows614 : Fast.Chunk cfg 614 1 :=
  Fast.Band.valid (r:=5) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140

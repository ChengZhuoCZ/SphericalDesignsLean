import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows588 : Fast.Chunk cfg 588 1 :=
  Fast.Band.valid (r:=12) (k:=26) (s:=2) (by decide +kernel)
theorem rows589 : Fast.Chunk cfg 589 1 :=
  Fast.Band.valid (r:=12) (k:=28) (s:=2) (by decide +kernel)
theorem rows590 : Fast.Chunk cfg 590 1 :=
  Fast.Band.valid (r:=12) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

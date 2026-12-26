import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows588 : Fast.Chunk cfg 588 1 :=
  Fast.Band.valid (r:=4) (k:=85) (s:=1) (by decide +kernel)
theorem rows589 : Fast.Chunk cfg 589 1 :=
  Fast.Band.valid (r:=4) (k:=86) (s:=1) (by decide +kernel)
theorem rows590 : Fast.Chunk cfg 590 1 :=
  Fast.Band.valid (r:=4) (k:=87) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140

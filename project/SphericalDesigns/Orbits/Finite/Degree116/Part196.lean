import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows588 : Fast.Chunk cfg 588 1 :=
  Fast.Band.valid (r:=6) (k:=7) (s:=1) (by decide +kernel)
theorem rows589 : Fast.Chunk cfg 589 1 :=
  Fast.Band.valid (r:=6) (k:=8) (s:=1) (by decide +kernel)
theorem rows590 : Fast.Chunk cfg 590 1 :=
  Fast.Band.valid (r:=6) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116

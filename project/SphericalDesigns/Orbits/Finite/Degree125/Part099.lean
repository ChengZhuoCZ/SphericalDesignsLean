import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows588 : Fast.Chunk cfg 588 2 :=
  Fast.Band.valid (r:=13) (k:=8) (s:=2) (by decide +kernel)
theorem rows590 : Fast.Chunk cfg 590 2 :=
  Fast.Band.valid (r:=13) (k:=12) (s:=2) (by decide +kernel)
theorem rows592 : Fast.Chunk cfg 592 2 :=
  Fast.Band.valid (r:=13) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125

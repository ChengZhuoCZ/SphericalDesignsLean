import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows588 : Fast.Chunk cfg 588 2 :=
  Fast.Band.valid (r:=7) (k:=36) (s:=1) (by decide +kernel)
theorem rows590 : Fast.Chunk cfg 590 2 :=
  Fast.Band.valid (r:=7) (k:=38) (s:=1) (by decide +kernel)
theorem rows592 : Fast.Chunk cfg 592 2 :=
  Fast.Band.valid (r:=7) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102

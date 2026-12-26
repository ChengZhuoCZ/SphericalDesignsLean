import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows586 : Fast.Chunk cfg 586 2 :=
  Fast.Band.valid (r:=15) (k:=4) (s:=2) (by decide +kernel)
theorem rows588 : Fast.Chunk cfg 588 2 :=
  Fast.Band.valid (r:=15) (k:=8) (s:=2) (by decide +kernel)
theorem rows590 : Fast.Chunk cfg 590 2 :=
  Fast.Band.valid (r:=15) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

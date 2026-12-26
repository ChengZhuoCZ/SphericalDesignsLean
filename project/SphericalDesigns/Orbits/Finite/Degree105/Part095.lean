import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows558 : Fast.Chunk cfg 558 1 :=
  Fast.Band.valid (r:=13) (k:=52) (s:=2) (by decide +kernel)
theorem rows559 : Fast.Chunk cfg 559 2 :=
  Fast.Band.valid (r:=14) (k:=0) (s:=2) (by decide +kernel)
theorem rows561 : Fast.Chunk cfg 561 2 :=
  Fast.Band.valid (r:=14) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

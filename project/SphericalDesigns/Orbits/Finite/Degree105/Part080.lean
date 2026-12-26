import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows471 : Fast.Chunk cfg 471 1 :=
  Fast.Band.valid (r:=10) (k:=64) (s:=2) (by decide +kernel)
theorem rows472 : Fast.Chunk cfg 472 2 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)
theorem rows474 : Fast.Chunk cfg 474 2 :=
  Fast.Band.valid (r:=11) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

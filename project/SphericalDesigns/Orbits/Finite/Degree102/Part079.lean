import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows470 : Fast.Chunk cfg 470 2 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=1) (by decide +kernel)
theorem rows472 : Fast.Chunk cfg 472 2 :=
  Fast.Band.valid (r:=5) (k:=38) (s:=1) (by decide +kernel)
theorem rows474 : Fast.Chunk cfg 474 2 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102

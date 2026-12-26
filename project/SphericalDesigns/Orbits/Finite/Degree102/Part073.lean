import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows434 : Fast.Chunk cfg 434 2 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=1) (by decide +kernel)
theorem rows436 : Fast.Chunk cfg 436 2 :=
  Fast.Band.valid (r:=5) (k:=2) (s:=1) (by decide +kernel)
theorem rows438 : Fast.Chunk cfg 438 2 :=
  Fast.Band.valid (r:=5) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102

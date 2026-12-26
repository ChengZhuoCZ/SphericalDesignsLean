import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows436 : Fast.Chunk cfg 436 2 :=
  Fast.Band.valid (r:=9) (k:=64) (s:=2) (by decide +kernel)
theorem rows438 : Fast.Chunk cfg 438 1 :=
  Fast.Band.valid (r:=9) (k:=68) (s:=2) (by decide +kernel)
theorem rows439 : Fast.Chunk cfg 439 2 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

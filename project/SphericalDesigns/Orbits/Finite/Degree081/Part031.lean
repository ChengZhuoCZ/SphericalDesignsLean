import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows431 : Fast.Chunk cfg 431 5 :=
  Fast.Band.valid (r:=18) (k:=0) (s:=2) (by decide +kernel)
theorem rows436 : Fast.Chunk cfg 436 3 :=
  Fast.Band.valid (r:=19) (k:=0) (s:=2) (by decide +kernel)
theorem rows439 : Fast.Chunk cfg 439 1 :=
  Fast.Band.valid (r:=20) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081

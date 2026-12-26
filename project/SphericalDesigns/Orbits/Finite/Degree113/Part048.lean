import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows431 : Fast.Chunk cfg 431 3 :=
  Fast.Band.valid (r:=9) (k:=54) (s:=2) (by decide +kernel)
theorem rows434 : Fast.Chunk cfg 434 3 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=2) (by decide +kernel)
theorem rows437 : Fast.Chunk cfg 437 3 :=
  Fast.Band.valid (r:=10) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113

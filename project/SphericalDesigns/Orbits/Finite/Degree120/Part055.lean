import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows329 : Fast.Chunk cfg 329 2 :=
  Fast.Band.valid (r:=2) (k:=98) (s:=1) (by decide +kernel)
theorem rows331 : Fast.Chunk cfg 331 1 :=
  Fast.Band.valid (r:=2) (k:=100) (s:=1) (by decide +kernel)
theorem rows332 : Fast.Chunk cfg 332 2 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120

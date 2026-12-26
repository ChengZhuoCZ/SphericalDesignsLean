import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows336 : Fast.Chunk cfg 336 1 :=
  Fast.Band.valid (r:=2) (k:=49) (s:=1) (by decide +kernel)
theorem rows337 : Fast.Chunk cfg 337 1 :=
  Fast.Band.valid (r:=2) (k:=50) (s:=1) (by decide +kernel)
theorem rows338 : Fast.Chunk cfg 338 1 :=
  Fast.Band.valid (r:=2) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148

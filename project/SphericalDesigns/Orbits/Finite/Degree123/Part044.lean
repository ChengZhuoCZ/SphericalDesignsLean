import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows386 : Fast.Chunk cfg 386 3 :=
  Fast.Band.valid (r:=8) (k:=6) (s:=2) (by decide +kernel)
theorem rows389 : Fast.Chunk cfg 389 3 :=
  Fast.Band.valid (r:=8) (k:=12) (s:=2) (by decide +kernel)
theorem rows392 : Fast.Chunk cfg 392 3 :=
  Fast.Band.valid (r:=8) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123

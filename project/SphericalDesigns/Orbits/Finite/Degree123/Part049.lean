import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows431 : Fast.Chunk cfg 431 3 :=
  Fast.Band.valid (r:=9) (k:=36) (s:=2) (by decide +kernel)
theorem rows434 : Fast.Chunk cfg 434 3 :=
  Fast.Band.valid (r:=9) (k:=42) (s:=2) (by decide +kernel)
theorem rows437 : Fast.Chunk cfg 437 2 :=
  Fast.Band.valid (r:=9) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123

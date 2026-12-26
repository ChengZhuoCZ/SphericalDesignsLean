import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows464 : Fast.Chunk cfg 464 3 :=
  Fast.Band.valid (r:=11) (k:=6) (s:=2) (by decide +kernel)
theorem rows467 : Fast.Chunk cfg 467 3 :=
  Fast.Band.valid (r:=11) (k:=12) (s:=2) (by decide +kernel)
theorem rows470 : Fast.Chunk cfg 470 3 :=
  Fast.Band.valid (r:=11) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123

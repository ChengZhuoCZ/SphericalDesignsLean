import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows657 : Fast.Chunk cfg 657 1 :=
  Fast.Band.valid (r:=6) (k:=22) (s:=1) (by decide +kernel)
theorem rows658 : Fast.Chunk cfg 658 1 :=
  Fast.Band.valid (r:=6) (k:=23) (s:=1) (by decide +kernel)
theorem rows659 : Fast.Chunk cfg 659 1 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130

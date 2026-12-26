import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows317 : Fast.Chunk cfg 317 3 :=
  Fast.Band.valid (r:=6) (k:=12) (s:=2) (by decide +kernel)
theorem rows320 : Fast.Chunk cfg 320 3 :=
  Fast.Band.valid (r:=6) (k:=18) (s:=2) (by decide +kernel)
theorem rows323 : Fast.Chunk cfg 323 3 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123

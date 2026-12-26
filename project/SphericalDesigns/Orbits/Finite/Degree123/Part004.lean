import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows36 : Fast.Chunk cfg 36 3 :=
  Fast.Band.valid (r:=0) (k:=74) (s:=2) (by decide +kernel)
theorem rows39 : Fast.Chunk cfg 39 3 :=
  Fast.Band.valid (r:=0) (k:=80) (s:=2) (by decide +kernel)
theorem rows42 : Fast.Chunk cfg 42 3 :=
  Fast.Band.valid (r:=0) (k:=86) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123

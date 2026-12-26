import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows272 : Fast.Chunk cfg 272 3 :=
  Fast.Band.valid (r:=5) (k:=6) (s:=2) (by decide +kernel)
theorem rows275 : Fast.Chunk cfg 275 3 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=2) (by decide +kernel)
theorem rows278 : Fast.Chunk cfg 278 3 :=
  Fast.Band.valid (r:=5) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123

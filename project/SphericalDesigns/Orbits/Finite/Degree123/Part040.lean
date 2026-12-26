import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows352 : Fast.Chunk cfg 352 3 :=
  Fast.Band.valid (r:=7) (k:=6) (s:=2) (by decide +kernel)
theorem rows355 : Fast.Chunk cfg 355 3 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=2) (by decide +kernel)
theorem rows358 : Fast.Chunk cfg 358 3 :=
  Fast.Band.valid (r:=7) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123

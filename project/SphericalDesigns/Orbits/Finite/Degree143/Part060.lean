import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows359 : Fast.Chunk cfg 359 2 :=
  Fast.Band.valid (r:=5) (k:=80) (s:=2) (by decide +kernel)
theorem rows361 : Fast.Chunk cfg 361 2 :=
  Fast.Band.valid (r:=5) (k:=84) (s:=2) (by decide +kernel)
theorem rows363 : Fast.Chunk cfg 363 2 :=
  Fast.Band.valid (r:=5) (k:=88) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143

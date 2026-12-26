import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows359 : Fast.Chunk cfg 359 4 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)
theorem rows363 : Fast.Chunk cfg 363 4 :=
  Fast.Band.valid (r:=9) (k:=8) (s:=2) (by decide +kernel)
theorem rows367 : Fast.Chunk cfg 367 4 :=
  Fast.Band.valid (r:=9) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119

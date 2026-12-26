import SphericalDesigns.Orbits.Finite.Degree080.Inputs

namespace SphericalDesigns.Orbits.Degree080
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows356 : Fast.Chunk cfg 356 7 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=1) (by decide +kernel)
theorem rows363 : Fast.Chunk cfg 363 4 :=
  Fast.Band.valid (r:=7) (k:=7) (s:=1) (by decide +kernel)
theorem rows367 : Fast.Chunk cfg 367 1 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree080

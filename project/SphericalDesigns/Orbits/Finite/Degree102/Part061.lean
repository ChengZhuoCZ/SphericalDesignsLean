import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows363 : Fast.Chunk cfg 363 2 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=1) (by decide +kernel)
theorem rows365 : Fast.Chunk cfg 365 2 :=
  Fast.Band.valid (r:=4) (k:=2) (s:=1) (by decide +kernel)
theorem rows367 : Fast.Chunk cfg 367 2 :=
  Fast.Band.valid (r:=4) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102

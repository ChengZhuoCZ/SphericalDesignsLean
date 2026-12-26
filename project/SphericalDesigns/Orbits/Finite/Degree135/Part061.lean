import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows365 : Fast.Chunk cfg 365 2 :=
  Fast.Band.valid (r:=6) (k:=36) (s:=2) (by decide +kernel)
theorem rows367 : Fast.Chunk cfg 367 2 :=
  Fast.Band.valid (r:=6) (k:=40) (s:=2) (by decide +kernel)
theorem rows369 : Fast.Chunk cfg 369 2 :=
  Fast.Band.valid (r:=6) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135

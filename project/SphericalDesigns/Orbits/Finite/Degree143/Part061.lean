import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows365 : Fast.Chunk cfg 365 2 :=
  Fast.Band.valid (r:=5) (k:=92) (s:=2) (by decide +kernel)
theorem rows367 : Fast.Chunk cfg 367 2 :=
  Fast.Band.valid (r:=5) (k:=96) (s:=2) (by decide +kernel)
theorem rows369 : Fast.Chunk cfg 369 2 :=
  Fast.Band.valid (r:=5) (k:=100) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143

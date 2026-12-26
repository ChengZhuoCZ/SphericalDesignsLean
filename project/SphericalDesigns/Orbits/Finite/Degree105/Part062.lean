import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows366 : Fast.Chunk cfg 366 1 :=
  Fast.Band.valid (r:=7) (k:=76) (s:=2) (by decide +kernel)
theorem rows367 : Fast.Chunk cfg 367 2 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)
theorem rows369 : Fast.Chunk cfg 369 2 :=
  Fast.Band.valid (r:=8) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

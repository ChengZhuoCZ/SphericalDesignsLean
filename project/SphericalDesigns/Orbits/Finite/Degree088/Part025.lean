import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows369 : Fast.Chunk cfg 369 5 :=
  Fast.Band.valid (r:=5) (k:=25) (s:=1) (by decide +kernel)
theorem rows374 : Fast.Chunk cfg 374 5 :=
  Fast.Band.valid (r:=5) (k:=30) (s:=1) (by decide +kernel)
theorem rows379 : Fast.Chunk cfg 379 4 :=
  Fast.Band.valid (r:=5) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088

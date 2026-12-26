import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows369 : Fast.Chunk cfg 369 5 :=
  Fast.Band.valid (r:=12) (k:=20) (s:=2) (by decide +kernel)
theorem rows374 : Fast.Chunk cfg 374 2 :=
  Fast.Band.valid (r:=12) (k:=30) (s:=2) (by decide +kernel)
theorem rows376 : Fast.Chunk cfg 376 5 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081

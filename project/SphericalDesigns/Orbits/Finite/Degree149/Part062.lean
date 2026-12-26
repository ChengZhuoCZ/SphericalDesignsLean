import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows370 : Fast.Chunk cfg 370 2 :=
  Fast.Band.valid (r:=5) (k:=92) (s:=2) (by decide +kernel)
theorem rows372 : Fast.Chunk cfg 372 2 :=
  Fast.Band.valid (r:=5) (k:=96) (s:=2) (by decide +kernel)
theorem rows374 : Fast.Chunk cfg 374 2 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149

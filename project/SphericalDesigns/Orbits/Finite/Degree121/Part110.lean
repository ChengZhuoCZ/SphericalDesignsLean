import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows330 : Fast.Chunk cfg 330 1 :=
  Fast.Band.valid (r:=5) (k:=92) (s:=2) (by decide +kernel)
theorem rows331 : Fast.Chunk cfg 331 1 :=
  Fast.Band.valid (r:=5) (k:=94) (s:=2) (by decide +kernel)
theorem rows332 : Fast.Chunk cfg 332 1 :=
  Fast.Band.valid (r:=5) (k:=96) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

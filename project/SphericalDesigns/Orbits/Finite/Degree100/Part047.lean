import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows416 : Fast.Chunk cfg 416 3 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=1) (by decide +kernel)
theorem rows419 : Fast.Chunk cfg 419 3 :=
  Fast.Band.valid (r:=5) (k:=15) (s:=1) (by decide +kernel)
theorem rows422 : Fast.Chunk cfg 422 3 :=
  Fast.Band.valid (r:=5) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100

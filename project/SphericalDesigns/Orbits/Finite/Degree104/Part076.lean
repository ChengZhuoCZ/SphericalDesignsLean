import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows452 : Fast.Chunk cfg 452 2 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=1) (by decide +kernel)
theorem rows454 : Fast.Chunk cfg 454 2 :=
  Fast.Band.valid (r:=5) (k:=10) (s:=1) (by decide +kernel)
theorem rows456 : Fast.Chunk cfg 456 2 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104

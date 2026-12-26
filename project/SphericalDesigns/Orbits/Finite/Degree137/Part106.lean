import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows318 : Fast.Chunk cfg 318 1 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=2) (by decide +kernel)
theorem rows319 : Fast.Chunk cfg 319 1 :=
  Fast.Band.valid (r:=5) (k:=10) (s:=2) (by decide +kernel)
theorem rows320 : Fast.Chunk cfg 320 1 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137

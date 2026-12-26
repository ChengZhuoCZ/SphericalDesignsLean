import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows414 : Fast.Chunk cfg 414 1 :=
  Fast.Band.valid (r:=6) (k:=92) (s:=2) (by decide +kernel)
theorem rows415 : Fast.Chunk cfg 415 1 :=
  Fast.Band.valid (r:=6) (k:=94) (s:=2) (by decide +kernel)
theorem rows416 : Fast.Chunk cfg 416 1 :=
  Fast.Band.valid (r:=6) (k:=96) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137

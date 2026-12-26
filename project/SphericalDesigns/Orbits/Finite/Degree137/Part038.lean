import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows114 : Fast.Chunk cfg 114 1 :=
  Fast.Band.valid (r:=1) (k:=92) (s:=2) (by decide +kernel)
theorem rows115 : Fast.Chunk cfg 115 1 :=
  Fast.Band.valid (r:=1) (k:=94) (s:=2) (by decide +kernel)
theorem rows116 : Fast.Chunk cfg 116 1 :=
  Fast.Band.valid (r:=1) (k:=96) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137

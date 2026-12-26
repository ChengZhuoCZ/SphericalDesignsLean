import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows180 : Fast.Chunk cfg 180 1 :=
  Fast.Band.valid (r:=2) (k:=92) (s:=2) (by decide +kernel)
theorem rows181 : Fast.Chunk cfg 181 1 :=
  Fast.Band.valid (r:=2) (k:=94) (s:=2) (by decide +kernel)
theorem rows182 : Fast.Chunk cfg 182 1 :=
  Fast.Band.valid (r:=2) (k:=96) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137

import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows178 : Fast.Chunk cfg 178 1 :=
  Fast.Band.valid (r:=2) (k:=108) (s:=2) (by decide +kernel)
theorem rows179 : Fast.Chunk cfg 179 3 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)
theorem rows182 : Fast.Chunk cfg 182 3 :=
  Fast.Band.valid (r:=3) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129

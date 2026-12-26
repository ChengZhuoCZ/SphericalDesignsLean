import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows189 : Fast.Chunk cfg 189 1 :=
  Fast.Band.valid (r:=1) (k:=61) (s:=1) (by decide +kernel)
theorem rows190 : Fast.Chunk cfg 190 1 :=
  Fast.Band.valid (r:=1) (k:=62) (s:=1) (by decide +kernel)
theorem rows191 : Fast.Chunk cfg 191 1 :=
  Fast.Band.valid (r:=1) (k:=63) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128

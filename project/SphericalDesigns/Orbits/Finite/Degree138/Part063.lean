import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows189 : Fast.Chunk cfg 189 1 :=
  Fast.Band.valid (r:=1) (k:=51) (s:=1) (by decide +kernel)
theorem rows190 : Fast.Chunk cfg 190 1 :=
  Fast.Band.valid (r:=1) (k:=52) (s:=1) (by decide +kernel)
theorem rows191 : Fast.Chunk cfg 191 1 :=
  Fast.Band.valid (r:=1) (k:=53) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138

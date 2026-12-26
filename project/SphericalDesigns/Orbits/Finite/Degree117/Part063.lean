import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows189 : Fast.Chunk cfg 189 1 :=
  Fast.Band.valid (r:=3) (k:=38) (s:=2) (by decide +kernel)
theorem rows190 : Fast.Chunk cfg 190 1 :=
  Fast.Band.valid (r:=3) (k:=40) (s:=2) (by decide +kernel)
theorem rows191 : Fast.Chunk cfg 191 1 :=
  Fast.Band.valid (r:=3) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

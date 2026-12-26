import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows190 : Fast.Chunk cfg 190 2 :=
  Fast.Band.valid (r:=3) (k:=76) (s:=2) (by decide +kernel)
theorem rows192 : Fast.Chunk cfg 192 2 :=
  Fast.Band.valid (r:=3) (k:=80) (s:=2) (by decide +kernel)
theorem rows194 : Fast.Chunk cfg 194 2 :=
  Fast.Band.valid (r:=3) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

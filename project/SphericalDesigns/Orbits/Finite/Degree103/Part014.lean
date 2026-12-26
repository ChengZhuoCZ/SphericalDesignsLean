import SphericalDesigns.Orbits.Finite.Degree103.Inputs

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows203 : Fast.Chunk cfg 203 5 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=2) (by decide +kernel)
theorem rows208 : Fast.Chunk cfg 208 5 :=
  Fast.Band.valid (r:=4) (k:=50) (s:=2) (by decide +kernel)
theorem rows213 : Fast.Chunk cfg 213 5 :=
  Fast.Band.valid (r:=4) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree103

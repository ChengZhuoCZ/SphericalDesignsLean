import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows200 : Fast.Chunk cfg 200 4 :=
  Fast.Band.valid (r:=3) (k:=72) (s:=2) (by decide +kernel)
theorem rows204 : Fast.Chunk cfg 204 4 :=
  Fast.Band.valid (r:=3) (k:=80) (s:=2) (by decide +kernel)
theorem rows208 : Fast.Chunk cfg 208 1 :=
  Fast.Band.valid (r:=3) (k:=88) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119

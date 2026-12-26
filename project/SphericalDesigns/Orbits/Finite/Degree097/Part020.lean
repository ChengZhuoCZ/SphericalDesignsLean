import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows179 : Fast.Chunk cfg 179 3 :=
  Fast.Band.valid (r:=3) (k:=78) (s:=2) (by decide +kernel)
theorem rows182 : Fast.Chunk cfg 182 1 :=
  Fast.Band.valid (r:=3) (k:=84) (s:=2) (by decide +kernel)
theorem rows183 : Fast.Chunk cfg 183 3 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097

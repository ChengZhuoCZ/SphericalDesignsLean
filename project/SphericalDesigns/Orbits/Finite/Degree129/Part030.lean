import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows265 : Fast.Chunk cfg 265 3 :=
  Fast.Band.valid (r:=4) (k:=72) (s:=2) (by decide +kernel)
theorem rows268 : Fast.Chunk cfg 268 3 :=
  Fast.Band.valid (r:=4) (k:=78) (s:=2) (by decide +kernel)
theorem rows271 : Fast.Chunk cfg 271 3 :=
  Fast.Band.valid (r:=4) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129

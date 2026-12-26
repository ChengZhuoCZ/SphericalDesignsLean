import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows225 : Fast.Chunk cfg 225 2 :=
  Fast.Band.valid (r:=4) (k:=52) (s:=2) (by decide +kernel)
theorem rows227 : Fast.Chunk cfg 227 2 :=
  Fast.Band.valid (r:=4) (k:=56) (s:=2) (by decide +kernel)
theorem rows229 : Fast.Chunk cfg 229 2 :=
  Fast.Band.valid (r:=4) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

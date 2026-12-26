import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows225 : Fast.Chunk cfg 225 1 :=
  Fast.Band.valid (r:=1) (k:=83) (s:=1) (by decide +kernel)
theorem rows226 : Fast.Chunk cfg 226 1 :=
  Fast.Band.valid (r:=1) (k:=84) (s:=1) (by decide +kernel)
theorem rows227 : Fast.Chunk cfg 227 1 :=
  Fast.Band.valid (r:=1) (k:=85) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

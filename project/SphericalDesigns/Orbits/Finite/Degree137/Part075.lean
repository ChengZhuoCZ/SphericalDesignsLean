import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows225 : Fast.Chunk cfg 225 1 :=
  Fast.Band.valid (r:=3) (k:=56) (s:=2) (by decide +kernel)
theorem rows226 : Fast.Chunk cfg 226 1 :=
  Fast.Band.valid (r:=3) (k:=58) (s:=2) (by decide +kernel)
theorem rows227 : Fast.Chunk cfg 227 1 :=
  Fast.Band.valid (r:=3) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137

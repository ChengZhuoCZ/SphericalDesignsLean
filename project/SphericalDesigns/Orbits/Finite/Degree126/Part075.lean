import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows225 : Fast.Chunk cfg 225 1 :=
  Fast.Band.valid (r:=1) (k:=99) (s:=1) (by decide +kernel)
theorem rows226 : Fast.Chunk cfg 226 1 :=
  Fast.Band.valid (r:=1) (k:=100) (s:=1) (by decide +kernel)
theorem rows227 : Fast.Chunk cfg 227 1 :=
  Fast.Band.valid (r:=1) (k:=101) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126

import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows144 : Fast.Chunk cfg 144 1 :=
  Fast.Band.valid (r:=2) (k:=26) (s:=2) (by decide +kernel)
theorem rows145 : Fast.Chunk cfg 145 1 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=2) (by decide +kernel)
theorem rows146 : Fast.Chunk cfg 146 1 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

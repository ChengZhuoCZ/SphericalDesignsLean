import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1104 : Fast.Chunk cfg 1104 1 :=
  Fast.Band.valid (r:=26) (k:=26) (s:=2) (by decide +kernel)
theorem rows1105 : Fast.Chunk cfg 1105 1 :=
  Fast.Band.valid (r:=26) (k:=28) (s:=2) (by decide +kernel)
theorem rows1106 : Fast.Chunk cfg 1106 1 :=
  Fast.Band.valid (r:=27) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

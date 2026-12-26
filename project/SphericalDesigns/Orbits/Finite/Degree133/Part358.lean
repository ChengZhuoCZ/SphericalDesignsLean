import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1074 : Fast.Chunk cfg 1074 1 :=
  Fast.Band.valid (r:=25) (k:=0) (s:=2) (by decide +kernel)
theorem rows1075 : Fast.Chunk cfg 1075 1 :=
  Fast.Band.valid (r:=25) (k:=2) (s:=2) (by decide +kernel)
theorem rows1076 : Fast.Chunk cfg 1076 1 :=
  Fast.Band.valid (r:=25) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

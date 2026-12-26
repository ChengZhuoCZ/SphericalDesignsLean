import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1089 : Fast.Chunk cfg 1089 1 :=
  Fast.Band.valid (r:=25) (k:=30) (s:=2) (by decide +kernel)
theorem rows1090 : Fast.Chunk cfg 1090 1 :=
  Fast.Band.valid (r:=25) (k:=32) (s:=2) (by decide +kernel)
theorem rows1091 : Fast.Chunk cfg 1091 1 :=
  Fast.Band.valid (r:=26) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

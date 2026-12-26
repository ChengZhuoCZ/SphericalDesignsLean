import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1068 : Fast.Chunk cfg 1068 1 :=
  Fast.Band.valid (r:=24) (k:=26) (s:=2) (by decide +kernel)
theorem rows1069 : Fast.Chunk cfg 1069 1 :=
  Fast.Band.valid (r:=24) (k:=28) (s:=2) (by decide +kernel)
theorem rows1070 : Fast.Chunk cfg 1070 1 :=
  Fast.Band.valid (r:=24) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

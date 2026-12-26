import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1047 : Fast.Chunk cfg 1047 1 :=
  Fast.Band.valid (r:=23) (k:=26) (s:=2) (by decide +kernel)
theorem rows1048 : Fast.Chunk cfg 1048 1 :=
  Fast.Band.valid (r:=23) (k:=28) (s:=2) (by decide +kernel)
theorem rows1049 : Fast.Chunk cfg 1049 1 :=
  Fast.Band.valid (r:=23) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

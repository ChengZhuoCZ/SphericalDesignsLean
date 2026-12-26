import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1113 : Fast.Chunk cfg 1113 1 :=
  Fast.Band.valid (r:=27) (k:=14) (s:=2) (by decide +kernel)
theorem rows1114 : Fast.Chunk cfg 1114 1 :=
  Fast.Band.valid (r:=27) (k:=16) (s:=2) (by decide +kernel)
theorem rows1115 : Fast.Chunk cfg 1115 1 :=
  Fast.Band.valid (r:=27) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

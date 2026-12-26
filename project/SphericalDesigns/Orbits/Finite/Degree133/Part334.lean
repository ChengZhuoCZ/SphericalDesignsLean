import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1002 : Fast.Chunk cfg 1002 1 :=
  Fast.Band.valid (r:=21) (k:=32) (s:=2) (by decide +kernel)
theorem rows1003 : Fast.Chunk cfg 1003 1 :=
  Fast.Band.valid (r:=21) (k:=34) (s:=2) (by decide +kernel)
theorem rows1004 : Fast.Chunk cfg 1004 1 :=
  Fast.Band.valid (r:=21) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

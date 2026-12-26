import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1011 : Fast.Chunk cfg 1011 1 :=
  Fast.Band.valid (r:=22) (k:=0) (s:=2) (by decide +kernel)
theorem rows1012 : Fast.Chunk cfg 1012 1 :=
  Fast.Band.valid (r:=22) (k:=2) (s:=2) (by decide +kernel)
theorem rows1013 : Fast.Chunk cfg 1013 1 :=
  Fast.Band.valid (r:=22) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

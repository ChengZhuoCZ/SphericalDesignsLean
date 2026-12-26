import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows948 : Fast.Chunk cfg 948 1 :=
  Fast.Band.valid (r:=19) (k:=36) (s:=2) (by decide +kernel)
theorem rows949 : Fast.Chunk cfg 949 1 :=
  Fast.Band.valid (r:=19) (k:=38) (s:=2) (by decide +kernel)
theorem rows950 : Fast.Chunk cfg 950 1 :=
  Fast.Band.valid (r:=19) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows126 : Fast.Chunk cfg 126 1 :=
  Fast.Band.valid (r:=1) (k:=120) (s:=2) (by decide +kernel)
theorem rows127 : Fast.Chunk cfg 127 1 :=
  Fast.Band.valid (r:=1) (k:=122) (s:=2) (by decide +kernel)
theorem rows128 : Fast.Chunk cfg 128 1 :=
  Fast.Band.valid (r:=1) (k:=124) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

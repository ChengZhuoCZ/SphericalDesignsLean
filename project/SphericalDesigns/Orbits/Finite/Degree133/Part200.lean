import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows600 : Fast.Chunk cfg 600 1 :=
  Fast.Band.valid (r:=10) (k:=42) (s:=2) (by decide +kernel)
theorem rows601 : Fast.Chunk cfg 601 1 :=
  Fast.Band.valid (r:=10) (k:=44) (s:=2) (by decide +kernel)
theorem rows602 : Fast.Chunk cfg 602 1 :=
  Fast.Band.valid (r:=10) (k:=46) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

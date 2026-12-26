import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows702 : Fast.Chunk cfg 702 1 :=
  Fast.Band.valid (r:=12) (k:=62) (s:=2) (by decide +kernel)
theorem rows703 : Fast.Chunk cfg 703 1 :=
  Fast.Band.valid (r:=12) (k:=64) (s:=2) (by decide +kernel)
theorem rows704 : Fast.Chunk cfg 704 1 :=
  Fast.Band.valid (r:=12) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows162 : Fast.Chunk cfg 162 1 :=
  Fast.Band.valid (r:=2) (k:=62) (s:=2) (by decide +kernel)
theorem rows163 : Fast.Chunk cfg 163 1 :=
  Fast.Band.valid (r:=2) (k:=64) (s:=2) (by decide +kernel)
theorem rows164 : Fast.Chunk cfg 164 1 :=
  Fast.Band.valid (r:=2) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

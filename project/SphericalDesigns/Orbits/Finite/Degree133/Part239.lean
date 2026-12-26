import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows717 : Fast.Chunk cfg 717 1 :=
  Fast.Band.valid (r:=13) (k:=6) (s:=2) (by decide +kernel)
theorem rows718 : Fast.Chunk cfg 718 1 :=
  Fast.Band.valid (r:=13) (k:=8) (s:=2) (by decide +kernel)
theorem rows719 : Fast.Chunk cfg 719 1 :=
  Fast.Band.valid (r:=13) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

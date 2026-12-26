import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows717 : Fast.Chunk cfg 717 1 :=
  Fast.Band.valid (r:=7) (k:=11) (s:=1) (by decide +kernel)
theorem rows718 : Fast.Chunk cfg 718 1 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=1) (by decide +kernel)
theorem rows719 : Fast.Chunk cfg 719 1 :=
  Fast.Band.valid (r:=7) (k:=13) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130

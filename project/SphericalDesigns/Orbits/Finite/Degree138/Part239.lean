import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows717 : Fast.Chunk cfg 717 1 :=
  Fast.Band.valid (r:=6) (k:=34) (s:=1) (by decide +kernel)
theorem rows718 : Fast.Chunk cfg 718 1 :=
  Fast.Band.valid (r:=6) (k:=35) (s:=1) (by decide +kernel)
theorem rows719 : Fast.Chunk cfg 719 1 :=
  Fast.Band.valid (r:=6) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138

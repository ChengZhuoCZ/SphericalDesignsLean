import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows717 : Fast.Chunk cfg 717 1 :=
  Fast.Band.valid (r:=15) (k:=26) (s:=2) (by decide +kernel)
theorem rows718 : Fast.Chunk cfg 718 1 :=
  Fast.Band.valid (r:=15) (k:=28) (s:=2) (by decide +kernel)
theorem rows719 : Fast.Chunk cfg 719 1 :=
  Fast.Band.valid (r:=15) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

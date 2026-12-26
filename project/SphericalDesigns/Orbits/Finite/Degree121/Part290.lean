import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows870 : Fast.Chunk cfg 870 1 :=
  Fast.Band.valid (r:=21) (k:=20) (s:=2) (by decide +kernel)
theorem rows871 : Fast.Chunk cfg 871 1 :=
  Fast.Band.valid (r:=21) (k:=22) (s:=2) (by decide +kernel)
theorem rows872 : Fast.Chunk cfg 872 1 :=
  Fast.Band.valid (r:=21) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows870 : Fast.Chunk cfg 870 1 :=
  Fast.Band.valid (r:=15) (k:=32) (s:=2) (by decide +kernel)
theorem rows871 : Fast.Chunk cfg 871 1 :=
  Fast.Band.valid (r:=15) (k:=34) (s:=2) (by decide +kernel)
theorem rows872 : Fast.Chunk cfg 872 1 :=
  Fast.Band.valid (r:=15) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141

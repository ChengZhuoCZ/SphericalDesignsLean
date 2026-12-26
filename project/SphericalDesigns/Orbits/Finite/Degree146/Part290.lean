import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows870 : Fast.Chunk cfg 870 1 :=
  Fast.Band.valid (r:=7) (k:=10) (s:=1) (by decide +kernel)
theorem rows871 : Fast.Chunk cfg 871 1 :=
  Fast.Band.valid (r:=7) (k:=11) (s:=1) (by decide +kernel)
theorem rows872 : Fast.Chunk cfg 872 1 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

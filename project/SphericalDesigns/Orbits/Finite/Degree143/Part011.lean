import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows66 : Fast.Chunk cfg 66 2 :=
  Fast.Band.valid (r:=0) (k:=134) (s:=2) (by decide +kernel)
theorem rows68 : Fast.Chunk cfg 68 2 :=
  Fast.Band.valid (r:=0) (k:=138) (s:=2) (by decide +kernel)
theorem rows70 : Fast.Chunk cfg 70 1 :=
  Fast.Band.valid (r:=0) (k:=142) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143

import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows241 : Fast.Chunk cfg 241 3 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=1) (by decide +kernel)
theorem rows244 : Fast.Chunk cfg 244 3 :=
  Fast.Band.valid (r:=2) (k:=63) (s:=1) (by decide +kernel)
theorem rows247 : Fast.Chunk cfg 247 3 :=
  Fast.Band.valid (r:=2) (k:=66) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094

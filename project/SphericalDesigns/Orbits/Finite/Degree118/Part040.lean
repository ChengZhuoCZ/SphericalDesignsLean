import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows239 : Fast.Chunk cfg 239 2 :=
  Fast.Band.valid (r:=2) (k:=12) (s:=1) (by decide +kernel)
theorem rows241 : Fast.Chunk cfg 241 2 :=
  Fast.Band.valid (r:=2) (k:=14) (s:=1) (by decide +kernel)
theorem rows243 : Fast.Chunk cfg 243 2 :=
  Fast.Band.valid (r:=2) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118

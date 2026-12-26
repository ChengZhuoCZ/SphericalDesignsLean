import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows239 : Fast.Chunk cfg 239 2 :=
  Fast.Band.valid (r:=3) (k:=72) (s:=2) (by decide +kernel)
theorem rows241 : Fast.Chunk cfg 241 2 :=
  Fast.Band.valid (r:=3) (k:=76) (s:=2) (by decide +kernel)
theorem rows243 : Fast.Chunk cfg 243 2 :=
  Fast.Band.valid (r:=3) (k:=80) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143

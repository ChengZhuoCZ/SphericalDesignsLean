import SphericalDesigns.Orbits.Finite.Degree111.Inputs

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows239 : Fast.Chunk cfg 239 4 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)
theorem rows243 : Fast.Chunk cfg 243 4 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=2) (by decide +kernel)
theorem rows247 : Fast.Chunk cfg 247 4 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree111

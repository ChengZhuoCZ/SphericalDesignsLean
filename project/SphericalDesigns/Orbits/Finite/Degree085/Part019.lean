import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows268 : Fast.Chunk cfg 268 5 :=
  Fast.Band.valid (r:=7) (k:=20) (s:=2) (by decide +kernel)
theorem rows273 : Fast.Chunk cfg 273 5 :=
  Fast.Band.valid (r:=7) (k:=30) (s:=2) (by decide +kernel)
theorem rows278 : Fast.Chunk cfg 278 5 :=
  Fast.Band.valid (r:=7) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085

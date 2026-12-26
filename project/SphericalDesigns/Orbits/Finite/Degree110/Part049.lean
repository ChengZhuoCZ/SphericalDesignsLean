import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows293 : Fast.Chunk cfg 293 2 :=
  Fast.Band.valid (r:=2) (k:=82) (s:=1) (by decide +kernel)
theorem rows295 : Fast.Chunk cfg 295 2 :=
  Fast.Band.valid (r:=2) (k:=84) (s:=1) (by decide +kernel)
theorem rows297 : Fast.Chunk cfg 297 2 :=
  Fast.Band.valid (r:=2) (k:=86) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110

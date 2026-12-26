import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows285 : Fast.Chunk cfg 285 1 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=1) (by decide +kernel)
theorem rows286 : Fast.Chunk cfg 286 1 :=
  Fast.Band.valid (r:=2) (k:=29) (s:=1) (by decide +kernel)
theorem rows287 : Fast.Chunk cfg 287 1 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132

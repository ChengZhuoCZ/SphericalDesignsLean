import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows396 : Fast.Chunk cfg 396 1 :=
  Fast.Band.valid (r:=3) (k:=22) (s:=1) (by decide +kernel)
theorem rows397 : Fast.Chunk cfg 397 1 :=
  Fast.Band.valid (r:=3) (k:=23) (s:=1) (by decide +kernel)
theorem rows398 : Fast.Chunk cfg 398 1 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132

import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows705 : Fast.Chunk cfg 705 1 :=
  Fast.Band.valid (r:=6) (k:=28) (s:=1) (by decide +kernel)
theorem rows706 : Fast.Chunk cfg 706 1 :=
  Fast.Band.valid (r:=6) (k:=29) (s:=1) (by decide +kernel)
theorem rows707 : Fast.Chunk cfg 707 1 :=
  Fast.Band.valid (r:=6) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132

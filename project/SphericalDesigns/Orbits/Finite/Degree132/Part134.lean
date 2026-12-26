import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows402 : Fast.Chunk cfg 402 1 :=
  Fast.Band.valid (r:=3) (k:=28) (s:=1) (by decide +kernel)
theorem rows403 : Fast.Chunk cfg 403 1 :=
  Fast.Band.valid (r:=3) (k:=29) (s:=1) (by decide +kernel)
theorem rows404 : Fast.Chunk cfg 404 1 :=
  Fast.Band.valid (r:=3) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132

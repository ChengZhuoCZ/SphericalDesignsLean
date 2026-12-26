import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows531 : Fast.Chunk cfg 531 1 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=1) (by decide +kernel)
theorem rows532 : Fast.Chunk cfg 532 1 :=
  Fast.Band.valid (r:=4) (k:=49) (s:=1) (by decide +kernel)
theorem rows533 : Fast.Chunk cfg 533 1 :=
  Fast.Band.valid (r:=4) (k:=50) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132

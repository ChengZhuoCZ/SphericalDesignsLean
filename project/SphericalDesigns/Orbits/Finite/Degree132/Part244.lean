import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows732 : Fast.Chunk cfg 732 1 :=
  Fast.Band.valid (r:=6) (k:=55) (s:=1) (by decide +kernel)
theorem rows733 : Fast.Chunk cfg 733 1 :=
  Fast.Band.valid (r:=6) (k:=56) (s:=1) (by decide +kernel)
theorem rows734 : Fast.Chunk cfg 734 1 :=
  Fast.Band.valid (r:=6) (k:=57) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132

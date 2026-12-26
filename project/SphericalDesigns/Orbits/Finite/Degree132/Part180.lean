import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows540 : Fast.Chunk cfg 540 1 :=
  Fast.Band.valid (r:=4) (k:=57) (s:=1) (by decide +kernel)
theorem rows541 : Fast.Chunk cfg 541 1 :=
  Fast.Band.valid (r:=4) (k:=58) (s:=1) (by decide +kernel)
theorem rows542 : Fast.Chunk cfg 542 1 :=
  Fast.Band.valid (r:=4) (k:=59) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132

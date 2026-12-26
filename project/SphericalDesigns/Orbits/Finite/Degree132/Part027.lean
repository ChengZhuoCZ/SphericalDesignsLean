import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows81 : Fast.Chunk cfg 81 1 :=
  Fast.Band.valid (r:=0) (k:=82) (s:=1) (by decide +kernel)
theorem rows82 : Fast.Chunk cfg 82 1 :=
  Fast.Band.valid (r:=0) (k:=83) (s:=1) (by decide +kernel)
theorem rows83 : Fast.Chunk cfg 83 1 :=
  Fast.Band.valid (r:=0) (k:=84) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132

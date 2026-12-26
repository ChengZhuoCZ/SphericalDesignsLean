import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1059 : Fast.Chunk cfg 1059 1 :=
  Fast.Band.valid (r:=11) (k:=37) (s:=1) (by decide +kernel)
theorem rows1060 : Fast.Chunk cfg 1060 1 :=
  Fast.Band.valid (r:=11) (k:=38) (s:=1) (by decide +kernel)
theorem rows1061 : Fast.Chunk cfg 1061 1 :=
  Fast.Band.valid (r:=11) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132

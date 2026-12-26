import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1101 : Fast.Chunk cfg 1101 1 :=
  Fast.Band.valid (r:=12) (k:=34) (s:=1) (by decide +kernel)
theorem rows1102 : Fast.Chunk cfg 1102 1 :=
  Fast.Band.valid (r:=12) (k:=35) (s:=1) (by decide +kernel)
theorem rows1103 : Fast.Chunk cfg 1103 1 :=
  Fast.Band.valid (r:=12) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132

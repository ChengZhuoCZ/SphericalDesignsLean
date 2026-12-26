import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1041 : Fast.Chunk cfg 1041 1 :=
  Fast.Band.valid (r:=11) (k:=19) (s:=1) (by decide +kernel)
theorem rows1042 : Fast.Chunk cfg 1042 1 :=
  Fast.Band.valid (r:=11) (k:=20) (s:=1) (by decide +kernel)
theorem rows1043 : Fast.Chunk cfg 1043 1 :=
  Fast.Band.valid (r:=11) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132

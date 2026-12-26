import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1149 : Fast.Chunk cfg 1149 1 :=
  Fast.Band.valid (r:=14) (k:=16) (s:=1) (by decide +kernel)
theorem rows1150 : Fast.Chunk cfg 1150 1 :=
  Fast.Band.valid (r:=14) (k:=17) (s:=1) (by decide +kernel)
theorem rows1151 : Fast.Chunk cfg 1151 1 :=
  Fast.Band.valid (r:=14) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132

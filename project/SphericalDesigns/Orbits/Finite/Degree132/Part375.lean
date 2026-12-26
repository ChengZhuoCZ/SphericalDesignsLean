import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1125 : Fast.Chunk cfg 1125 1 :=
  Fast.Band.valid (r:=13) (k:=21) (s:=1) (by decide +kernel)
theorem rows1126 : Fast.Chunk cfg 1126 1 :=
  Fast.Band.valid (r:=13) (k:=22) (s:=1) (by decide +kernel)
theorem rows1127 : Fast.Chunk cfg 1127 1 :=
  Fast.Band.valid (r:=13) (k:=23) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132

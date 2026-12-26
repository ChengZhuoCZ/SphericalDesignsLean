import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1125 : Fast.Chunk cfg 1125 1 :=
  Fast.Band.valid (r:=11) (k:=15) (s:=1) (by decide +kernel)
theorem rows1126 : Fast.Chunk cfg 1126 1 :=
  Fast.Band.valid (r:=11) (k:=16) (s:=1) (by decide +kernel)
theorem rows1127 : Fast.Chunk cfg 1127 1 :=
  Fast.Band.valid (r:=11) (k:=17) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150

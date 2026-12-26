import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1125 : Fast.Chunk cfg 1125 1 :=
  Fast.Band.valid (r:=22) (k:=52) (s:=2) (by decide +kernel)
theorem rows1126 : Fast.Chunk cfg 1126 1 :=
  Fast.Band.valid (r:=23) (k:=0) (s:=2) (by decide +kernel)
theorem rows1127 : Fast.Chunk cfg 1127 1 :=
  Fast.Band.valid (r:=23) (k:=2) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141

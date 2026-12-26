import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1113 : Fast.Chunk cfg 1113 1 :=
  Fast.Band.valid (r:=12) (k:=22) (s:=1) (by decide +kernel)
theorem rows1114 : Fast.Chunk cfg 1114 1 :=
  Fast.Band.valid (r:=12) (k:=23) (s:=1) (by decide +kernel)
theorem rows1115 : Fast.Chunk cfg 1115 1 :=
  Fast.Band.valid (r:=12) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134

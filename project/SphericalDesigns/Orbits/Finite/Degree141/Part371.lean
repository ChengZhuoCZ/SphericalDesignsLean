import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1113 : Fast.Chunk cfg 1113 1 :=
  Fast.Band.valid (r:=22) (k:=28) (s:=2) (by decide +kernel)
theorem rows1114 : Fast.Chunk cfg 1114 1 :=
  Fast.Band.valid (r:=22) (k:=30) (s:=2) (by decide +kernel)
theorem rows1115 : Fast.Chunk cfg 1115 1 :=
  Fast.Band.valid (r:=22) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141

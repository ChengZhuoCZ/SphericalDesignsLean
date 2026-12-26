import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows9 : Fast.Chunk cfg 9 3 :=
  Fast.Band.valid (r:=0) (k:=20) (s:=2) (by decide +kernel)
theorem rows12 : Fast.Chunk cfg 12 3 :=
  Fast.Band.valid (r:=0) (k:=26) (s:=2) (by decide +kernel)
theorem rows15 : Fast.Chunk cfg 15 3 :=
  Fast.Band.valid (r:=0) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129

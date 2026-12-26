import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1164 : Fast.Chunk cfg 1164 1 :=
  Fast.Band.valid (r:=24) (k:=26) (s:=2) (by decide +kernel)
theorem rows1165 : Fast.Chunk cfg 1165 1 :=
  Fast.Band.valid (r:=24) (k:=28) (s:=2) (by decide +kernel)
theorem rows1166 : Fast.Chunk cfg 1166 1 :=
  Fast.Band.valid (r:=24) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141

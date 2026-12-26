import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1200 : Fast.Chunk cfg 1200 1 :=
  Fast.Band.valid (r:=26) (k:=10) (s:=2) (by decide +kernel)
theorem rows1201 : Fast.Chunk cfg 1201 1 :=
  Fast.Band.valid (r:=26) (k:=12) (s:=2) (by decide +kernel)
theorem rows1202 : Fast.Chunk cfg 1202 1 :=
  Fast.Band.valid (r:=26) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141

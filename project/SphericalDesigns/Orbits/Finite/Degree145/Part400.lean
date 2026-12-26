import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1200 : Fast.Chunk cfg 1200 1 :=
  Fast.Band.valid (r:=24) (k:=2) (s:=2) (by decide +kernel)
theorem rows1201 : Fast.Chunk cfg 1201 1 :=
  Fast.Band.valid (r:=24) (k:=4) (s:=2) (by decide +kernel)
theorem rows1202 : Fast.Chunk cfg 1202 1 :=
  Fast.Band.valid (r:=24) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

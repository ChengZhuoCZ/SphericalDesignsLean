import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows258 : Fast.Chunk cfg 258 1 :=
  Fast.Band.valid (r:=3) (k:=92) (s:=2) (by decide +kernel)
theorem rows259 : Fast.Chunk cfg 259 1 :=
  Fast.Band.valid (r:=3) (k:=94) (s:=2) (by decide +kernel)
theorem rows260 : Fast.Chunk cfg 260 1 :=
  Fast.Band.valid (r:=3) (k:=96) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

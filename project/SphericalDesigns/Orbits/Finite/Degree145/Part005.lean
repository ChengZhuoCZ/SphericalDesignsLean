import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows15 : Fast.Chunk cfg 15 1 :=
  Fast.Band.valid (r:=0) (k:=32) (s:=2) (by decide +kernel)
theorem rows16 : Fast.Chunk cfg 16 1 :=
  Fast.Band.valid (r:=0) (k:=34) (s:=2) (by decide +kernel)
theorem rows17 : Fast.Chunk cfg 17 1 :=
  Fast.Band.valid (r:=0) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

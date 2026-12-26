import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows103 : Fast.Chunk cfg 103 4 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)
theorem rows107 : Fast.Chunk cfg 107 4 :=
  Fast.Band.valid (r:=2) (k:=8) (s:=2) (by decide +kernel)
theorem rows111 : Fast.Chunk cfg 111 4 :=
  Fast.Band.valid (r:=2) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107

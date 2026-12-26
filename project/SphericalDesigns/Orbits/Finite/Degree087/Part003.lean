import SphericalDesigns.Orbits.Finite.Degree087.Inputs

namespace SphericalDesigns.Orbits.Degree087
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows79 : Fast.Chunk cfg 79 4 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=2) (by decide +kernel)
theorem rows83 : Fast.Chunk cfg 83 9 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)
theorem rows92 : Fast.Chunk cfg 92 9 :=
  Fast.Band.valid (r:=2) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree087

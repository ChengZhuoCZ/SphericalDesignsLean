import SphericalDesigns.Orbits.Finite.Degree087.Inputs

namespace SphericalDesigns.Orbits.Degree087
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows101 : Fast.Chunk cfg 101 9 :=
  Fast.Band.valid (r:=2) (k:=36) (s:=2) (by decide +kernel)
theorem rows110 : Fast.Chunk cfg 110 9 :=
  Fast.Band.valid (r:=2) (k:=54) (s:=2) (by decide +kernel)
theorem rows119 : Fast.Chunk cfg 119 9 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree087

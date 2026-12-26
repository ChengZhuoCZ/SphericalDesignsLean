import SphericalDesigns.Orbits.Finite.Degree087.Inputs

namespace SphericalDesigns.Orbits.Degree087
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows52 : Fast.Chunk cfg 52 9 :=
  Fast.Band.valid (r:=1) (k:=18) (s:=2) (by decide +kernel)
theorem rows61 : Fast.Chunk cfg 61 9 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=2) (by decide +kernel)
theorem rows70 : Fast.Chunk cfg 70 9 :=
  Fast.Band.valid (r:=1) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree087

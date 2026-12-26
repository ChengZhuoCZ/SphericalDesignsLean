import SphericalDesigns.Orbits.Finite.Degree087.Inputs

namespace SphericalDesigns.Orbits.Degree087
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows151 : Fast.Chunk cfg 151 9 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)
theorem rows160 : Fast.Chunk cfg 160 9 :=
  Fast.Band.valid (r:=4) (k:=18) (s:=2) (by decide +kernel)
theorem rows169 : Fast.Chunk cfg 169 9 :=
  Fast.Band.valid (r:=4) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree087

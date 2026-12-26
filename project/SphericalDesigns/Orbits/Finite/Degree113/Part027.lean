import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows242 : Fast.Chunk cfg 242 3 :=
  Fast.Band.valid (r:=4) (k:=66) (s:=2) (by decide +kernel)
theorem rows245 : Fast.Chunk cfg 245 3 :=
  Fast.Band.valid (r:=4) (k:=72) (s:=2) (by decide +kernel)
theorem rows248 : Fast.Chunk cfg 248 3 :=
  Fast.Band.valid (r:=4) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113

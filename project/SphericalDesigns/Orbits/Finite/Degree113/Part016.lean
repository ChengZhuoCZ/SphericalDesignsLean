import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows143 : Fast.Chunk cfg 143 3 :=
  Fast.Band.valid (r:=2) (k:=66) (s:=2) (by decide +kernel)
theorem rows146 : Fast.Chunk cfg 146 3 :=
  Fast.Band.valid (r:=2) (k:=72) (s:=2) (by decide +kernel)
theorem rows149 : Fast.Chunk cfg 149 3 :=
  Fast.Band.valid (r:=2) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113

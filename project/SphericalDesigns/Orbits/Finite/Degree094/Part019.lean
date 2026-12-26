import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows169 : Fast.Chunk cfg 169 3 :=
  Fast.Band.valid (r:=1) (k:=75) (s:=1) (by decide +kernel)
theorem rows172 : Fast.Chunk cfg 172 3 :=
  Fast.Band.valid (r:=1) (k:=78) (s:=1) (by decide +kernel)
theorem rows175 : Fast.Chunk cfg 175 3 :=
  Fast.Band.valid (r:=1) (k:=81) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094

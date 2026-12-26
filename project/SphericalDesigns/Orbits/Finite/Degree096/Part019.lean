import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows171 : Fast.Chunk cfg 171 3 :=
  Fast.Band.valid (r:=1) (k:=75) (s:=1) (by decide +kernel)
theorem rows174 : Fast.Chunk cfg 174 3 :=
  Fast.Band.valid (r:=1) (k:=78) (s:=1) (by decide +kernel)
theorem rows177 : Fast.Chunk cfg 177 3 :=
  Fast.Band.valid (r:=1) (k:=81) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096

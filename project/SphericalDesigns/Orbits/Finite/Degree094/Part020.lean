import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows178 : Fast.Chunk cfg 178 3 :=
  Fast.Band.valid (r:=1) (k:=84) (s:=1) (by decide +kernel)
theorem rows181 : Fast.Chunk cfg 181 3 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=1) (by decide +kernel)
theorem rows184 : Fast.Chunk cfg 184 3 :=
  Fast.Band.valid (r:=2) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094

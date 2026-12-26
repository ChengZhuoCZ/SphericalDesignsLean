import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows183 : Fast.Chunk cfg 183 1 :=
  Fast.Band.valid (r:=1) (k:=45) (s:=1) (by decide +kernel)
theorem rows184 : Fast.Chunk cfg 184 1 :=
  Fast.Band.valid (r:=1) (k:=46) (s:=1) (by decide +kernel)
theorem rows185 : Fast.Chunk cfg 185 1 :=
  Fast.Band.valid (r:=1) (k:=47) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138

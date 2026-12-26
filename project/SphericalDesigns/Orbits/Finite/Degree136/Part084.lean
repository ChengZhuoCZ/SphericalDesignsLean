import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows252 : Fast.Chunk cfg 252 1 :=
  Fast.Band.valid (r:=1) (k:=116) (s:=1) (by decide +kernel)
theorem rows253 : Fast.Chunk cfg 253 1 :=
  Fast.Band.valid (r:=1) (k:=117) (s:=1) (by decide +kernel)
theorem rows254 : Fast.Chunk cfg 254 1 :=
  Fast.Band.valid (r:=1) (k:=118) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

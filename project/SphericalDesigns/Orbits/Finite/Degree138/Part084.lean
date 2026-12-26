import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows252 : Fast.Chunk cfg 252 1 :=
  Fast.Band.valid (r:=1) (k:=114) (s:=1) (by decide +kernel)
theorem rows253 : Fast.Chunk cfg 253 1 :=
  Fast.Band.valid (r:=1) (k:=115) (s:=1) (by decide +kernel)
theorem rows254 : Fast.Chunk cfg 254 1 :=
  Fast.Band.valid (r:=1) (k:=116) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138

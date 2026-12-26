import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows185 : Fast.Chunk cfg 185 4 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=2) (by decide +kernel)
theorem rows189 : Fast.Chunk cfg 189 4 :=
  Fast.Band.valid (r:=3) (k:=56) (s:=2) (by decide +kernel)
theorem rows193 : Fast.Chunk cfg 193 4 :=
  Fast.Band.valid (r:=3) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115

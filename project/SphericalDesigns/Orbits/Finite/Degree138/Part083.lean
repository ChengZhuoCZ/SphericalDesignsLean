import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows249 : Fast.Chunk cfg 249 1 :=
  Fast.Band.valid (r:=1) (k:=111) (s:=1) (by decide +kernel)
theorem rows250 : Fast.Chunk cfg 250 1 :=
  Fast.Band.valid (r:=1) (k:=112) (s:=1) (by decide +kernel)
theorem rows251 : Fast.Chunk cfg 251 1 :=
  Fast.Band.valid (r:=1) (k:=113) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138

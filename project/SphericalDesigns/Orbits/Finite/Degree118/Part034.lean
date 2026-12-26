import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows204 : Fast.Chunk cfg 204 2 :=
  Fast.Band.valid (r:=1) (k:=86) (s:=1) (by decide +kernel)
theorem rows206 : Fast.Chunk cfg 206 2 :=
  Fast.Band.valid (r:=1) (k:=88) (s:=1) (by decide +kernel)
theorem rows208 : Fast.Chunk cfg 208 2 :=
  Fast.Band.valid (r:=1) (k:=90) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118

import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows192 : Fast.Chunk cfg 192 2 :=
  Fast.Band.valid (r:=1) (k:=84) (s:=1) (by decide +kernel)
theorem rows194 : Fast.Chunk cfg 194 2 :=
  Fast.Band.valid (r:=1) (k:=86) (s:=1) (by decide +kernel)
theorem rows196 : Fast.Chunk cfg 196 2 :=
  Fast.Band.valid (r:=1) (k:=88) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108

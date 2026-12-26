import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows252 : Fast.Chunk cfg 252 1 :=
  Fast.Band.valid (r:=3) (k:=86) (s:=2) (by decide +kernel)
theorem rows253 : Fast.Chunk cfg 253 1 :=
  Fast.Band.valid (r:=3) (k:=88) (s:=2) (by decide +kernel)
theorem rows254 : Fast.Chunk cfg 254 1 :=
  Fast.Band.valid (r:=3) (k:=90) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147

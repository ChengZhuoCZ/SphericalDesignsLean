import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows237 : Fast.Chunk cfg 237 2 :=
  Fast.Band.valid (r:=4) (k:=76) (s:=2) (by decide +kernel)
theorem rows239 : Fast.Chunk cfg 239 2 :=
  Fast.Band.valid (r:=4) (k:=80) (s:=2) (by decide +kernel)
theorem rows241 : Fast.Chunk cfg 241 2 :=
  Fast.Band.valid (r:=4) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

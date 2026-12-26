import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows90 : Fast.Chunk cfg 90 2 :=
  Fast.Band.valid (r:=1) (k:=76) (s:=2) (by decide +kernel)
theorem rows92 : Fast.Chunk cfg 92 2 :=
  Fast.Band.valid (r:=1) (k:=80) (s:=2) (by decide +kernel)
theorem rows94 : Fast.Chunk cfg 94 2 :=
  Fast.Band.valid (r:=1) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

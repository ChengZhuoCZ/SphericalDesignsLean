import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows66 : Fast.Chunk cfg 66 2 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=2) (by decide +kernel)
theorem rows68 : Fast.Chunk cfg 68 2 :=
  Fast.Band.valid (r:=1) (k:=32) (s:=2) (by decide +kernel)
theorem rows70 : Fast.Chunk cfg 70 2 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

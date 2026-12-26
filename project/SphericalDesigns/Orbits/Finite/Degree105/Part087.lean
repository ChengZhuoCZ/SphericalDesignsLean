import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows511 : Fast.Chunk cfg 511 2 :=
  Fast.Band.valid (r:=12) (k:=16) (s:=2) (by decide +kernel)
theorem rows513 : Fast.Chunk cfg 513 2 :=
  Fast.Band.valid (r:=12) (k:=20) (s:=2) (by decide +kernel)
theorem rows515 : Fast.Chunk cfg 515 2 :=
  Fast.Band.valid (r:=12) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

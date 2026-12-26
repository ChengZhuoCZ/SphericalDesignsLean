import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows615 : Fast.Chunk cfg 615 2 :=
  Fast.Band.valid (r:=16) (k:=16) (s:=2) (by decide +kernel)
theorem rows617 : Fast.Chunk cfg 617 2 :=
  Fast.Band.valid (r:=16) (k:=20) (s:=2) (by decide +kernel)
theorem rows619 : Fast.Chunk cfg 619 2 :=
  Fast.Band.valid (r:=16) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

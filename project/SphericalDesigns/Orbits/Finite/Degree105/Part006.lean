import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows36 : Fast.Chunk cfg 36 2 :=
  Fast.Band.valid (r:=0) (k:=74) (s:=2) (by decide +kernel)
theorem rows38 : Fast.Chunk cfg 38 2 :=
  Fast.Band.valid (r:=0) (k:=78) (s:=2) (by decide +kernel)
theorem rows40 : Fast.Chunk cfg 40 2 :=
  Fast.Band.valid (r:=0) (k:=82) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

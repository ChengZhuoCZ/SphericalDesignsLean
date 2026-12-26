import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows105 : Fast.Chunk cfg 105 1 :=
  Fast.Band.valid (r:=1) (k:=74) (s:=2) (by decide +kernel)
theorem rows106 : Fast.Chunk cfg 106 1 :=
  Fast.Band.valid (r:=1) (k:=76) (s:=2) (by decide +kernel)
theorem rows107 : Fast.Chunk cfg 107 1 :=
  Fast.Band.valid (r:=1) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137

import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows105 : Fast.Chunk cfg 105 1 :=
  Fast.Band.valid (r:=1) (k:=70) (s:=2) (by decide +kernel)
theorem rows106 : Fast.Chunk cfg 106 1 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=2) (by decide +kernel)
theorem rows107 : Fast.Chunk cfg 107 1 :=
  Fast.Band.valid (r:=1) (k:=74) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141

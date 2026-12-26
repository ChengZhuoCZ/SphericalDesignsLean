import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows105 : Fast.Chunk cfg 105 1 :=
  Fast.Band.valid (r:=1) (k:=94) (s:=2) (by decide +kernel)
theorem rows106 : Fast.Chunk cfg 106 1 :=
  Fast.Band.valid (r:=1) (k:=96) (s:=2) (by decide +kernel)
theorem rows107 : Fast.Chunk cfg 107 1 :=
  Fast.Band.valid (r:=1) (k:=98) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

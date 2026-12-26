import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows676 : Fast.Chunk cfg 676 2 :=
  Fast.Band.valid (r:=18) (k:=4) (s:=2) (by decide +kernel)
theorem rows678 : Fast.Chunk cfg 678 2 :=
  Fast.Band.valid (r:=18) (k:=8) (s:=2) (by decide +kernel)
theorem rows680 : Fast.Chunk cfg 680 2 :=
  Fast.Band.valid (r:=18) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125

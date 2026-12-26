import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows653 : Fast.Chunk cfg 653 2 :=
  Fast.Band.valid (r:=16) (k:=12) (s:=2) (by decide +kernel)
theorem rows655 : Fast.Chunk cfg 655 2 :=
  Fast.Band.valid (r:=16) (k:=16) (s:=2) (by decide +kernel)
theorem rows657 : Fast.Chunk cfg 657 2 :=
  Fast.Band.valid (r:=16) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125

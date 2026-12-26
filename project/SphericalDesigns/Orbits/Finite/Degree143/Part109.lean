import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows653 : Fast.Chunk cfg 653 2 :=
  Fast.Band.valid (r:=14) (k:=20) (s:=2) (by decide +kernel)
theorem rows655 : Fast.Chunk cfg 655 2 :=
  Fast.Band.valid (r:=14) (k:=24) (s:=2) (by decide +kernel)
theorem rows657 : Fast.Chunk cfg 657 2 :=
  Fast.Band.valid (r:=14) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143

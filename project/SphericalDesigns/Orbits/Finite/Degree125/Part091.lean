import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows541 : Fast.Chunk cfg 541 2 :=
  Fast.Band.valid (r:=11) (k:=28) (s:=2) (by decide +kernel)
theorem rows543 : Fast.Chunk cfg 543 2 :=
  Fast.Band.valid (r:=11) (k:=32) (s:=2) (by decide +kernel)
theorem rows545 : Fast.Chunk cfg 545 2 :=
  Fast.Band.valid (r:=11) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125

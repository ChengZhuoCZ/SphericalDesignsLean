import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows541 : Fast.Chunk cfg 541 2 :=
  Fast.Band.valid (r:=6) (k:=26) (s:=1) (by decide +kernel)
theorem rows543 : Fast.Chunk cfg 543 2 :=
  Fast.Band.valid (r:=6) (k:=28) (s:=1) (by decide +kernel)
theorem rows545 : Fast.Chunk cfg 545 2 :=
  Fast.Band.valid (r:=6) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110

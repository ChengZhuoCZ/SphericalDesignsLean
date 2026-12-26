import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows539 : Fast.Chunk cfg 539 2 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=2) (by decide +kernel)
theorem rows541 : Fast.Chunk cfg 541 2 :=
  Fast.Band.valid (r:=10) (k:=4) (s:=2) (by decide +kernel)
theorem rows543 : Fast.Chunk cfg 543 2 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143

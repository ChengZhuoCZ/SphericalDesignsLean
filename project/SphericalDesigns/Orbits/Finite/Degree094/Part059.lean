import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows523 : Fast.Chunk cfg 523 3 :=
  Fast.Band.valid (r:=7) (k:=27) (s:=1) (by decide +kernel)
theorem rows526 : Fast.Chunk cfg 526 3 :=
  Fast.Band.valid (r:=7) (k:=30) (s:=1) (by decide +kernel)
theorem rows529 : Fast.Chunk cfg 529 3 :=
  Fast.Band.valid (r:=7) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094

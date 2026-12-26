import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows523 : Fast.Chunk cfg 523 3 :=
  Fast.Band.valid (r:=7) (k:=27) (s:=1) (by decide +kernel)
theorem rows526 : Fast.Chunk cfg 526 1 :=
  Fast.Band.valid (r:=7) (k:=30) (s:=1) (by decide +kernel)
theorem rows527 : Fast.Chunk cfg 527 3 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100

import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows523 : Fast.Chunk cfg 523 3 :=
  Fast.Band.valid (r:=16) (k:=24) (s:=2) (by decide +kernel)
theorem rows526 : Fast.Chunk cfg 526 3 :=
  Fast.Band.valid (r:=17) (k:=0) (s:=2) (by decide +kernel)
theorem rows529 : Fast.Chunk cfg 529 3 :=
  Fast.Band.valid (r:=17) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093

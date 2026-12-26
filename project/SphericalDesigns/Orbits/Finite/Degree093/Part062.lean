import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows539 : Fast.Chunk cfg 539 3 :=
  Fast.Band.valid (r:=18) (k:=0) (s:=2) (by decide +kernel)
theorem rows542 : Fast.Chunk cfg 542 3 :=
  Fast.Band.valid (r:=18) (k:=6) (s:=2) (by decide +kernel)
theorem rows545 : Fast.Chunk cfg 545 3 :=
  Fast.Band.valid (r:=18) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093

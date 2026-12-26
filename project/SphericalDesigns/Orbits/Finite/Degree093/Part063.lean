import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows548 : Fast.Chunk cfg 548 2 :=
  Fast.Band.valid (r:=18) (k:=18) (s:=2) (by decide +kernel)
theorem rows550 : Fast.Chunk cfg 550 3 :=
  Fast.Band.valid (r:=19) (k:=0) (s:=2) (by decide +kernel)
theorem rows553 : Fast.Chunk cfg 553 3 :=
  Fast.Band.valid (r:=19) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093

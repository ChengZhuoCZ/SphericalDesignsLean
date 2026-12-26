import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows666 : Fast.Chunk cfg 666 1 :=
  Fast.Band.valid (r:=5) (k:=22) (s:=1) (by decide +kernel)
theorem rows667 : Fast.Chunk cfg 667 1 :=
  Fast.Band.valid (r:=5) (k:=23) (s:=1) (by decide +kernel)
theorem rows668 : Fast.Chunk cfg 668 1 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148

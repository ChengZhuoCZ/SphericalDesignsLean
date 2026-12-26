import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows563 : Fast.Chunk cfg 563 2 :=
  Fast.Band.valid (r:=10) (k:=48) (s:=2) (by decide +kernel)
theorem rows565 : Fast.Chunk cfg 565 2 :=
  Fast.Band.valid (r:=10) (k:=52) (s:=2) (by decide +kernel)
theorem rows567 : Fast.Chunk cfg 567 2 :=
  Fast.Band.valid (r:=10) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143

import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows625 : Fast.Chunk cfg 625 2 :=
  Fast.Band.valid (r:=6) (k:=50) (s:=1) (by decide +kernel)
theorem rows627 : Fast.Chunk cfg 627 2 :=
  Fast.Band.valid (r:=6) (k:=52) (s:=1) (by decide +kernel)
theorem rows629 : Fast.Chunk cfg 629 2 :=
  Fast.Band.valid (r:=6) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120

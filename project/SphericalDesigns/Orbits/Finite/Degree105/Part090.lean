import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows529 : Fast.Chunk cfg 529 2 :=
  Fast.Band.valid (r:=12) (k:=52) (s:=2) (by decide +kernel)
theorem rows531 : Fast.Chunk cfg 531 1 :=
  Fast.Band.valid (r:=12) (k:=56) (s:=2) (by decide +kernel)
theorem rows532 : Fast.Chunk cfg 532 2 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

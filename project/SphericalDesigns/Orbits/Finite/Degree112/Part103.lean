import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows613 : Fast.Chunk cfg 613 2 :=
  Fast.Band.valid (r:=6) (k:=56) (s:=1) (by decide +kernel)
theorem rows615 : Fast.Chunk cfg 615 2 :=
  Fast.Band.valid (r:=6) (k:=58) (s:=1) (by decide +kernel)
theorem rows617 : Fast.Chunk cfg 617 2 :=
  Fast.Band.valid (r:=6) (k:=60) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112

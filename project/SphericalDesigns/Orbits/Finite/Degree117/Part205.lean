import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows615 : Fast.Chunk cfg 615 1 :=
  Fast.Band.valid (r:=13) (k:=10) (s:=2) (by decide +kernel)
theorem rows616 : Fast.Chunk cfg 616 1 :=
  Fast.Band.valid (r:=13) (k:=12) (s:=2) (by decide +kernel)
theorem rows617 : Fast.Chunk cfg 617 1 :=
  Fast.Band.valid (r:=13) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

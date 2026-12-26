import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows615 : Fast.Chunk cfg 615 1 :=
  Fast.Band.valid (r:=4) (k:=80) (s:=1) (by decide +kernel)
theorem rows616 : Fast.Chunk cfg 616 1 :=
  Fast.Band.valid (r:=4) (k:=81) (s:=1) (by decide +kernel)
theorem rows617 : Fast.Chunk cfg 617 1 :=
  Fast.Band.valid (r:=4) (k:=82) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148

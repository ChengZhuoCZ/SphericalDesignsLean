import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows615 : Fast.Chunk cfg 615 1 :=
  Fast.Band.valid (r:=5) (k:=21) (s:=1) (by decide +kernel)
theorem rows616 : Fast.Chunk cfg 616 1 :=
  Fast.Band.valid (r:=5) (k:=22) (s:=1) (by decide +kernel)
theorem rows617 : Fast.Chunk cfg 617 1 :=
  Fast.Band.valid (r:=5) (k:=23) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138

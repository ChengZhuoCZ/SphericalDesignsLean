import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows615 : Fast.Chunk cfg 615 1 :=
  Fast.Band.valid (r:=12) (k:=32) (s:=2) (by decide +kernel)
theorem rows616 : Fast.Chunk cfg 616 1 :=
  Fast.Band.valid (r:=12) (k:=34) (s:=2) (by decide +kernel)
theorem rows617 : Fast.Chunk cfg 617 1 :=
  Fast.Band.valid (r:=12) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

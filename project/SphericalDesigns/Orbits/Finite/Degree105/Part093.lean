import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows546 : Fast.Chunk cfg 546 2 :=
  Fast.Band.valid (r:=13) (k:=28) (s:=2) (by decide +kernel)
theorem rows548 : Fast.Chunk cfg 548 2 :=
  Fast.Band.valid (r:=13) (k:=32) (s:=2) (by decide +kernel)
theorem rows550 : Fast.Chunk cfg 550 2 :=
  Fast.Band.valid (r:=13) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

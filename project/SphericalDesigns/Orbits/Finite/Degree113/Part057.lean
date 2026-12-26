import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows512 : Fast.Chunk cfg 512 3 :=
  Fast.Band.valid (r:=13) (k:=12) (s:=2) (by decide +kernel)
theorem rows515 : Fast.Chunk cfg 515 3 :=
  Fast.Band.valid (r:=13) (k:=18) (s:=2) (by decide +kernel)
theorem rows518 : Fast.Chunk cfg 518 3 :=
  Fast.Band.valid (r:=13) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113

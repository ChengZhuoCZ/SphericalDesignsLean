import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows984 : Fast.Chunk cfg 984 1 :=
  Fast.Band.valid (r:=11) (k:=28) (s:=1) (by decide +kernel)
theorem rows985 : Fast.Chunk cfg 985 1 :=
  Fast.Band.valid (r:=11) (k:=29) (s:=1) (by decide +kernel)
theorem rows986 : Fast.Chunk cfg 986 1 :=
  Fast.Band.valid (r:=11) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126

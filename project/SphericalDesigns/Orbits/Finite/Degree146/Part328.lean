import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows984 : Fast.Chunk cfg 984 1 :=
  Fast.Band.valid (r:=8) (k:=33) (s:=1) (by decide +kernel)
theorem rows985 : Fast.Chunk cfg 985 1 :=
  Fast.Band.valid (r:=8) (k:=34) (s:=1) (by decide +kernel)
theorem rows986 : Fast.Chunk cfg 986 1 :=
  Fast.Band.valid (r:=8) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

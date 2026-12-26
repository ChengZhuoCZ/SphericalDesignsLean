import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows963 : Fast.Chunk cfg 963 1 :=
  Fast.Band.valid (r:=10) (k:=24) (s:=1) (by decide +kernel)
theorem rows964 : Fast.Chunk cfg 964 1 :=
  Fast.Band.valid (r:=10) (k:=25) (s:=1) (by decide +kernel)
theorem rows965 : Fast.Chunk cfg 965 1 :=
  Fast.Band.valid (r:=10) (k:=26) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138

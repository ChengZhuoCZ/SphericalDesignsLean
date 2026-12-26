import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows220 : Fast.Chunk cfg 220 3 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=2) (by decide +kernel)
theorem rows223 : Fast.Chunk cfg 223 3 :=
  Fast.Band.valid (r:=5) (k:=18) (s:=2) (by decide +kernel)
theorem rows226 : Fast.Chunk cfg 226 3 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093

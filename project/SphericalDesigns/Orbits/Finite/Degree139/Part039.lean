import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows232 : Fast.Chunk cfg 232 2 :=
  Fast.Band.valid (r:=3) (k:=76) (s:=2) (by decide +kernel)
theorem rows234 : Fast.Chunk cfg 234 2 :=
  Fast.Band.valid (r:=3) (k:=80) (s:=2) (by decide +kernel)
theorem rows236 : Fast.Chunk cfg 236 2 :=
  Fast.Band.valid (r:=3) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

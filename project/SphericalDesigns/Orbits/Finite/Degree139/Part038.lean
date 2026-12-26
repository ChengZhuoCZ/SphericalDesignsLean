import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows226 : Fast.Chunk cfg 226 2 :=
  Fast.Band.valid (r:=3) (k:=64) (s:=2) (by decide +kernel)
theorem rows228 : Fast.Chunk cfg 228 2 :=
  Fast.Band.valid (r:=3) (k:=68) (s:=2) (by decide +kernel)
theorem rows230 : Fast.Chunk cfg 230 2 :=
  Fast.Band.valid (r:=3) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows279 : Fast.Chunk cfg 279 2 :=
  Fast.Band.valid (r:=4) (k:=60) (s:=2) (by decide +kernel)
theorem rows281 : Fast.Chunk cfg 281 2 :=
  Fast.Band.valid (r:=4) (k:=64) (s:=2) (by decide +kernel)
theorem rows283 : Fast.Chunk cfg 283 2 :=
  Fast.Band.valid (r:=4) (k:=68) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

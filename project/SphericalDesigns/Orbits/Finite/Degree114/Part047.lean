import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows281 : Fast.Chunk cfg 281 2 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=1) (by decide +kernel)
theorem rows283 : Fast.Chunk cfg 283 2 :=
  Fast.Band.valid (r:=2) (k:=62) (s:=1) (by decide +kernel)
theorem rows285 : Fast.Chunk cfg 285 2 :=
  Fast.Band.valid (r:=2) (k:=64) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114

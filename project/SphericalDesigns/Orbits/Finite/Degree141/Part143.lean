import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows429 : Fast.Chunk cfg 429 1 :=
  Fast.Band.valid (r:=6) (k:=68) (s:=2) (by decide +kernel)
theorem rows430 : Fast.Chunk cfg 430 1 :=
  Fast.Band.valid (r:=6) (k:=70) (s:=2) (by decide +kernel)
theorem rows431 : Fast.Chunk cfg 431 1 :=
  Fast.Band.valid (r:=6) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141

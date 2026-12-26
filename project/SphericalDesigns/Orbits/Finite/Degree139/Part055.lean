import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows327 : Fast.Chunk cfg 327 2 :=
  Fast.Band.valid (r:=5) (k:=56) (s:=2) (by decide +kernel)
theorem rows329 : Fast.Chunk cfg 329 2 :=
  Fast.Band.valid (r:=5) (k:=60) (s:=2) (by decide +kernel)
theorem rows331 : Fast.Chunk cfg 331 2 :=
  Fast.Band.valid (r:=5) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

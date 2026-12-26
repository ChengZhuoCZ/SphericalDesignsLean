import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows24 : Fast.Chunk cfg 24 2 :=
  Fast.Band.valid (r:=0) (k:=50) (s:=2) (by decide +kernel)
theorem rows26 : Fast.Chunk cfg 26 2 :=
  Fast.Band.valid (r:=0) (k:=54) (s:=2) (by decide +kernel)
theorem rows28 : Fast.Chunk cfg 28 2 :=
  Fast.Band.valid (r:=0) (k:=58) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

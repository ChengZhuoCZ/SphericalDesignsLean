import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows321 : Fast.Chunk cfg 321 2 :=
  Fast.Band.valid (r:=5) (k:=44) (s:=2) (by decide +kernel)
theorem rows323 : Fast.Chunk cfg 323 2 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=2) (by decide +kernel)
theorem rows325 : Fast.Chunk cfg 325 2 :=
  Fast.Band.valid (r:=5) (k:=52) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

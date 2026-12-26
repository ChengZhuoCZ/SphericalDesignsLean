import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows214 : Fast.Chunk cfg 214 2 :=
  Fast.Band.valid (r:=3) (k:=40) (s:=2) (by decide +kernel)
theorem rows216 : Fast.Chunk cfg 216 2 :=
  Fast.Band.valid (r:=3) (k:=44) (s:=2) (by decide +kernel)
theorem rows218 : Fast.Chunk cfg 218 2 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

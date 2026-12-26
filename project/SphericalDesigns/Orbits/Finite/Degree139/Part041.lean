import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows244 : Fast.Chunk cfg 244 2 :=
  Fast.Band.valid (r:=3) (k:=100) (s:=2) (by decide +kernel)
theorem rows246 : Fast.Chunk cfg 246 2 :=
  Fast.Band.valid (r:=3) (k:=104) (s:=2) (by decide +kernel)
theorem rows248 : Fast.Chunk cfg 248 1 :=
  Fast.Band.valid (r:=3) (k:=108) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows184 : Fast.Chunk cfg 184 2 :=
  Fast.Band.valid (r:=2) (k:=100) (s:=2) (by decide +kernel)
theorem rows186 : Fast.Chunk cfg 186 2 :=
  Fast.Band.valid (r:=2) (k:=104) (s:=2) (by decide +kernel)
theorem rows188 : Fast.Chunk cfg 188 2 :=
  Fast.Band.valid (r:=2) (k:=108) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

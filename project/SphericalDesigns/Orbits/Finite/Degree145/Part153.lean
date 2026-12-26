import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows459 : Fast.Chunk cfg 459 1 :=
  Fast.Band.valid (r:=6) (k:=104) (s:=2) (by decide +kernel)
theorem rows460 : Fast.Chunk cfg 460 1 :=
  Fast.Band.valid (r:=6) (k:=106) (s:=2) (by decide +kernel)
theorem rows461 : Fast.Chunk cfg 461 1 :=
  Fast.Band.valid (r:=6) (k:=108) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

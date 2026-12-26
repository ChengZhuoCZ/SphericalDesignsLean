import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows317 : Fast.Chunk cfg 317 2 :=
  Fast.Band.valid (r:=4) (k:=96) (s:=2) (by decide +kernel)
theorem rows319 : Fast.Chunk cfg 319 2 :=
  Fast.Band.valid (r:=4) (k:=100) (s:=2) (by decide +kernel)
theorem rows321 : Fast.Chunk cfg 321 2 :=
  Fast.Band.valid (r:=4) (k:=104) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149

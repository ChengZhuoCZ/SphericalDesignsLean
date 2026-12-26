import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows579 : Fast.Chunk cfg 579 1 :=
  Fast.Band.valid (r:=8) (k:=104) (s:=2) (by decide +kernel)
theorem rows580 : Fast.Chunk cfg 580 1 :=
  Fast.Band.valid (r:=8) (k:=106) (s:=2) (by decide +kernel)
theorem rows581 : Fast.Chunk cfg 581 1 :=
  Fast.Band.valid (r:=8) (k:=108) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

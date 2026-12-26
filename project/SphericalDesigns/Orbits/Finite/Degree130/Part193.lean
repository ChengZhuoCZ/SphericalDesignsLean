import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows579 : Fast.Chunk cfg 579 1 :=
  Fast.Band.valid (r:=5) (k:=25) (s:=1) (by decide +kernel)
theorem rows580 : Fast.Chunk cfg 580 1 :=
  Fast.Band.valid (r:=5) (k:=26) (s:=1) (by decide +kernel)
theorem rows581 : Fast.Chunk cfg 581 1 :=
  Fast.Band.valid (r:=5) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130

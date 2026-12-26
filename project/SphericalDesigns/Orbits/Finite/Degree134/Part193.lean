import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows579 : Fast.Chunk cfg 579 1 :=
  Fast.Band.valid (r:=4) (k:=88) (s:=1) (by decide +kernel)
theorem rows580 : Fast.Chunk cfg 580 1 :=
  Fast.Band.valid (r:=4) (k:=89) (s:=1) (by decide +kernel)
theorem rows581 : Fast.Chunk cfg 581 1 :=
  Fast.Band.valid (r:=4) (k:=90) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134

import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows550 : Fast.Chunk cfg 550 3 :=
  Fast.Band.valid (r:=8) (k:=15) (s:=1) (by decide +kernel)
theorem rows553 : Fast.Chunk cfg 553 3 :=
  Fast.Band.valid (r:=8) (k:=18) (s:=1) (by decide +kernel)
theorem rows556 : Fast.Chunk cfg 556 3 :=
  Fast.Band.valid (r:=8) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094

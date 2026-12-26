import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows577 : Fast.Chunk cfg 577 2 :=
  Fast.Band.valid (r:=6) (k:=14) (s:=1) (by decide +kernel)
theorem rows579 : Fast.Chunk cfg 579 2 :=
  Fast.Band.valid (r:=6) (k:=16) (s:=1) (by decide +kernel)
theorem rows581 : Fast.Chunk cfg 581 2 :=
  Fast.Band.valid (r:=6) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118

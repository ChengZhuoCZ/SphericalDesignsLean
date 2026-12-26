import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows577 : Fast.Chunk cfg 577 2 :=
  Fast.Band.valid (r:=12) (k:=40) (s:=2) (by decide +kernel)
theorem rows579 : Fast.Chunk cfg 579 2 :=
  Fast.Band.valid (r:=12) (k:=44) (s:=2) (by decide +kernel)
theorem rows581 : Fast.Chunk cfg 581 2 :=
  Fast.Band.valid (r:=12) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125

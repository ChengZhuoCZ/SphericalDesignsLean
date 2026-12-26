import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows575 : Fast.Chunk cfg 575 2 :=
  Fast.Band.valid (r:=14) (k:=32) (s:=2) (by decide +kernel)
theorem rows577 : Fast.Chunk cfg 577 2 :=
  Fast.Band.valid (r:=14) (k:=36) (s:=2) (by decide +kernel)
theorem rows579 : Fast.Chunk cfg 579 2 :=
  Fast.Band.valid (r:=14) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

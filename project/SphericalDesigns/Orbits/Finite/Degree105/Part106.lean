import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows621 : Fast.Chunk cfg 621 2 :=
  Fast.Band.valid (r:=16) (k:=28) (s:=2) (by decide +kernel)
theorem rows623 : Fast.Chunk cfg 623 2 :=
  Fast.Band.valid (r:=16) (k:=32) (s:=2) (by decide +kernel)
theorem rows625 : Fast.Chunk cfg 625 2 :=
  Fast.Band.valid (r:=16) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

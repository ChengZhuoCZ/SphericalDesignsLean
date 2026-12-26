import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows636 : Fast.Chunk cfg 636 1 :=
  Fast.Band.valid (r:=12) (k:=26) (s:=2) (by decide +kernel)
theorem rows637 : Fast.Chunk cfg 637 1 :=
  Fast.Band.valid (r:=12) (k:=28) (s:=2) (by decide +kernel)
theorem rows638 : Fast.Chunk cfg 638 1 :=
  Fast.Band.valid (r:=12) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147

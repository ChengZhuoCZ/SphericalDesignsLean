import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows636 : Fast.Chunk cfg 636 1 :=
  Fast.Band.valid (r:=13) (k:=52) (s:=2) (by decide +kernel)
theorem rows637 : Fast.Chunk cfg 637 1 :=
  Fast.Band.valid (r:=13) (k:=54) (s:=2) (by decide +kernel)
theorem rows638 : Fast.Chunk cfg 638 1 :=
  Fast.Band.valid (r:=13) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

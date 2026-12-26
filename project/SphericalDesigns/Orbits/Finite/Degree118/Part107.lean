import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows636 : Fast.Chunk cfg 636 2 :=
  Fast.Band.valid (r:=7) (k:=14) (s:=1) (by decide +kernel)
theorem rows638 : Fast.Chunk cfg 638 2 :=
  Fast.Band.valid (r:=7) (k:=16) (s:=1) (by decide +kernel)
theorem rows640 : Fast.Chunk cfg 640 2 :=
  Fast.Band.valid (r:=7) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118

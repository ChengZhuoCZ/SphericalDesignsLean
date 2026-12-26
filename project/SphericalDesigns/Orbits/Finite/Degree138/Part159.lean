import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows477 : Fast.Chunk cfg 477 1 :=
  Fast.Band.valid (r:=3) (k:=91) (s:=1) (by decide +kernel)
theorem rows478 : Fast.Chunk cfg 478 1 :=
  Fast.Band.valid (r:=3) (k:=92) (s:=1) (by decide +kernel)
theorem rows479 : Fast.Chunk cfg 479 1 :=
  Fast.Band.valid (r:=3) (k:=93) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138

import SphericalDesigns.Orbits.Finite.Degree107.Inputs

namespace SphericalDesigns.Orbits.Degree107
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows353 : Fast.Chunk cfg 353 4 :=
  Fast.Band.valid (r:=9) (k:=24) (s:=2) (by decide +kernel)
theorem rows357 : Fast.Chunk cfg 357 2 :=
  Fast.Band.valid (r:=9) (k:=32) (s:=2) (by decide +kernel)
theorem rows359 : Fast.Chunk cfg 359 4 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree107

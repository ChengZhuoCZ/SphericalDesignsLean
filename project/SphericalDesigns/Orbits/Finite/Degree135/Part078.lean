import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows467 : Fast.Chunk cfg 467 2 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)
theorem rows469 : Fast.Chunk cfg 469 2 :=
  Fast.Band.valid (r:=9) (k:=4) (s:=2) (by decide +kernel)
theorem rows471 : Fast.Chunk cfg 471 2 :=
  Fast.Band.valid (r:=9) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135

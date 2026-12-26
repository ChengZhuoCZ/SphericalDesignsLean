import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows467 : Fast.Chunk cfg 467 2 :=
  Fast.Band.valid (r:=10) (k:=16) (s:=2) (by decide +kernel)
theorem rows469 : Fast.Chunk cfg 469 2 :=
  Fast.Band.valid (r:=10) (k:=20) (s:=2) (by decide +kernel)
theorem rows471 : Fast.Chunk cfg 471 2 :=
  Fast.Band.valid (r:=10) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127

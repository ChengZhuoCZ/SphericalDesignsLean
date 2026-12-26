import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows485 : Fast.Chunk cfg 485 2 :=
  Fast.Band.valid (r:=11) (k:=4) (s:=2) (by decide +kernel)
theorem rows487 : Fast.Chunk cfg 487 2 :=
  Fast.Band.valid (r:=11) (k:=8) (s:=2) (by decide +kernel)
theorem rows489 : Fast.Chunk cfg 489 2 :=
  Fast.Band.valid (r:=11) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127

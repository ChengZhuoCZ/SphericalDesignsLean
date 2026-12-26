import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows521 : Fast.Chunk cfg 521 2 :=
  Fast.Band.valid (r:=13) (k:=4) (s:=2) (by decide +kernel)
theorem rows523 : Fast.Chunk cfg 523 2 :=
  Fast.Band.valid (r:=13) (k:=8) (s:=2) (by decide +kernel)
theorem rows525 : Fast.Chunk cfg 525 2 :=
  Fast.Band.valid (r:=13) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127

import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows479 : Fast.Chunk cfg 479 2 :=
  Fast.Band.valid (r:=10) (k:=40) (s:=2) (by decide +kernel)
theorem rows481 : Fast.Chunk cfg 481 2 :=
  Fast.Band.valid (r:=10) (k:=44) (s:=2) (by decide +kernel)
theorem rows483 : Fast.Chunk cfg 483 2 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127

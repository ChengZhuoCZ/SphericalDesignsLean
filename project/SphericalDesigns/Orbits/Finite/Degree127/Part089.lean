import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows533 : Fast.Chunk cfg 533 2 :=
  Fast.Band.valid (r:=14) (k:=4) (s:=2) (by decide +kernel)
theorem rows535 : Fast.Chunk cfg 535 2 :=
  Fast.Band.valid (r:=14) (k:=8) (s:=2) (by decide +kernel)
theorem rows537 : Fast.Chunk cfg 537 2 :=
  Fast.Band.valid (r:=14) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127

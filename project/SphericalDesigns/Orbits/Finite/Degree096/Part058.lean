import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows516 : Fast.Chunk cfg 516 3 :=
  Fast.Band.valid (r:=7) (k:=6) (s:=1) (by decide +kernel)
theorem rows519 : Fast.Chunk cfg 519 3 :=
  Fast.Band.valid (r:=7) (k:=9) (s:=1) (by decide +kernel)
theorem rows522 : Fast.Chunk cfg 522 3 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096

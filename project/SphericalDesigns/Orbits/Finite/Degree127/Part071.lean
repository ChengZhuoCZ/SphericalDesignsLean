import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows425 : Fast.Chunk cfg 425 2 :=
  Fast.Band.valid (r:=8) (k:=52) (s:=2) (by decide +kernel)
theorem rows427 : Fast.Chunk cfg 427 2 :=
  Fast.Band.valid (r:=8) (k:=56) (s:=2) (by decide +kernel)
theorem rows429 : Fast.Chunk cfg 429 2 :=
  Fast.Band.valid (r:=8) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127

import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows464 : Fast.Chunk cfg 464 3 :=
  Fast.Band.valid (r:=6) (k:=3) (s:=1) (by decide +kernel)
theorem rows467 : Fast.Chunk cfg 467 3 :=
  Fast.Band.valid (r:=6) (k:=6) (s:=1) (by decide +kernel)
theorem rows470 : Fast.Chunk cfg 470 3 :=
  Fast.Band.valid (r:=6) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096

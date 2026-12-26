import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows540 : Fast.Chunk cfg 540 3 :=
  Fast.Band.valid (r:=8) (k:=21) (s:=1) (by decide +kernel)
theorem rows543 : Fast.Chunk cfg 543 3 :=
  Fast.Band.valid (r:=8) (k:=24) (s:=1) (by decide +kernel)
theorem rows546 : Fast.Chunk cfg 546 2 :=
  Fast.Band.valid (r:=8) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092

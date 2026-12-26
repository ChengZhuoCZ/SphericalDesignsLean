import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows587 : Fast.Chunk cfg 587 1 :=
  Fast.Band.valid (r:=18) (k:=24) (s:=2) (by decide +kernel)
theorem rows588 : Fast.Chunk cfg 588 3 :=
  Fast.Band.valid (r:=19) (k:=0) (s:=2) (by decide +kernel)
theorem rows591 : Fast.Chunk cfg 591 3 :=
  Fast.Band.valid (r:=19) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097

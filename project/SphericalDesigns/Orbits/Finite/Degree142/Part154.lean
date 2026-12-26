import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows462 : Fast.Chunk cfg 462 1 :=
  Fast.Band.valid (r:=3) (k:=58) (s:=1) (by decide +kernel)
theorem rows463 : Fast.Chunk cfg 463 1 :=
  Fast.Band.valid (r:=3) (k:=59) (s:=1) (by decide +kernel)
theorem rows464 : Fast.Chunk cfg 464 1 :=
  Fast.Band.valid (r:=3) (k:=60) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

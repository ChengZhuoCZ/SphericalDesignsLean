import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows90 : Fast.Chunk cfg 90 2 :=
  Fast.Band.valid (r:=0) (k:=91) (s:=1) (by decide +kernel)
theorem rows92 : Fast.Chunk cfg 92 3 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=1) (by decide +kernel)
theorem rows95 : Fast.Chunk cfg 95 3 :=
  Fast.Band.valid (r:=1) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092

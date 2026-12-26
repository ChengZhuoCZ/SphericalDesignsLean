import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows780 : Fast.Chunk cfg 780 1 :=
  Fast.Band.valid (r:=6) (k:=79) (s:=1) (by decide +kernel)
theorem rows781 : Fast.Chunk cfg 781 1 :=
  Fast.Band.valid (r:=6) (k:=80) (s:=1) (by decide +kernel)
theorem rows782 : Fast.Chunk cfg 782 1 :=
  Fast.Band.valid (r:=6) (k:=81) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

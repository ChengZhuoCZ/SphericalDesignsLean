import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows732 : Fast.Chunk cfg 732 1 :=
  Fast.Band.valid (r:=7) (k:=26) (s:=1) (by decide +kernel)
theorem rows733 : Fast.Chunk cfg 733 1 :=
  Fast.Band.valid (r:=7) (k:=27) (s:=1) (by decide +kernel)
theorem rows734 : Fast.Chunk cfg 734 1 :=
  Fast.Band.valid (r:=7) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130

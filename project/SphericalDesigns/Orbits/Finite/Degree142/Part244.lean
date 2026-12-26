import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows732 : Fast.Chunk cfg 732 1 :=
  Fast.Band.valid (r:=5) (k:=98) (s:=1) (by decide +kernel)
theorem rows733 : Fast.Chunk cfg 733 1 :=
  Fast.Band.valid (r:=5) (k:=99) (s:=1) (by decide +kernel)
theorem rows734 : Fast.Chunk cfg 734 1 :=
  Fast.Band.valid (r:=5) (k:=100) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

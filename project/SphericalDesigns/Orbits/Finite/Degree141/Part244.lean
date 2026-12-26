import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows732 : Fast.Chunk cfg 732 1 :=
  Fast.Band.valid (r:=12) (k:=26) (s:=2) (by decide +kernel)
theorem rows733 : Fast.Chunk cfg 733 1 :=
  Fast.Band.valid (r:=12) (k:=28) (s:=2) (by decide +kernel)
theorem rows734 : Fast.Chunk cfg 734 1 :=
  Fast.Band.valid (r:=12) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141

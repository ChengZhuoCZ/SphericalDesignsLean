import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows858 : Fast.Chunk cfg 858 1 :=
  Fast.Band.valid (r:=16) (k:=54) (s:=2) (by decide +kernel)
theorem rows859 : Fast.Chunk cfg 859 1 :=
  Fast.Band.valid (r:=16) (k:=56) (s:=2) (by decide +kernel)
theorem rows860 : Fast.Chunk cfg 860 1 :=
  Fast.Band.valid (r:=16) (k:=58) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

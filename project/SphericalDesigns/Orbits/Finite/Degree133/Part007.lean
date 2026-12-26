import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows21 : Fast.Chunk cfg 21 1 :=
  Fast.Band.valid (r:=0) (k:=44) (s:=2) (by decide +kernel)
theorem rows22 : Fast.Chunk cfg 22 1 :=
  Fast.Band.valid (r:=0) (k:=46) (s:=2) (by decide +kernel)
theorem rows23 : Fast.Chunk cfg 23 1 :=
  Fast.Band.valid (r:=0) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

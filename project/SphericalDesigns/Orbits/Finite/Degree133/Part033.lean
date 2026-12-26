import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows99 : Fast.Chunk cfg 99 1 :=
  Fast.Band.valid (r:=1) (k:=66) (s:=2) (by decide +kernel)
theorem rows100 : Fast.Chunk cfg 100 1 :=
  Fast.Band.valid (r:=1) (k:=68) (s:=2) (by decide +kernel)
theorem rows101 : Fast.Chunk cfg 101 1 :=
  Fast.Band.valid (r:=1) (k:=70) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

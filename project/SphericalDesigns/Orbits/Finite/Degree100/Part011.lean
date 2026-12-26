import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows99 : Fast.Chunk cfg 99 1 :=
  Fast.Band.valid (r:=0) (k:=100) (s:=1) (by decide +kernel)
theorem rows100 : Fast.Chunk cfg 100 3 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=1) (by decide +kernel)
theorem rows103 : Fast.Chunk cfg 103 3 :=
  Fast.Band.valid (r:=1) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100

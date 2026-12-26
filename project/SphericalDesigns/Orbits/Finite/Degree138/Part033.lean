import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows99 : Fast.Chunk cfg 99 1 :=
  Fast.Band.valid (r:=0) (k:=100) (s:=1) (by decide +kernel)
theorem rows100 : Fast.Chunk cfg 100 1 :=
  Fast.Band.valid (r:=0) (k:=101) (s:=1) (by decide +kernel)
theorem rows101 : Fast.Chunk cfg 101 1 :=
  Fast.Band.valid (r:=0) (k:=102) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138

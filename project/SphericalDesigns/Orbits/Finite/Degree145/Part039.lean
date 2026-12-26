import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows117 : Fast.Chunk cfg 117 1 :=
  Fast.Band.valid (r:=1) (k:=90) (s:=2) (by decide +kernel)
theorem rows118 : Fast.Chunk cfg 118 1 :=
  Fast.Band.valid (r:=1) (k:=92) (s:=2) (by decide +kernel)
theorem rows119 : Fast.Chunk cfg 119 1 :=
  Fast.Band.valid (r:=1) (k:=94) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

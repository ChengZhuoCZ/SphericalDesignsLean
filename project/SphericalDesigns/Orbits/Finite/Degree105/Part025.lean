import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows149 : Fast.Chunk cfg 149 2 :=
  Fast.Band.valid (r:=2) (k:=92) (s:=2) (by decide +kernel)
theorem rows151 : Fast.Chunk cfg 151 1 :=
  Fast.Band.valid (r:=2) (k:=96) (s:=2) (by decide +kernel)
theorem rows152 : Fast.Chunk cfg 152 2 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

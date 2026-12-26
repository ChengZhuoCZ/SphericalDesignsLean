import SphericalDesigns.Orbits.Finite.Degree075.Inputs

namespace SphericalDesigns.Orbits.Degree075
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows141 : Fast.Chunk cfg 141 8 :=
  Fast.Band.valid (r:=4) (k:=28) (s:=2) (by decide +kernel)
theorem rows149 : Fast.Chunk cfg 149 14 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)
theorem rows163 : Fast.Chunk cfg 163 4 :=
  Fast.Band.valid (r:=5) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree075

import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows143 : Fast.Chunk cfg 143 3 :=
  Fast.Band.valid (r:=1) (k:=51) (s:=1) (by decide +kernel)
theorem rows146 : Fast.Chunk cfg 146 3 :=
  Fast.Band.valid (r:=1) (k:=54) (s:=1) (by decide +kernel)
theorem rows149 : Fast.Chunk cfg 149 3 :=
  Fast.Band.valid (r:=1) (k:=57) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092

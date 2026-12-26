import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows149 : Fast.Chunk cfg 149 2 :=
  Fast.Band.valid (r:=2) (k:=36) (s:=2) (by decide +kernel)
theorem rows151 : Fast.Chunk cfg 151 2 :=
  Fast.Band.valid (r:=2) (k:=40) (s:=2) (by decide +kernel)
theorem rows153 : Fast.Chunk cfg 153 2 :=
  Fast.Band.valid (r:=2) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135

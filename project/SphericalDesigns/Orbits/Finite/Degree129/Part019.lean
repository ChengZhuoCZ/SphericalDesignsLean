import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows169 : Fast.Chunk cfg 169 3 :=
  Fast.Band.valid (r:=2) (k:=90) (s:=2) (by decide +kernel)
theorem rows172 : Fast.Chunk cfg 172 3 :=
  Fast.Band.valid (r:=2) (k:=96) (s:=2) (by decide +kernel)
theorem rows175 : Fast.Chunk cfg 175 3 :=
  Fast.Band.valid (r:=2) (k:=102) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129

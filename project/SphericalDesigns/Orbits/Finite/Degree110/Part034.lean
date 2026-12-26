import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows204 : Fast.Chunk cfg 204 2 :=
  Fast.Band.valid (r:=1) (k:=94) (s:=1) (by decide +kernel)
theorem rows206 : Fast.Chunk cfg 206 2 :=
  Fast.Band.valid (r:=1) (k:=96) (s:=1) (by decide +kernel)
theorem rows208 : Fast.Chunk cfg 208 2 :=
  Fast.Band.valid (r:=1) (k:=98) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110

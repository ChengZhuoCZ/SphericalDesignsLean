import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows204 : Fast.Chunk cfg 204 1 :=
  Fast.Band.valid (r:=1) (k:=64) (s:=1) (by decide +kernel)
theorem rows205 : Fast.Chunk cfg 205 1 :=
  Fast.Band.valid (r:=1) (k:=65) (s:=1) (by decide +kernel)
theorem rows206 : Fast.Chunk cfg 206 1 :=
  Fast.Band.valid (r:=1) (k:=66) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140

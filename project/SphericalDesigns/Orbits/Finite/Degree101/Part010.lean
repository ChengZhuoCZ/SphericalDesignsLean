import SphericalDesigns.Orbits.Finite.Degree101.Inputs

namespace SphericalDesigns.Orbits.Degree101
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows215 : Fast.Chunk cfg 215 8 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows223 : Fast.Chunk cfg 223 7 :=
  Fast.Band.valid (r:=6) (k:=16) (s:=2) (by decide +kernel)
theorem rows230 : Fast.Chunk cfg 230 8 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree101

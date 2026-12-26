import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows293 : Fast.Chunk cfg 293 2 :=
  Fast.Band.valid (r:=5) (k:=28) (s:=2) (by decide +kernel)
theorem rows295 : Fast.Chunk cfg 295 2 :=
  Fast.Band.valid (r:=5) (k:=32) (s:=2) (by decide +kernel)
theorem rows297 : Fast.Chunk cfg 297 2 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127

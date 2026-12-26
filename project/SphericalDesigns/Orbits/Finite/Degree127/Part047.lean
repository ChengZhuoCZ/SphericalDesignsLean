import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows281 : Fast.Chunk cfg 281 2 :=
  Fast.Band.valid (r:=5) (k:=4) (s:=2) (by decide +kernel)
theorem rows283 : Fast.Chunk cfg 283 2 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=2) (by decide +kernel)
theorem rows285 : Fast.Chunk cfg 285 2 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127

import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows167 : Fast.Chunk cfg 167 2 :=
  Fast.Band.valid (r:=2) (k:=88) (s:=2) (by decide +kernel)
theorem rows169 : Fast.Chunk cfg 169 2 :=
  Fast.Band.valid (r:=2) (k:=92) (s:=2) (by decide +kernel)
theorem rows171 : Fast.Chunk cfg 171 2 :=
  Fast.Band.valid (r:=2) (k:=96) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127

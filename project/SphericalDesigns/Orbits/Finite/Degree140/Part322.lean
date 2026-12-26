import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows966 : Fast.Chunk cfg 966 1 :=
  Fast.Band.valid (r:=10) (k:=7) (s:=1) (by decide +kernel)
theorem rows967 : Fast.Chunk cfg 967 1 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=1) (by decide +kernel)
theorem rows968 : Fast.Chunk cfg 968 1 :=
  Fast.Band.valid (r:=10) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140

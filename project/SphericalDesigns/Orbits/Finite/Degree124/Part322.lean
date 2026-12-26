import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows966 : Fast.Chunk cfg 966 1 :=
  Fast.Band.valid (r:=11) (k:=32) (s:=1) (by decide +kernel)
theorem rows967 : Fast.Chunk cfg 967 1 :=
  Fast.Band.valid (r:=11) (k:=33) (s:=1) (by decide +kernel)
theorem rows968 : Fast.Chunk cfg 968 1 :=
  Fast.Band.valid (r:=11) (k:=34) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124

import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows966 : Fast.Chunk cfg 966 1 :=
  Fast.Band.valid (r:=9) (k:=22) (s:=1) (by decide +kernel)
theorem rows967 : Fast.Chunk cfg 967 1 :=
  Fast.Band.valid (r:=9) (k:=23) (s:=1) (by decide +kernel)
theorem rows968 : Fast.Chunk cfg 968 1 :=
  Fast.Band.valid (r:=9) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

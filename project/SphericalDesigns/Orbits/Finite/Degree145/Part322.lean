import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows966 : Fast.Chunk cfg 966 1 :=
  Fast.Band.valid (r:=16) (k:=78) (s:=2) (by decide +kernel)
theorem rows967 : Fast.Chunk cfg 967 1 :=
  Fast.Band.valid (r:=16) (k:=80) (s:=2) (by decide +kernel)
theorem rows968 : Fast.Chunk cfg 968 1 :=
  Fast.Band.valid (r:=17) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

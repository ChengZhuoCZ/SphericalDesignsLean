import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows108 : Fast.Chunk cfg 108 3 :=
  Fast.Band.valid (r:=1) (k:=12) (s:=1) (by decide +kernel)
theorem rows111 : Fast.Chunk cfg 111 3 :=
  Fast.Band.valid (r:=1) (k:=15) (s:=1) (by decide +kernel)
theorem rows114 : Fast.Chunk cfg 114 3 :=
  Fast.Band.valid (r:=1) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096

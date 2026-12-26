import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows123 : Fast.Chunk cfg 123 1 :=
  Fast.Band.valid (r:=1) (k:=102) (s:=2) (by decide +kernel)
theorem rows124 : Fast.Chunk cfg 124 1 :=
  Fast.Band.valid (r:=1) (k:=104) (s:=2) (by decide +kernel)
theorem rows125 : Fast.Chunk cfg 125 1 :=
  Fast.Band.valid (r:=1) (k:=106) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

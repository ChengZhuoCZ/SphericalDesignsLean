import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows66 : Fast.Chunk cfg 66 1 :=
  Fast.Band.valid (r:=0) (k:=134) (s:=2) (by decide +kernel)
theorem rows67 : Fast.Chunk cfg 67 1 :=
  Fast.Band.valid (r:=0) (k:=136) (s:=2) (by decide +kernel)
theorem rows68 : Fast.Chunk cfg 68 1 :=
  Fast.Band.valid (r:=0) (k:=138) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

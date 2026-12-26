import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows141 : Fast.Chunk cfg 141 1 :=
  Fast.Band.valid (r:=1) (k:=138) (s:=2) (by decide +kernel)
theorem rows142 : Fast.Chunk cfg 142 1 :=
  Fast.Band.valid (r:=1) (k:=140) (s:=2) (by decide +kernel)
theorem rows143 : Fast.Chunk cfg 143 1 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

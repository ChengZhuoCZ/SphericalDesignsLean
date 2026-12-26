import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows143 : Fast.Chunk cfg 143 2 :=
  Fast.Band.valid (r:=2) (k:=80) (s:=2) (by decide +kernel)
theorem rows145 : Fast.Chunk cfg 145 2 :=
  Fast.Band.valid (r:=2) (k:=84) (s:=2) (by decide +kernel)
theorem rows147 : Fast.Chunk cfg 147 2 :=
  Fast.Band.valid (r:=2) (k:=88) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

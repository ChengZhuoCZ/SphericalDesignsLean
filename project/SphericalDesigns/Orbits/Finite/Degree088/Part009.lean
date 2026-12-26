import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows133 : Fast.Chunk cfg 133 5 :=
  Fast.Band.valid (r:=1) (k:=45) (s:=1) (by decide +kernel)
theorem rows138 : Fast.Chunk cfg 138 5 :=
  Fast.Band.valid (r:=1) (k:=50) (s:=1) (by decide +kernel)
theorem rows143 : Fast.Chunk cfg 143 5 :=
  Fast.Band.valid (r:=1) (k:=55) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088

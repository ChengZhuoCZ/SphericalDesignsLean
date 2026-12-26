import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows173 : Fast.Chunk cfg 173 2 :=
  Fast.Band.valid (r:=2) (k:=84) (s:=2) (by decide +kernel)
theorem rows175 : Fast.Chunk cfg 175 2 :=
  Fast.Band.valid (r:=2) (k:=88) (s:=2) (by decide +kernel)
theorem rows177 : Fast.Chunk cfg 177 2 :=
  Fast.Band.valid (r:=2) (k:=92) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135

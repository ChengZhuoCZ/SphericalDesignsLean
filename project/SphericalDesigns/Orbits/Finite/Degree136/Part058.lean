import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows174 : Fast.Chunk cfg 174 1 :=
  Fast.Band.valid (r:=1) (k:=38) (s:=1) (by decide +kernel)
theorem rows175 : Fast.Chunk cfg 175 1 :=
  Fast.Band.valid (r:=1) (k:=39) (s:=1) (by decide +kernel)
theorem rows176 : Fast.Chunk cfg 176 1 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

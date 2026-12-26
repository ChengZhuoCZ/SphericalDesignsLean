import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows175 : Fast.Chunk cfg 175 3 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)
theorem rows178 : Fast.Chunk cfg 178 3 :=
  Fast.Band.valid (r:=4) (k:=6) (s:=2) (by decide +kernel)
theorem rows181 : Fast.Chunk cfg 181 3 :=
  Fast.Band.valid (r:=4) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093

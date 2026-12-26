import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows158 : Fast.Chunk cfg 158 3 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=2) (by decide +kernel)
theorem rows161 : Fast.Chunk cfg 161 3 :=
  Fast.Band.valid (r:=3) (k:=54) (s:=2) (by decide +kernel)
theorem rows164 : Fast.Chunk cfg 164 3 :=
  Fast.Band.valid (r:=3) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093

import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows239 : Fast.Chunk cfg 239 3 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=1) (by decide +kernel)
theorem rows242 : Fast.Chunk cfg 242 3 :=
  Fast.Band.valid (r:=2) (k:=51) (s:=1) (by decide +kernel)
theorem rows245 : Fast.Chunk cfg 245 3 :=
  Fast.Band.valid (r:=2) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100

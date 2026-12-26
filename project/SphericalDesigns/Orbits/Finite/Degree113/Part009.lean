import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows80 : Fast.Chunk cfg 80 3 :=
  Fast.Band.valid (r:=1) (k:=48) (s:=2) (by decide +kernel)
theorem rows83 : Fast.Chunk cfg 83 3 :=
  Fast.Band.valid (r:=1) (k:=54) (s:=2) (by decide +kernel)
theorem rows86 : Fast.Chunk cfg 86 3 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113

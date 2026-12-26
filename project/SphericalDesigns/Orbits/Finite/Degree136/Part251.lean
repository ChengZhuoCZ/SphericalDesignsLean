import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows753 : Fast.Chunk cfg 753 1 :=
  Fast.Band.valid (r:=6) (k:=52) (s:=1) (by decide +kernel)
theorem rows754 : Fast.Chunk cfg 754 1 :=
  Fast.Band.valid (r:=6) (k:=53) (s:=1) (by decide +kernel)
theorem rows755 : Fast.Chunk cfg 755 1 :=
  Fast.Band.valid (r:=6) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

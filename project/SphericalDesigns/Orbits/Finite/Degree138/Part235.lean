import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows705 : Fast.Chunk cfg 705 1 :=
  Fast.Band.valid (r:=6) (k:=22) (s:=1) (by decide +kernel)
theorem rows706 : Fast.Chunk cfg 706 1 :=
  Fast.Band.valid (r:=6) (k:=23) (s:=1) (by decide +kernel)
theorem rows707 : Fast.Chunk cfg 707 1 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138

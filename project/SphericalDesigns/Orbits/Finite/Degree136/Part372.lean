import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1116 : Fast.Chunk cfg 1116 1 :=
  Fast.Band.valid (r:=12) (k:=1) (s:=1) (by decide +kernel)
theorem rows1117 : Fast.Chunk cfg 1117 1 :=
  Fast.Band.valid (r:=12) (k:=2) (s:=1) (by decide +kernel)
theorem rows1118 : Fast.Chunk cfg 1118 1 :=
  Fast.Band.valid (r:=12) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

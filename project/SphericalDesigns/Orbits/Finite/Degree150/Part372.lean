import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1116 : Fast.Chunk cfg 1116 1 :=
  Fast.Band.valid (r:=11) (k:=6) (s:=1) (by decide +kernel)
theorem rows1117 : Fast.Chunk cfg 1117 1 :=
  Fast.Band.valid (r:=11) (k:=7) (s:=1) (by decide +kernel)
theorem rows1118 : Fast.Chunk cfg 1118 1 :=
  Fast.Band.valid (r:=11) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150

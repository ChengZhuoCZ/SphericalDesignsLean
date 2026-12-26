import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1131 : Fast.Chunk cfg 1131 1 :=
  Fast.Band.valid (r:=11) (k:=21) (s:=1) (by decide +kernel)
theorem rows1132 : Fast.Chunk cfg 1132 1 :=
  Fast.Band.valid (r:=11) (k:=22) (s:=1) (by decide +kernel)
theorem rows1133 : Fast.Chunk cfg 1133 1 :=
  Fast.Band.valid (r:=11) (k:=23) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150

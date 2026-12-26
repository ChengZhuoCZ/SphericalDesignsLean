import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows150 : Fast.Chunk cfg 150 1 :=
  Fast.Band.valid (r:=2) (k:=14) (s:=2) (by decide +kernel)
theorem rows151 : Fast.Chunk cfg 151 1 :=
  Fast.Band.valid (r:=2) (k:=16) (s:=2) (by decide +kernel)
theorem rows152 : Fast.Chunk cfg 152 1 :=
  Fast.Band.valid (r:=2) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147

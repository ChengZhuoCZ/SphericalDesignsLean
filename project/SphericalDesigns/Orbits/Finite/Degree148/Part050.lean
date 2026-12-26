import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows150 : Fast.Chunk cfg 150 1 :=
  Fast.Band.valid (r:=1) (k:=2) (s:=1) (by decide +kernel)
theorem rows151 : Fast.Chunk cfg 151 1 :=
  Fast.Band.valid (r:=1) (k:=3) (s:=1) (by decide +kernel)
theorem rows152 : Fast.Chunk cfg 152 1 :=
  Fast.Band.valid (r:=1) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148

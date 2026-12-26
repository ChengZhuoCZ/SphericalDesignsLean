import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows87 : Fast.Chunk cfg 87 1 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=2) (by decide +kernel)
theorem rows88 : Fast.Chunk cfg 88 1 :=
  Fast.Band.valid (r:=1) (k:=30) (s:=2) (by decide +kernel)
theorem rows89 : Fast.Chunk cfg 89 1 :=
  Fast.Band.valid (r:=1) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147

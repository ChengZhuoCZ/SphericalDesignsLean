import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1131 : Fast.Chunk cfg 1131 1 :=
  Fast.Band.valid (r:=10) (k:=42) (s:=1) (by decide +kernel)
theorem rows1132 : Fast.Chunk cfg 1132 1 :=
  Fast.Band.valid (r:=10) (k:=43) (s:=1) (by decide +kernel)
theorem rows1133 : Fast.Chunk cfg 1133 1 :=
  Fast.Band.valid (r:=10) (k:=44) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1194 : Fast.Chunk cfg 1194 1 :=
  Fast.Band.valid (r:=11) (k:=40) (s:=1) (by decide +kernel)
theorem rows1195 : Fast.Chunk cfg 1195 1 :=
  Fast.Band.valid (r:=11) (k:=41) (s:=1) (by decide +kernel)
theorem rows1196 : Fast.Chunk cfg 1196 1 :=
  Fast.Band.valid (r:=11) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

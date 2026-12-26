import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1281 : Fast.Chunk cfg 1281 1 :=
  Fast.Band.valid (r:=13) (k:=21) (s:=1) (by decide +kernel)
theorem rows1282 : Fast.Chunk cfg 1282 1 :=
  Fast.Band.valid (r:=13) (k:=22) (s:=1) (by decide +kernel)
theorem rows1283 : Fast.Chunk cfg 1283 1 :=
  Fast.Band.valid (r:=13) (k:=23) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

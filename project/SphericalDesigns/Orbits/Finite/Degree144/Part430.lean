import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1290 : Fast.Chunk cfg 1290 1 :=
  Fast.Band.valid (r:=13) (k:=30) (s:=1) (by decide +kernel)
theorem rows1291 : Fast.Chunk cfg 1291 1 :=
  Fast.Band.valid (r:=13) (k:=31) (s:=1) (by decide +kernel)
theorem rows1292 : Fast.Chunk cfg 1292 1 :=
  Fast.Band.valid (r:=13) (k:=32) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

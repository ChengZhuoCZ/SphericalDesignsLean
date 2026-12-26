import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1359 : Fast.Chunk cfg 1359 1 :=
  Fast.Band.valid (r:=16) (k:=0) (s:=1) (by decide +kernel)
theorem rows1360 : Fast.Chunk cfg 1360 1 :=
  Fast.Band.valid (r:=16) (k:=1) (s:=1) (by decide +kernel)
theorem rows1361 : Fast.Chunk cfg 1361 1 :=
  Fast.Band.valid (r:=16) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

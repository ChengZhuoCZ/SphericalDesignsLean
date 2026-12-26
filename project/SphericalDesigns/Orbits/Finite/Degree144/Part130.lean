import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows390 : Fast.Chunk cfg 390 1 :=
  Fast.Band.valid (r:=2) (k:=109) (s:=1) (by decide +kernel)
theorem rows391 : Fast.Chunk cfg 391 1 :=
  Fast.Band.valid (r:=2) (k:=110) (s:=1) (by decide +kernel)
theorem rows392 : Fast.Chunk cfg 392 1 :=
  Fast.Band.valid (r:=2) (k:=111) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

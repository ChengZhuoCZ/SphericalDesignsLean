import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows561 : Fast.Chunk cfg 561 1 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=1) (by decide +kernel)
theorem rows562 : Fast.Chunk cfg 562 1 :=
  Fast.Band.valid (r:=4) (k:=31) (s:=1) (by decide +kernel)
theorem rows563 : Fast.Chunk cfg 563 1 :=
  Fast.Band.valid (r:=4) (k:=32) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

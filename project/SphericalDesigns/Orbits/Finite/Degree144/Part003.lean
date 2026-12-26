import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows9 : Fast.Chunk cfg 9 1 :=
  Fast.Band.valid (r:=0) (k:=10) (s:=1) (by decide +kernel)
theorem rows10 : Fast.Chunk cfg 10 1 :=
  Fast.Band.valid (r:=0) (k:=11) (s:=1) (by decide +kernel)
theorem rows11 : Fast.Chunk cfg 11 1 :=
  Fast.Band.valid (r:=0) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

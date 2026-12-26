import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows948 : Fast.Chunk cfg 948 1 :=
  Fast.Band.valid (r:=8) (k:=13) (s:=1) (by decide +kernel)
theorem rows949 : Fast.Chunk cfg 949 1 :=
  Fast.Band.valid (r:=8) (k:=14) (s:=1) (by decide +kernel)
theorem rows950 : Fast.Chunk cfg 950 1 :=
  Fast.Band.valid (r:=8) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows969 : Fast.Chunk cfg 969 1 :=
  Fast.Band.valid (r:=8) (k:=34) (s:=1) (by decide +kernel)
theorem rows970 : Fast.Chunk cfg 970 1 :=
  Fast.Band.valid (r:=8) (k:=35) (s:=1) (by decide +kernel)
theorem rows971 : Fast.Chunk cfg 971 1 :=
  Fast.Band.valid (r:=8) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

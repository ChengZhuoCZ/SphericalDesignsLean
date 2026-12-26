import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1005 : Fast.Chunk cfg 1005 1 :=
  Fast.Band.valid (r:=8) (k:=70) (s:=1) (by decide +kernel)
theorem rows1006 : Fast.Chunk cfg 1006 1 :=
  Fast.Band.valid (r:=8) (k:=71) (s:=1) (by decide +kernel)
theorem rows1007 : Fast.Chunk cfg 1007 1 :=
  Fast.Band.valid (r:=8) (k:=72) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

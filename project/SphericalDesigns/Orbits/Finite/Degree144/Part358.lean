import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1074 : Fast.Chunk cfg 1074 1 :=
  Fast.Band.valid (r:=9) (k:=58) (s:=1) (by decide +kernel)
theorem rows1075 : Fast.Chunk cfg 1075 1 :=
  Fast.Band.valid (r:=9) (k:=59) (s:=1) (by decide +kernel)
theorem rows1076 : Fast.Chunk cfg 1076 1 :=
  Fast.Band.valid (r:=9) (k:=60) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1152 : Fast.Chunk cfg 1152 1 :=
  Fast.Band.valid (r:=10) (k:=63) (s:=1) (by decide +kernel)
theorem rows1153 : Fast.Chunk cfg 1153 1 :=
  Fast.Band.valid (r:=10) (k:=64) (s:=1) (by decide +kernel)
theorem rows1154 : Fast.Chunk cfg 1154 1 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

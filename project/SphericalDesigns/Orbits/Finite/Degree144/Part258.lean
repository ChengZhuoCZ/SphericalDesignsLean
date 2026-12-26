import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows774 : Fast.Chunk cfg 774 1 :=
  Fast.Band.valid (r:=6) (k:=25) (s:=1) (by decide +kernel)
theorem rows775 : Fast.Chunk cfg 775 1 :=
  Fast.Band.valid (r:=6) (k:=26) (s:=1) (by decide +kernel)
theorem rows776 : Fast.Chunk cfg 776 1 :=
  Fast.Band.valid (r:=6) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows864 : Fast.Chunk cfg 864 1 :=
  Fast.Band.valid (r:=7) (k:=18) (s:=1) (by decide +kernel)
theorem rows865 : Fast.Chunk cfg 865 1 :=
  Fast.Band.valid (r:=7) (k:=19) (s:=1) (by decide +kernel)
theorem rows866 : Fast.Chunk cfg 866 1 :=
  Fast.Band.valid (r:=7) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

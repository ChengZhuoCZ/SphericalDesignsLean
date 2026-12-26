import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows726 : Fast.Chunk cfg 726 1 :=
  Fast.Band.valid (r:=5) (k:=82) (s:=1) (by decide +kernel)
theorem rows727 : Fast.Chunk cfg 727 1 :=
  Fast.Band.valid (r:=5) (k:=83) (s:=1) (by decide +kernel)
theorem rows728 : Fast.Chunk cfg 728 1 :=
  Fast.Band.valid (r:=5) (k:=84) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows591 : Fast.Chunk cfg 591 1 :=
  Fast.Band.valid (r:=4) (k:=60) (s:=1) (by decide +kernel)
theorem rows592 : Fast.Chunk cfg 592 1 :=
  Fast.Band.valid (r:=4) (k:=61) (s:=1) (by decide +kernel)
theorem rows593 : Fast.Chunk cfg 593 1 :=
  Fast.Band.valid (r:=4) (k:=62) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

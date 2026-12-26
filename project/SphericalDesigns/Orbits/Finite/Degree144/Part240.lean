import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows720 : Fast.Chunk cfg 720 1 :=
  Fast.Band.valid (r:=5) (k:=76) (s:=1) (by decide +kernel)
theorem rows721 : Fast.Chunk cfg 721 1 :=
  Fast.Band.valid (r:=5) (k:=77) (s:=1) (by decide +kernel)
theorem rows722 : Fast.Chunk cfg 722 1 :=
  Fast.Band.valid (r:=5) (k:=78) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows981 : Fast.Chunk cfg 981 1 :=
  Fast.Band.valid (r:=8) (k:=46) (s:=1) (by decide +kernel)
theorem rows982 : Fast.Chunk cfg 982 1 :=
  Fast.Band.valid (r:=8) (k:=47) (s:=1) (by decide +kernel)
theorem rows983 : Fast.Chunk cfg 983 1 :=
  Fast.Band.valid (r:=8) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

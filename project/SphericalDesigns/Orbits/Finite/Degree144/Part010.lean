import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows30 : Fast.Chunk cfg 30 1 :=
  Fast.Band.valid (r:=0) (k:=31) (s:=1) (by decide +kernel)
theorem rows31 : Fast.Chunk cfg 31 1 :=
  Fast.Band.valid (r:=0) (k:=32) (s:=1) (by decide +kernel)
theorem rows32 : Fast.Chunk cfg 32 1 :=
  Fast.Band.valid (r:=0) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

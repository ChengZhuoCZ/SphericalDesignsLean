import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1356 : Fast.Chunk cfg 1356 1 :=
  Fast.Band.valid (r:=15) (k:=22) (s:=1) (by decide +kernel)
theorem rows1357 : Fast.Chunk cfg 1357 1 :=
  Fast.Band.valid (r:=15) (k:=23) (s:=1) (by decide +kernel)
theorem rows1358 : Fast.Chunk cfg 1358 1 :=
  Fast.Band.valid (r:=15) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

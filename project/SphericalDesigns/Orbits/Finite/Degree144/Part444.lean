import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1332 : Fast.Chunk cfg 1332 1 :=
  Fast.Band.valid (r:=14) (k:=31) (s:=1) (by decide +kernel)
theorem rows1333 : Fast.Chunk cfg 1333 1 :=
  Fast.Band.valid (r:=14) (k:=32) (s:=1) (by decide +kernel)
theorem rows1334 : Fast.Chunk cfg 1334 1 :=
  Fast.Band.valid (r:=15) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

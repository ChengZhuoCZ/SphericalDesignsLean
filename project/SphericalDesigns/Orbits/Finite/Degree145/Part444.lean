import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1332 : Fast.Chunk cfg 1332 1 :=
  Fast.Band.valid (r:=31) (k:=0) (s:=2) (by decide +kernel)
theorem rows1333 : Fast.Chunk cfg 1333 1 :=
  Fast.Band.valid (r:=31) (k:=2) (s:=2) (by decide +kernel)
theorem rows1334 : Fast.Chunk cfg 1334 1 :=
  Fast.Band.valid (r:=31) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

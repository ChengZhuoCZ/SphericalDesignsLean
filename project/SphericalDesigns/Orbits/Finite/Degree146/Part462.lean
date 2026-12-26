import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1386 : Fast.Chunk cfg 1386 1 :=
  Fast.Band.valid (r:=15) (k:=22) (s:=1) (by decide +kernel)
theorem rows1387 : Fast.Chunk cfg 1387 1 :=
  Fast.Band.valid (r:=15) (k:=23) (s:=1) (by decide +kernel)
theorem rows1388 : Fast.Chunk cfg 1388 1 :=
  Fast.Band.valid (r:=15) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

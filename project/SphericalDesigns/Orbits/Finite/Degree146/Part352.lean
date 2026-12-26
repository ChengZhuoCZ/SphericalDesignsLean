import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1056 : Fast.Chunk cfg 1056 1 :=
  Fast.Band.valid (r:=9) (k:=22) (s:=1) (by decide +kernel)
theorem rows1057 : Fast.Chunk cfg 1057 1 :=
  Fast.Band.valid (r:=9) (k:=23) (s:=1) (by decide +kernel)
theorem rows1058 : Fast.Chunk cfg 1058 1 :=
  Fast.Band.valid (r:=9) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

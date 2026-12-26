import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1056 : Fast.Chunk cfg 1056 1 :=
  Fast.Band.valid (r:=10) (k:=47) (s:=1) (by decide +kernel)
theorem rows1057 : Fast.Chunk cfg 1057 1 :=
  Fast.Band.valid (r:=10) (k:=48) (s:=1) (by decide +kernel)
theorem rows1058 : Fast.Chunk cfg 1058 1 :=
  Fast.Band.valid (r:=10) (k:=49) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1056 : Fast.Chunk cfg 1056 1 :=
  Fast.Band.valid (r:=10) (k:=17) (s:=1) (by decide +kernel)
theorem rows1057 : Fast.Chunk cfg 1057 1 :=
  Fast.Band.valid (r:=10) (k:=18) (s:=1) (by decide +kernel)
theorem rows1058 : Fast.Chunk cfg 1058 1 :=
  Fast.Band.valid (r:=10) (k:=19) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148

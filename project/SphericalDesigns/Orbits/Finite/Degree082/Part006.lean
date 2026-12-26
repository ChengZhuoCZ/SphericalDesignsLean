import SphericalDesigns.Orbits.Finite.Degree082.Inputs

namespace SphericalDesigns.Orbits.Degree082
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows87 : Fast.Chunk cfg 87 5 :=
  Fast.Band.valid (r:=1) (k:=5) (s:=1) (by decide +kernel)
theorem rows92 : Fast.Chunk cfg 92 5 :=
  Fast.Band.valid (r:=1) (k:=10) (s:=1) (by decide +kernel)
theorem rows97 : Fast.Chunk cfg 97 5 :=
  Fast.Band.valid (r:=1) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree082

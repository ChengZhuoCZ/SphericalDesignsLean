import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows125 : Fast.Chunk cfg 125 2 :=
  Fast.Band.valid (r:=1) (k:=108) (s:=2) (by decide +kernel)
theorem rows127 : Fast.Chunk cfg 127 2 :=
  Fast.Band.valid (r:=1) (k:=112) (s:=2) (by decide +kernel)
theorem rows129 : Fast.Chunk cfg 129 2 :=
  Fast.Band.valid (r:=1) (k:=116) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143

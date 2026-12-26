import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows191 : Fast.Chunk cfg 191 2 :=
  Fast.Band.valid (r:=2) (k:=104) (s:=2) (by decide +kernel)
theorem rows193 : Fast.Chunk cfg 193 2 :=
  Fast.Band.valid (r:=2) (k:=108) (s:=2) (by decide +kernel)
theorem rows195 : Fast.Chunk cfg 195 2 :=
  Fast.Band.valid (r:=2) (k:=112) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143

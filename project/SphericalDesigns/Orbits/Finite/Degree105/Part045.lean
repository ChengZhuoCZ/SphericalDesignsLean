import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows266 : Fast.Chunk cfg 266 2 :=
  Fast.Band.valid (r:=5) (k:=44) (s:=2) (by decide +kernel)
theorem rows268 : Fast.Chunk cfg 268 2 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=2) (by decide +kernel)
theorem rows270 : Fast.Chunk cfg 270 2 :=
  Fast.Band.valid (r:=5) (k:=52) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

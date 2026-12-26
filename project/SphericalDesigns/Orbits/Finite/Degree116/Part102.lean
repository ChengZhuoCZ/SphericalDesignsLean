import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows306 : Fast.Chunk cfg 306 1 :=
  Fast.Band.valid (r:=2) (k:=81) (s:=1) (by decide +kernel)
theorem rows307 : Fast.Chunk cfg 307 1 :=
  Fast.Band.valid (r:=2) (k:=82) (s:=1) (by decide +kernel)
theorem rows308 : Fast.Chunk cfg 308 1 :=
  Fast.Band.valid (r:=2) (k:=83) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116

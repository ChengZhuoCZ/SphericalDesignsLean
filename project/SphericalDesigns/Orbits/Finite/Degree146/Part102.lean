import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows306 : Fast.Chunk cfg 306 1 :=
  Fast.Band.valid (r:=2) (k:=21) (s:=1) (by decide +kernel)
theorem rows307 : Fast.Chunk cfg 307 1 :=
  Fast.Band.valid (r:=2) (k:=22) (s:=1) (by decide +kernel)
theorem rows308 : Fast.Chunk cfg 308 1 :=
  Fast.Band.valid (r:=2) (k:=23) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

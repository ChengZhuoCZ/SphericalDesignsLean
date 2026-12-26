import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows506 : Fast.Chunk cfg 506 3 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=1) (by decide +kernel)
theorem rows509 : Fast.Chunk cfg 509 3 :=
  Fast.Band.valid (r:=7) (k:=27) (s:=1) (by decide +kernel)
theorem rows512 : Fast.Chunk cfg 512 3 :=
  Fast.Band.valid (r:=7) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092

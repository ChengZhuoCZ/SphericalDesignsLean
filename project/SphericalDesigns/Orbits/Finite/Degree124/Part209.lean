import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows627 : Fast.Chunk cfg 627 1 :=
  Fast.Band.valid (r:=5) (k:=83) (s:=1) (by decide +kernel)
theorem rows628 : Fast.Chunk cfg 628 1 :=
  Fast.Band.valid (r:=5) (k:=84) (s:=1) (by decide +kernel)
theorem rows629 : Fast.Chunk cfg 629 1 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124

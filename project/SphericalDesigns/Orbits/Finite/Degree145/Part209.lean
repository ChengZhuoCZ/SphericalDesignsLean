import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows627 : Fast.Chunk cfg 627 1 :=
  Fast.Band.valid (r:=9) (k:=86) (s:=2) (by decide +kernel)
theorem rows628 : Fast.Chunk cfg 628 1 :=
  Fast.Band.valid (r:=9) (k:=88) (s:=2) (by decide +kernel)
theorem rows629 : Fast.Chunk cfg 629 1 :=
  Fast.Band.valid (r:=9) (k:=90) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

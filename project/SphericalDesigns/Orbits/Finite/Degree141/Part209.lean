import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows627 : Fast.Chunk cfg 627 1 :=
  Fast.Band.valid (r:=10) (k:=16) (s:=2) (by decide +kernel)
theorem rows628 : Fast.Chunk cfg 628 1 :=
  Fast.Band.valid (r:=10) (k:=18) (s:=2) (by decide +kernel)
theorem rows629 : Fast.Chunk cfg 629 1 :=
  Fast.Band.valid (r:=10) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141

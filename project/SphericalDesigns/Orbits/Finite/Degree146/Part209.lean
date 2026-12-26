import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows627 : Fast.Chunk cfg 627 1 :=
  Fast.Band.valid (r:=4) (k:=88) (s:=1) (by decide +kernel)
theorem rows628 : Fast.Chunk cfg 628 1 :=
  Fast.Band.valid (r:=4) (k:=89) (s:=1) (by decide +kernel)
theorem rows629 : Fast.Chunk cfg 629 1 :=
  Fast.Band.valid (r:=4) (k:=90) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

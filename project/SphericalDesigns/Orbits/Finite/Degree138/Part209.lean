import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows627 : Fast.Chunk cfg 627 1 :=
  Fast.Band.valid (r:=5) (k:=33) (s:=1) (by decide +kernel)
theorem rows628 : Fast.Chunk cfg 628 1 :=
  Fast.Band.valid (r:=5) (k:=34) (s:=1) (by decide +kernel)
theorem rows629 : Fast.Chunk cfg 629 1 :=
  Fast.Band.valid (r:=5) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138

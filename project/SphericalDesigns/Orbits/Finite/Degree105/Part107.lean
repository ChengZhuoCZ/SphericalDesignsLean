import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows627 : Fast.Chunk cfg 627 1 :=
  Fast.Band.valid (r:=16) (k:=40) (s:=2) (by decide +kernel)
theorem rows628 : Fast.Chunk cfg 628 2 :=
  Fast.Band.valid (r:=17) (k:=0) (s:=2) (by decide +kernel)
theorem rows630 : Fast.Chunk cfg 630 2 :=
  Fast.Band.valid (r:=17) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

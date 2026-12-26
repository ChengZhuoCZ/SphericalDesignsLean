import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows357 : Fast.Chunk cfg 357 1 :=
  Fast.Band.valid (r:=2) (k:=106) (s:=1) (by decide +kernel)
theorem rows358 : Fast.Chunk cfg 358 1 :=
  Fast.Band.valid (r:=2) (k:=107) (s:=1) (by decide +kernel)
theorem rows359 : Fast.Chunk cfg 359 1 :=
  Fast.Band.valid (r:=2) (k:=108) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130

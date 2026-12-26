import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows354 : Fast.Chunk cfg 354 5 :=
  Fast.Band.valid (r:=5) (k:=10) (s:=1) (by decide +kernel)
theorem rows359 : Fast.Chunk cfg 359 5 :=
  Fast.Band.valid (r:=5) (k:=15) (s:=1) (by decide +kernel)
theorem rows364 : Fast.Chunk cfg 364 5 :=
  Fast.Band.valid (r:=5) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088

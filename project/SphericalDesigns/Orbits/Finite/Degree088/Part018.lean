import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows266 : Fast.Chunk cfg 266 5 :=
  Fast.Band.valid (r:=3) (k:=30) (s:=1) (by decide +kernel)
theorem rows271 : Fast.Chunk cfg 271 5 :=
  Fast.Band.valid (r:=3) (k:=35) (s:=1) (by decide +kernel)
theorem rows276 : Fast.Chunk cfg 276 5 :=
  Fast.Band.valid (r:=3) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088

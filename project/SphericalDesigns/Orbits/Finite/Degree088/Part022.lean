import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows325 : Fast.Chunk cfg 325 5 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=1) (by decide +kernel)
theorem rows330 : Fast.Chunk cfg 330 5 :=
  Fast.Band.valid (r:=4) (k:=35) (s:=1) (by decide +kernel)
theorem rows335 : Fast.Chunk cfg 335 5 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088

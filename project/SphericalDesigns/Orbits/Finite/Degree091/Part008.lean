import SphericalDesigns.Orbits.Finite.Degree091.Inputs

namespace SphericalDesigns.Orbits.Degree091
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows159 : Fast.Chunk cfg 159 7 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)
theorem rows166 : Fast.Chunk cfg 166 7 :=
  Fast.Band.valid (r:=4) (k:=14) (s:=2) (by decide +kernel)
theorem rows173 : Fast.Chunk cfg 173 7 :=
  Fast.Band.valid (r:=4) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree091

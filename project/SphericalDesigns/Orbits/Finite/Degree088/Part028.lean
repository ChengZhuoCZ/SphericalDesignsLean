import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows412 : Fast.Chunk cfg 412 5 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=1) (by decide +kernel)
theorem rows417 : Fast.Chunk cfg 417 5 :=
  Fast.Band.valid (r:=7) (k:=5) (s:=1) (by decide +kernel)
theorem rows422 : Fast.Chunk cfg 422 5 :=
  Fast.Band.valid (r:=7) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088

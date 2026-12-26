import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows567 : Fast.Chunk cfg 567 1 :=
  Fast.Band.valid (r:=4) (k:=28) (s:=1) (by decide +kernel)
theorem rows568 : Fast.Chunk cfg 568 1 :=
  Fast.Band.valid (r:=4) (k:=29) (s:=1) (by decide +kernel)
theorem rows569 : Fast.Chunk cfg 569 1 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

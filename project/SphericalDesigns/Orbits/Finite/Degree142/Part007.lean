import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows21 : Fast.Chunk cfg 21 1 :=
  Fast.Band.valid (r:=0) (k:=22) (s:=1) (by decide +kernel)
theorem rows22 : Fast.Chunk cfg 22 1 :=
  Fast.Band.valid (r:=0) (k:=23) (s:=1) (by decide +kernel)
theorem rows23 : Fast.Chunk cfg 23 1 :=
  Fast.Band.valid (r:=0) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

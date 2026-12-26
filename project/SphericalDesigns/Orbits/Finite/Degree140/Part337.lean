import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1011 : Fast.Chunk cfg 1011 1 :=
  Fast.Band.valid (r:=11) (k:=11) (s:=1) (by decide +kernel)
theorem rows1012 : Fast.Chunk cfg 1012 1 :=
  Fast.Band.valid (r:=11) (k:=12) (s:=1) (by decide +kernel)
theorem rows1013 : Fast.Chunk cfg 1013 1 :=
  Fast.Band.valid (r:=11) (k:=13) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140

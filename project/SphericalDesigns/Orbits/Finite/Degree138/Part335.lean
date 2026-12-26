import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1005 : Fast.Chunk cfg 1005 1 :=
  Fast.Band.valid (r:=11) (k:=27) (s:=1) (by decide +kernel)
theorem rows1006 : Fast.Chunk cfg 1006 1 :=
  Fast.Band.valid (r:=11) (k:=28) (s:=1) (by decide +kernel)
theorem rows1007 : Fast.Chunk cfg 1007 1 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138

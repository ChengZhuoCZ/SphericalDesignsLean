import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1155 : Fast.Chunk cfg 1155 1 :=
  Fast.Band.valid (r:=11) (k:=23) (s:=1) (by decide +kernel)
theorem rows1156 : Fast.Chunk cfg 1156 1 :=
  Fast.Band.valid (r:=11) (k:=24) (s:=1) (by decide +kernel)
theorem rows1157 : Fast.Chunk cfg 1157 1 :=
  Fast.Band.valid (r:=11) (k:=25) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1257 : Fast.Chunk cfg 1257 1 :=
  Fast.Band.valid (r:=13) (k:=23) (s:=1) (by decide +kernel)
theorem rows1258 : Fast.Chunk cfg 1258 1 :=
  Fast.Band.valid (r:=13) (k:=24) (s:=1) (by decide +kernel)
theorem rows1259 : Fast.Chunk cfg 1259 1 :=
  Fast.Band.valid (r:=13) (k:=25) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

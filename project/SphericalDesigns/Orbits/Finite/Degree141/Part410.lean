import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1230 : Fast.Chunk cfg 1230 1 :=
  Fast.Band.valid (r:=27) (k:=32) (s:=2) (by decide +kernel)
theorem rows1231 : Fast.Chunk cfg 1231 1 :=
  Fast.Band.valid (r:=28) (k:=0) (s:=2) (by decide +kernel)
theorem rows1232 : Fast.Chunk cfg 1232 1 :=
  Fast.Band.valid (r:=28) (k:=2) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141

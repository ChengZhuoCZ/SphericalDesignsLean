import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1392 : Fast.Chunk cfg 1392 1 :=
  Fast.Band.valid (r:=16) (k:=1) (s:=1) (by decide +kernel)
theorem rows1393 : Fast.Chunk cfg 1393 1 :=
  Fast.Band.valid (r:=16) (k:=2) (s:=1) (by decide +kernel)
theorem rows1394 : Fast.Chunk cfg 1394 1 :=
  Fast.Band.valid (r:=16) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

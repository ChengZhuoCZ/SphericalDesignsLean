import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows113 : Fast.Chunk cfg 113 2 :=
  Fast.Band.valid (r:=1) (k:=100) (s:=2) (by decide +kernel)
theorem rows115 : Fast.Chunk cfg 115 2 :=
  Fast.Band.valid (r:=1) (k:=104) (s:=2) (by decide +kernel)
theorem rows117 : Fast.Chunk cfg 117 2 :=
  Fast.Band.valid (r:=1) (k:=108) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127

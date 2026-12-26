import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows431 : Fast.Chunk cfg 431 2 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)
theorem rows433 : Fast.Chunk cfg 433 2 :=
  Fast.Band.valid (r:=9) (k:=4) (s:=2) (by decide +kernel)
theorem rows435 : Fast.Chunk cfg 435 2 :=
  Fast.Band.valid (r:=9) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127

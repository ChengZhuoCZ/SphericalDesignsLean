import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows455 : Fast.Chunk cfg 455 2 :=
  Fast.Band.valid (r:=9) (k:=48) (s:=2) (by decide +kernel)
theorem rows457 : Fast.Chunk cfg 457 2 :=
  Fast.Band.valid (r:=9) (k:=52) (s:=2) (by decide +kernel)
theorem rows459 : Fast.Chunk cfg 459 2 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127

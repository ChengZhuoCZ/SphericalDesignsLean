import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows6 : Fast.Chunk cfg 6 2 :=
  Fast.Band.valid (r:=0) (k:=14) (s:=2) (by decide +kernel)
theorem rows8 : Fast.Chunk cfg 8 2 :=
  Fast.Band.valid (r:=0) (k:=18) (s:=2) (by decide +kernel)
theorem rows10 : Fast.Chunk cfg 10 2 :=
  Fast.Band.valid (r:=0) (k:=22) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127

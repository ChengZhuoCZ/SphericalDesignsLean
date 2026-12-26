import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows54 : Fast.Chunk cfg 54 2 :=
  Fast.Band.valid (r:=0) (k:=110) (s:=2) (by decide +kernel)
theorem rows56 : Fast.Chunk cfg 56 2 :=
  Fast.Band.valid (r:=0) (k:=114) (s:=2) (by decide +kernel)
theorem rows58 : Fast.Chunk cfg 58 2 :=
  Fast.Band.valid (r:=0) (k:=118) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127

import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows54 : Fast.Chunk cfg 54 1 :=
  Fast.Band.valid (r:=0) (k:=110) (s:=2) (by decide +kernel)
theorem rows55 : Fast.Chunk cfg 55 1 :=
  Fast.Band.valid (r:=0) (k:=112) (s:=2) (by decide +kernel)
theorem rows56 : Fast.Chunk cfg 56 1 :=
  Fast.Band.valid (r:=0) (k:=114) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147

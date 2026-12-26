import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows601 : Fast.Chunk cfg 601 2 :=
  Fast.Band.valid (r:=6) (k:=44) (s:=1) (by decide +kernel)
theorem rows603 : Fast.Chunk cfg 603 2 :=
  Fast.Band.valid (r:=6) (k:=46) (s:=1) (by decide +kernel)
theorem rows605 : Fast.Chunk cfg 605 2 :=
  Fast.Band.valid (r:=6) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112

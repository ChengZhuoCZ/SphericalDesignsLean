import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows603 : Fast.Chunk cfg 603 1 :=
  Fast.Band.valid (r:=6) (k:=22) (s:=1) (by decide +kernel)
theorem rows604 : Fast.Chunk cfg 604 1 :=
  Fast.Band.valid (r:=6) (k:=23) (s:=1) (by decide +kernel)
theorem rows605 : Fast.Chunk cfg 605 1 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116

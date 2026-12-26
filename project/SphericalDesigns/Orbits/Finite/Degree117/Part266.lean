import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows798 : Fast.Chunk cfg 798 1 :=
  Fast.Band.valid (r:=19) (k:=40) (s:=2) (by decide +kernel)
theorem rows799 : Fast.Chunk cfg 799 1 :=
  Fast.Band.valid (r:=20) (k:=0) (s:=2) (by decide +kernel)
theorem rows800 : Fast.Chunk cfg 800 1 :=
  Fast.Band.valid (r:=20) (k:=2) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

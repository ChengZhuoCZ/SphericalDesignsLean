import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows798 : Fast.Chunk cfg 798 1 :=
  Fast.Band.valid (r:=8) (k:=47) (s:=1) (by decide +kernel)
theorem rows799 : Fast.Chunk cfg 799 1 :=
  Fast.Band.valid (r:=8) (k:=48) (s:=1) (by decide +kernel)
theorem rows800 : Fast.Chunk cfg 800 1 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128

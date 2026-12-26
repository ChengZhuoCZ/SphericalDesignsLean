import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows842 : Fast.Chunk cfg 842 2 :=
  Fast.Band.valid (r:=11) (k:=18) (s:=1) (by decide +kernel)
theorem rows844 : Fast.Chunk cfg 844 2 :=
  Fast.Band.valid (r:=11) (k:=20) (s:=1) (by decide +kernel)
theorem rows846 : Fast.Chunk cfg 846 2 :=
  Fast.Band.valid (r:=11) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114

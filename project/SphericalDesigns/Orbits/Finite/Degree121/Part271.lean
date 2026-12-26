import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows813 : Fast.Chunk cfg 813 1 :=
  Fast.Band.valid (r:=18) (k:=44) (s:=2) (by decide +kernel)
theorem rows814 : Fast.Chunk cfg 814 1 :=
  Fast.Band.valid (r:=18) (k:=46) (s:=2) (by decide +kernel)
theorem rows815 : Fast.Chunk cfg 815 1 :=
  Fast.Band.valid (r:=18) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

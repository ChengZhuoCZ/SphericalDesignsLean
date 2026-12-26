import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows72 : Fast.Chunk cfg 72 3 :=
  Fast.Band.valid (r:=0) (k:=73) (s:=1) (by decide +kernel)
theorem rows75 : Fast.Chunk cfg 75 3 :=
  Fast.Band.valid (r:=0) (k:=76) (s:=1) (by decide +kernel)
theorem rows78 : Fast.Chunk cfg 78 3 :=
  Fast.Band.valid (r:=0) (k:=79) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096

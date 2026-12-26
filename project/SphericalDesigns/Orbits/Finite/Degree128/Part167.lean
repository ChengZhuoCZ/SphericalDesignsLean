import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows501 : Fast.Chunk cfg 501 1 :=
  Fast.Band.valid (r:=4) (k:=46) (s:=1) (by decide +kernel)
theorem rows502 : Fast.Chunk cfg 502 1 :=
  Fast.Band.valid (r:=4) (k:=47) (s:=1) (by decide +kernel)
theorem rows503 : Fast.Chunk cfg 503 1 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128

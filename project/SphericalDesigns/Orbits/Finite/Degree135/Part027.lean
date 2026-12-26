import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows161 : Fast.Chunk cfg 161 2 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=2) (by decide +kernel)
theorem rows163 : Fast.Chunk cfg 163 2 :=
  Fast.Band.valid (r:=2) (k:=64) (s:=2) (by decide +kernel)
theorem rows165 : Fast.Chunk cfg 165 2 :=
  Fast.Band.valid (r:=2) (k:=68) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135

import SphericalDesigns.Interval.Tiny32Q0
import SphericalDesigns.Interval.Tiny32Q1
import SphericalDesigns.Interval.Tiny32Q2
import SphericalDesigns.Interval.Tiny32Q3
import SphericalDesigns.Interval.Tiny33Q0
import SphericalDesigns.Interval.Tiny33Q1
import SphericalDesigns.Interval.Tiny33Q2
import SphericalDesigns.Interval.Tiny33Q3
namespace SphereCert.Support.Seed313.Endpoint.LastBlock.F313
set_option maxRecDepth 70000
set_option maxHeartbeats 0
theorem ang16 : AngleChunk 16 := by decide
theorem cell32 : CellChunk 32 := joinTiny 32 tiny32q0 tiny32q1 tiny32q2 tiny32q3
theorem cell33 : CellChunk 33 := joinTiny 33 tiny33q0 tiny33q1 tiny33q2 tiny33q3
end SphereCert.Support.Seed313.Endpoint.LastBlock.F313

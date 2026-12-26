import SphericalDesigns.Interval.Tiny26Q0
import SphericalDesigns.Interval.Tiny26Q1
import SphericalDesigns.Interval.Tiny26Q2
import SphericalDesigns.Interval.Tiny26Q3
import SphericalDesigns.Interval.Tiny27Q0
import SphericalDesigns.Interval.Tiny27Q1
import SphericalDesigns.Interval.Tiny27Q2
import SphericalDesigns.Interval.Tiny27Q3
namespace SphereCert.Support.Seed313.Endpoint.LastBlock.F313
set_option maxRecDepth 70000
set_option maxHeartbeats 0
theorem ang13 : AngleChunk 13 := by decide
theorem cell26 : CellChunk 26 := joinTiny 26 tiny26q0 tiny26q1 tiny26q2 tiny26q3
theorem cell27 : CellChunk 27 := joinTiny 27 tiny27q0 tiny27q1 tiny27q2 tiny27q3
end SphereCert.Support.Seed313.Endpoint.LastBlock.F313

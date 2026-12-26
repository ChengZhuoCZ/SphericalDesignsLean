import SphericalDesigns.Interval.Tiny28Q0
import SphericalDesigns.Interval.Tiny28Q1
import SphericalDesigns.Interval.Tiny28Q2
import SphericalDesigns.Interval.Tiny28Q3
import SphericalDesigns.Interval.Tiny29Q0
import SphericalDesigns.Interval.Tiny29Q1
import SphericalDesigns.Interval.Tiny29Q2
import SphericalDesigns.Interval.Tiny29Q3
namespace SphereCert.Support.Seed313.Endpoint.LastBlock.F313
set_option maxRecDepth 70000
set_option maxHeartbeats 0
theorem ang14 : AngleChunk 14 := by decide
theorem cell28 : CellChunk 28 := joinTiny 28 tiny28q0 tiny28q1 tiny28q2 tiny28q3
theorem cell29 : CellChunk 29 := joinTiny 29 tiny29q0 tiny29q1 tiny29q2 tiny29q3
end SphereCert.Support.Seed313.Endpoint.LastBlock.F313

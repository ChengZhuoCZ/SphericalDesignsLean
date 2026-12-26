import SphericalDesigns.Box954.Ports.Chunk
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxHeartbeats 0
set_option maxRecDepth 8000
private theorem chunk0 : slice (capTerm 9 0) 0 16=21790600:=by decide +kernel
private theorem chunk1 : slice (capTerm 9 0) 16 16=139009000:=by decide +kernel
private theorem chunk2 : slice (capTerm 9 0) 32 16=1665384175:=by decide +kernel
private theorem chunk3 : slice (capTerm 9 0) 48 16=19449049750:=by decide +kernel
private theorem chunk4 : slice (capTerm 9 0) 64 16=1125423532675:=by decide +kernel
private theorem chunk5 : slice (capTerm 9 0) 80 16=105726528881675:=by decide +kernel
private theorem chunk6 : slice (capTerm 9 0) 96 16=1382643664509250:=by decide +kernel
private theorem chunk7 : slice (capTerm 9 0) 112 16=1096108860439775:=by decide +kernel
private theorem chunk8 : slice (capTerm 9 0) 128 16=0:=by decide +kernel
private theorem chunk9 : slice (capTerm 9 0) 144 16=0:=by decide +kernel
private theorem chunk10 : slice (capTerm 9 0) 160 16=0:=by decide +kernel
private theorem chunk11 : slice (capTerm 9 0) 176 16=0:=by decide +kernel
private theorem chunk12 : slice (capTerm 9 0) 192 16=0:=by decide +kernel
private theorem chunk13 : slice (capTerm 9 0) 208 16=0:=by decide +kernel
private theorem chunk14 : slice (capTerm 9 0) 224 16=0:=by decide +kernel
private theorem chunk15 : slice (capTerm 9 0) 240 10=0:=by decide +kernel
theorem P09C00:Stripe (ineqCap 9) 0 1:=by
 intro i
 have eq:i.val=0:=by omega
 rw[eq,Nat.add_zero];unfold ineqCap;rw[cap_source]
 exact ((slice_merge (slice_merge (slice_merge (slice_merge chunk0 chunk1) (slice_merge chunk2 chunk3)) (slice_merge (slice_merge chunk4 chunk5) (slice_merge chunk6 chunk7))) (slice_merge (slice_merge (slice_merge chunk8 chunk9) (slice_merge chunk10 chunk11)) (slice_merge (slice_merge chunk12 chunk13) (slice_merge chunk14 chunk15))))).trans (by decide +kernel)
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck

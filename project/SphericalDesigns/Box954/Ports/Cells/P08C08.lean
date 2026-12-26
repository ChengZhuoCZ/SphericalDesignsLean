import SphericalDesigns.Box954.Ports.Chunk
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxHeartbeats 0
set_option maxRecDepth 8000
private theorem chunk0 : slice (capTerm 8 8) 0 16=268423:=by decide +kernel
private theorem chunk1 : slice (capTerm 8 8) 16 16=1750520:=by decide +kernel
private theorem chunk2 : slice (capTerm 8 8) 32 16=23214392:=by decide +kernel
private theorem chunk3 : slice (capTerm 8 8) 48 16=284765876:=by decide +kernel
private theorem chunk4 : slice (capTerm 8 8) 64 16=22220254398:=by decide +kernel
private theorem chunk5 : slice (capTerm 8 8) 80 16=7422619118035:=by decide +kernel
private theorem chunk6 : slice (capTerm 8 8) 96 16=37745532456708:=by decide +kernel
private theorem chunk7 : slice (capTerm 8 8) 112 16=35197789786687:=by decide +kernel
private theorem chunk8 : slice (capTerm 8 8) 128 16=0:=by decide +kernel
private theorem chunk9 : slice (capTerm 8 8) 144 16=0:=by decide +kernel
private theorem chunk10 : slice (capTerm 8 8) 160 16=0:=by decide +kernel
private theorem chunk11 : slice (capTerm 8 8) 176 16=0:=by decide +kernel
private theorem chunk12 : slice (capTerm 8 8) 192 16=0:=by decide +kernel
private theorem chunk13 : slice (capTerm 8 8) 208 16=0:=by decide +kernel
private theorem chunk14 : slice (capTerm 8 8) 224 16=0:=by decide +kernel
private theorem chunk15 : slice (capTerm 8 8) 240 10=0:=by decide +kernel
theorem P08C08:Stripe (ineqCap 8) 8 1:=by
 intro i
 have eq:i.val=0:=by omega
 rw[eq,Nat.add_zero];unfold ineqCap;rw[cap_source]
 exact ((slice_merge (slice_merge (slice_merge (slice_merge chunk0 chunk1) (slice_merge chunk2 chunk3)) (slice_merge (slice_merge chunk4 chunk5) (slice_merge chunk6 chunk7))) (slice_merge (slice_merge (slice_merge chunk8 chunk9) (slice_merge chunk10 chunk11)) (slice_merge (slice_merge chunk12 chunk13) (slice_merge chunk14 chunk15))))).trans (by decide +kernel)
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck

import SphericalDesigns.Box954.Ports.Chunk
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxHeartbeats 0
set_option maxRecDepth 8000
private theorem chunk0 : slice (capTerm 7 2) 0 16=15824589084:=by decide +kernel
private theorem chunk1 : slice (capTerm 7 2) 16 16=117033772368:=by decide +kernel
private theorem chunk2 : slice (capTerm 7 2) 32 16=1674602507028:=by decide +kernel
private theorem chunk3 : slice (capTerm 7 2) 48 16=24477284739671:=by decide +kernel
private theorem chunk4 : slice (capTerm 7 2) 64 16=2407583349806415:=by decide +kernel
private theorem chunk5 : slice (capTerm 7 2) 80 16=470055566956934499:=by decide +kernel
private theorem chunk6 : slice (capTerm 7 2) 96 16=3996074705569325886:=by decide +kernel
private theorem chunk7 : slice (capTerm 7 2) 112 16=3015703629275328320:=by decide +kernel
private theorem chunk8 : slice (capTerm 7 2) 128 16=0:=by decide +kernel
private theorem chunk9 : slice (capTerm 7 2) 144 16=0:=by decide +kernel
private theorem chunk10 : slice (capTerm 7 2) 160 16=0:=by decide +kernel
private theorem chunk11 : slice (capTerm 7 2) 176 16=0:=by decide +kernel
private theorem chunk12 : slice (capTerm 7 2) 192 16=0:=by decide +kernel
private theorem chunk13 : slice (capTerm 7 2) 208 16=0:=by decide +kernel
private theorem chunk14 : slice (capTerm 7 2) 224 16=0:=by decide +kernel
private theorem chunk15 : slice (capTerm 7 2) 240 10=0:=by decide +kernel
theorem P07C02:Stripe (ineqCap 7) 2 1:=by
 intro i
 have eq:i.val=0:=by omega
 rw[eq,Nat.add_zero];unfold ineqCap;rw[cap_source]
 exact ((slice_merge (slice_merge (slice_merge (slice_merge chunk0 chunk1) (slice_merge chunk2 chunk3)) (slice_merge (slice_merge chunk4 chunk5) (slice_merge chunk6 chunk7))) (slice_merge (slice_merge (slice_merge chunk8 chunk9) (slice_merge chunk10 chunk11)) (slice_merge (slice_merge chunk12 chunk13) (slice_merge chunk14 chunk15))))).trans (by decide +kernel)
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck

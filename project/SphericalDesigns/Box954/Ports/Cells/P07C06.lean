import SphericalDesigns.Box954.Ports.Chunk
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxHeartbeats 0
set_option maxRecDepth 8000
private theorem chunk0 : slice (capTerm 7 6) 0 16=18100684:=by decide +kernel
private theorem chunk1 : slice (capTerm 7 6) 16 16=125303885:=by decide +kernel
private theorem chunk2 : slice (capTerm 7 6) 32 16=1750683224:=by decide +kernel
private theorem chunk3 : slice (capTerm 7 6) 48 16=23757320855:=by decide +kernel
private theorem chunk4 : slice (capTerm 7 6) 64 16=2194366360571:=by decide +kernel
private theorem chunk5 : slice (capTerm 7 6) 80 16=518010464077173:=by decide +kernel
private theorem chunk6 : slice (capTerm 7 6) 96 16=4429809394496790:=by decide +kernel
private theorem chunk7 : slice (capTerm 7 6) 112 16=3505095945222641:=by decide +kernel
private theorem chunk8 : slice (capTerm 7 6) 128 16=0:=by decide +kernel
private theorem chunk9 : slice (capTerm 7 6) 144 16=0:=by decide +kernel
private theorem chunk10 : slice (capTerm 7 6) 160 16=0:=by decide +kernel
private theorem chunk11 : slice (capTerm 7 6) 176 16=0:=by decide +kernel
private theorem chunk12 : slice (capTerm 7 6) 192 16=0:=by decide +kernel
private theorem chunk13 : slice (capTerm 7 6) 208 16=0:=by decide +kernel
private theorem chunk14 : slice (capTerm 7 6) 224 16=0:=by decide +kernel
private theorem chunk15 : slice (capTerm 7 6) 240 10=0:=by decide +kernel
theorem P07C06:Stripe (ineqCap 7) 6 1:=by
 intro i
 have eq:i.val=0:=by omega
 rw[eq,Nat.add_zero];unfold ineqCap;rw[cap_source]
 exact ((slice_merge (slice_merge (slice_merge (slice_merge chunk0 chunk1) (slice_merge chunk2 chunk3)) (slice_merge (slice_merge chunk4 chunk5) (slice_merge chunk6 chunk7))) (slice_merge (slice_merge (slice_merge chunk8 chunk9) (slice_merge chunk10 chunk11)) (slice_merge (slice_merge chunk12 chunk13) (slice_merge chunk14 chunk15))))).trans (by decide +kernel)
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck

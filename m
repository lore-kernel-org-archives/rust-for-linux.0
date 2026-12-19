Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797671342;
	b=le4g8ITnxuKQFGidrmIJYBtZIcklv/gfQTVAiS2C79daoN/gF3pxIicVk6Vx/tzRm8lx
	 NL2ryNKIHmVWV878c6XRNci4ndOhM5/z3MPDaIqHW6AtUG0s6kE7innGpqzIynrT/JKus
	 /nyz0IYShCBFKvqe+ksNZ4sTmo3MWqIhdsNg0dsgVT2jNBMPZIJ5DLtRy8GLcSJPv4KTC
	 qADiHFURBm6CEaLd0v/fPnGPcoZuOyAsDL7cHy1IMRm09FpzVLKXdsEffy2RCVj35IF+5
	 USEenNbjvgXZS1WgnFJZ4gp71GauQh1+WwwYgqTyC3xaML2jiX7QXdNgICUSzKs/Gvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671342;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VGKEG55kHoy/pA8SpS1LWAf8ixtRtzGDeIHaR0RV5Lg=;
	b=YOA618/0uEimuatTsxsJEsf1HplaCuQEd94JmL8cOZyF4A9pJunxfdRI9oSN9MtvrnDH
	 BnBxLOM4F0Fl6WSt8uKTQZtkgDJDKSRCcPBg3PiRxx4lwCefO4Qbyh3jAdV7yZHHmr2Lu
	 +eO2+w9iDgG0v1tLkq5nALU1hvXndkOK2mzyLjex4+96aQXJQhNsX5KeXKs18trRjFCDq
	 /VlinjdznH4wDymUsxy0SbfdkaHu8OXY764dVwe3X1kb8aTIzYsbnwbFTTLVqLX/+i3G5
	 igjMy7sDqp6gjPA5xFMSbRV1PsSENI9E870XbPLS1mcMxRAg8qZXhroDk2KoNl7cZxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFwVQfwe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 971D3606A32F
	for <rust-for-linux@vger.kernel.org>; Sat, 19 Dec 2026 09:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFwVQfwe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797671342;
	b=g20QfTCa6zhAO5M8v9ko1c2g9gr/smv1ng2BMVwaSfUCYAlPsavXckaoh882xsZmzv6z
	 GGDzYaRXFs1R5zLCrX0L2zW3TDG91YLZZcuB+7ePtWeS0fJZ7BYYzquRS/sNtqaiFN8NX
	 eFkuwVMEPi4XCH9vpIU/76V2wGRV+fToUIgc1NAzzfUzDvvg89zJmaVSc7A4CfKtcKiAy
	 awE8tmf0zNuZBrMDaTaggTFC+x7YbT+G8BYyDuJo+etF5NCWy2vNgQBR0NJRnAYWL2/dU
	 lfZzaKGsdkJZPfwrA47LHP5fduv8wV9ErrTezi+QsuSNeS+Q3LFcdp/Z63R+T7j7Xqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797671342;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VGKEG55kHoy/pA8SpS1LWAf8ixtRtzGDeIHaR0RV5Lg=;
	b=JPqQGC6QgduwunUWcI/H+i9mIzBZOYqLQHp16pOTW/mzLB2SZCVyrOUae6uxmKIRvvOx
	 MXEMCofySKH2h92m2JHFPSgJBRoWIDuQWPIztDUzr5jl9JMakQn6ZgOeIB8xzYKNnc+Ou
	 WM5mWA0mPiaTm2nwwMcr4coh3QMVbF39Wqy1eZ4/e3IZczu5jeGa46OIklBNa3XQSAg64
	 C18G6kcSxz/hjhA5UWVrahnW+7CotLeV7CeQCdIIf5HxJWHBtlTv2or4JdCt0owYDaKAU
	 cZS0b17zB/MSZnbYbnVgD/s+gr7aw0mpalRU+rsesCq/fG+lEhA309k5tietVVXcytw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C49891F000D9;
	Sat, 19 Dec 2026 09:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797671342;
	bh=VGKEG55kHoy/pA8SpS1LWAf8ixtRtzGDeIHaR0RV5Lg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GFwVQfwepJtzKUXimATagve9B1azfd1RYLmYvsm2F57jVPVD9l5Nghm365XyGof8M
	 IJ8gcApSeKHxRqsbc1k2yfHN2jb+2zVSnuOMnU4ltLvoH4RF0/Ha6vda9X9kaPcVQn
	 AnN20z4FST6G8/ZqalteyrcJFR46PGIu8F2E+yWtOifMuajs3oRtQSqBeDo1TYzj1i
	 yo+pckv6dSP0bPmhAKM5PW1osRWQPJ/2xlC2MWm66Rr5d+v84HS9y924ub0LbggzDq
	 ntIYf6U8kT0CPUdBOkiwcpzeaobD3eM7KZtIrtqHwdcHnpOv4rk7p3OVkbVYcvyYGi
	 LCLkT0t5Bt+Qw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4E2EF55779;
	Sat, 19 Dec 2026 09:09:01 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:08:54 +0100
Subject: [PATCH] rust: str: optimize ASCII writes in RawFormatter
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-perf-bstr-runs-v1-1-cb7ba2f25041@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKVJJmsC/y3MwQ6CMAzG8VchPdvohhj1VYiHtRaZh0naYUgI7
 +6mHn9Nv/8KJhrF4NqsoPKOFl+pwO0a4DGkh2C8F4M/+JPz7oKT6IBkWVHnZNhyy9Qdz4E6D2U
 0qQxx+Qb7288201M410r9oGCCpCHxWE+V+3/PMiZZMmzbB+kV5i2YAAAA
X-Change-ID: 20261219-perf-bstr-runs-3c3cb548ab52
To: Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 rust-for-linux@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797671340; l=2242;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=VFvqFeEMRBvXFTnih+w6f/bE3VBaOx2zJwCMrIUkwYc=;
 b=NcMClZT4JH3fvCFsPWST8rSm7hmgoKDwx5P9xZOZuLvJ8b1yqAKcItk59Tq6AvWSyoFmySdaQ
 VDzdcORyswdDGAN8IO2rtGFbPn/VWtLV1TTg/6B8WKYant+f48qUNAi
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

BStr writes printable bytes one character at a time. On x86-64 with
rustc 1.100.1 the default write_char implementation calls memcpy even
for an ASCII byte.

Encode ASCII separately and bound the copy by the remaining capacity
and the input length. This lets the compiler emit a single byte store
when space is available. Keep counting the full encoded length even
when the output buffer is full.

In an x86-64 KVM guest, formatting the BStr names binder, hwbinder
and vndbinder into RawFormatter took 26-29% less time. Formatting a
representative Binder transaction log line took 4-7% less time.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
OpenAI Codex assisted with coding and testing.
---
 rust/kernel/str.rs | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/str.rs b/rust/kernel/str.rs
index 6222faacf9d81d..195b24bce87966 100644
--- a/rust/kernel/str.rs
+++ b/rust/kernel/str.rs
@@ -615,13 +615,22 @@ pub fn bytes_written(&self) -> usize {
 }
 
 impl fmt::Write for RawFormatter {
+    // Keep the ASCII write separate so the compiler can replace a one-byte copy with a store.
+    fn write_char(&mut self, c: char) -> fmt::Result {
+        if c.is_ascii() {
+            self.write_str(c.encode_utf8(&mut [0; 1]))
+        } else {
+            self.write_str(c.encode_utf8(&mut [0; 4]))
+        }
+    }
+
     fn write_str(&mut self, s: &str) -> fmt::Result {
         // `pos` value after writing `len` bytes. This does not have to be bounded by `end`, but we
         // don't want it to wrap around to 0.
         let pos_new = self.pos.saturating_add(s.len());
 
         // Amount that we can copy. `saturating_sub` ensures we get 0 if `pos` goes past `end`.
-        let len_to_copy = core::cmp::min(pos_new, self.end).saturating_sub(self.pos);
+        let len_to_copy = s.len().min(self.end.saturating_sub(self.pos));
 
         if len_to_copy > 0 {
             // SAFETY: If `len_to_copy` is non-zero, then we know `pos` has not gone past `end`

---
base-commit: 2938a4ce7d8908f00be484056e9783614de26fc1
change-id: 20261219-perf-bstr-runs-3c3cb548ab52

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>



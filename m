Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.211.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380515;
	b=soSqZVx9rCyGpCVJLthRB0U8dKGqgsI3IW5ozDJYTZcO4yHGvkhoKG9j+35PeHZGhNbn
	 0BsaCD1jHNTNa44OC+mVE919E5b+QkFOsXOiooCpMJTU+kkOXjHpJ1j/Qf5cIvv8mjQQx
	 cFQIO0wFyUcJxJTFZMMs3KjSGqsklXhHJofonT9qjx9geaBXflnjOyIJINqaW5NZqYZWQ
	 CiW1UHKyhirC7GPRfoICLH8Zo7WKRfbjGaTPusftymSYpLhSyiSCmRtV7E/xPU8K+oryT
	 SLBjHrTKrChstkjaeaC4iA5WEongRUkAWtDnlFs4KtxwPFRNnDk73ajjYpKMjtcqTwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380515;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7OvuKRem5+bEuEOL3cDp2R+eYMH89gFvqKb3bzspJCE=;
	b=bhJaO7jwLpzBpnECkXyM1k5V7FP/njL6EXdS5o1a9ZNu+XEqn1EF5YmxFF7POfOBtFLB
	 JCDjonCTCMZyZ9HYanjqM1L0AHpSgfYZyuW0OFP8pvSbnpPGCwXAU3VV6us6ThUf3QDn9
	 sngrOVnJ+M8E3tG/KrEEIf1jLhs9AupDHGE9TJGYD5+ieF8KV0n0ouYj/H8Dor6AVdCfH
	 yRratbQTTOCxuMioT/7elHp55me25SwUEnjaJG5hg4j8LH9xpl5GjJ8e1OJMwLYa6BnRa
	 sbJ6ycUabJt3YQZcYV7KImgjVAUM8R+opC7Jv7UFfC0Y+O8pc7ixymr0G1zdEV1Ykxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=konsulko.se;
	spf=none smtp.mailfrom=konsulko.se;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=tH8XRvuv;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=I5eMjY+t;
	arc=none smtp.remote-ip=46.30.211.244
Received: from mailrelay-egress5.pub.mailoutpod3-cph3.one.com (mailrelay-egress5.pub.mailoutpod3-cph3.one.com [46.30.211.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282E2606A690
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 10:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 282E2606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=konsulko.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=konsulko.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=tH8XRvuv;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=I5eMjY+t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796380510; x=1796985310;
	d=konsulko.se; s=rsa2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=7OvuKRem5+bEuEOL3cDp2R+eYMH89gFvqKb3bzspJCE=;
	b=tH8XRvuvy8JjIBU+IMnbq+jHSzFB75Evk7uDjaoy+6VOc9GtA+gGO7IuHDPegDhb8Vk1lHX47GZ4u
	 m6D0DsYJJO5UreuP7UrXnK/Lr39z6v+M1fDUYHIm2kprMysJbns2FB4ldsn7uUTDTY1FQwONPhCl8R
	 27j2i4YRPp4J1vfZU4wsyOlgkkopOQLOh+mFjDuYpzgEc0qNRsAZ2lqabbOEJLpmWJHP7QGdbOMN4D
	 Ur1D2O4N87ifIfEwG4k8ty47ANRZ/4ypSrJq6LjedR76nHgdHfEKpFIEZcbYx5O7K6xKUbxo9O76xa
	 1irK3Aq6JBZfqpjWOW7cJyBTsyvT9NQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796380510; x=1796985310;
	d=konsulko.se; s=ed2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=7OvuKRem5+bEuEOL3cDp2R+eYMH89gFvqKb3bzspJCE=;
	b=I5eMjY+tH5Z069jBwllgq5OxgxzWGksy5CQPpTjnG05NTZ7JMN8fkcHHsII11DIzYJmVLv9xbHHUF
	 cQ/qFnUDA==
X-HalOne-ID: 5c8a3a7c-efce-11f1-86d7-816d8bbe17ea
Received: from vitaly-vul-HP-EliteBook.. (m90-129-126-114.cust.tele2.se [90.129.126.114])
	by mailrelay6.pub.mailoutpod3-cph3.one.com (Halon) with ESMTPSA
	id 5c8a3a7c-efce-11f1-86d7-816d8bbe17ea;
	Fri, 04 Dec 2026 10:35:09 +0000 (UTC)
From: Vitaly Wool <vitaly.wool@konsulko.se>
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	ens Axboe <axboe@kernel.dk>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Bjorn Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur Ozkan <work@onurozkan.dev>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Igor Belousov <igor.b@beldev.am>,
	Vitaly Wool <vitaly.wool@konsulko.se>
Subject: [PATCH] rnull: fix bytes_to_sectors()
Date: Fri,  4 Dec 2026 11:34:51 +0100
Message-ID: <20261204103451.232899-1-vitaly.wool@konsulko.se>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Igor Belousov <igor.b@beldev.am>

bytes_to_sectors() shifts the byte count left by SECTOR_SHIFT instead of
right, so it returns bytes * 512 * 512 instead of bytes / 512. Fix that.

Signed-off-by: Igor Belousov <igor.b@beldev.am>
Signed-off-by: Vitaly Wool <vitaly.wool@konsulko.se>
---
 drivers/block/rnull/util.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/block/rnull/util.rs b/drivers/block/rnull/util.rs
index 044926c8e284..c6d50e10f5e7 100644
--- a/drivers/block/rnull/util.rs
+++ b/drivers/block/rnull/util.rs
@@ -59,7 +59,7 @@ pub(crate) fn sectors_to_bytes<T>(sectors: T) -> T
 
 pub(crate) fn bytes_to_sectors<T>(bytes: T) -> T
 where
-    T: core::ops::Shl<u32, Output = T>,
+    T: core::ops::Shr<u32, Output = T>,
 {
-    bytes << kernel::block::SECTOR_SHIFT
+    bytes >> kernel::block::SECTOR_SHIFT
 }
-- 
2.39.5



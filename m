Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.211.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384611;
	b=Wofqtj8uXkhry/LM+1y3uHdC5PZpp1W8HTC93aWVn6kbSPWP3KJYv/+vTw4wXDRFfBTi
	 e50EqwdNvUICkj7Gl9rMjhnfr7v7/TNhGLT1Kbbtfd5i7cjr26qdeNXJfM1G4Uad5ZKSE
	 li7zrrhBYUvohhFdQlmxAKkDOHOLJo87Y/EJ9cPI+xHoFUrjzS8AnyE9ulFxLcdFS1MlB
	 CPxE/e9CuegcOuw+Ynlq+SJA5YLHepA6P1stpm2aYbeVAqftGADVQJNJaHZ91K3a0bxB2
	 xwflCQxs/R3GcYG4NPjbILgx82saKqDryeQk06O2okWrHCCB7zfUNpg+1V2G1RA843g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384611;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KuPJMo5WowgnzHg9f1KTbSLfhvA30Wx1nqkejEaeESc=;
	b=gZkI99yRiyZpV12CaiJ6ZSwBp5Wl33nHDDkzT6P/ysTyJQR4CNP/MB7IhMIp7AZuFQAT
	 mDi2oCP8vpV+fB0bDh78o6+lxJeIB6/XrzI5eGp8pzZojqPeE/XjZZGBCZyRkcu2xaPOv
	 aaBiKhzRDGYkYDf/OIbrtTDpRFYkX7CLQ/eO0AgINvCa+36EnAdbfNOEBPYRrGwTdDqAo
	 fImHy1/OIjUW/lOM0nx7ycbanPquF1IOp75S5rRt69haFA6LhzKxmIWlDehqU3L8bqqs9
	 6+9C+0SfwYmeTS2qOVOqLRGVPeu3WurO2g72eybhgoBF+pMrUMdlfn66cLOXNI8gyfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=konsulko.se;
	spf=none smtp.mailfrom=konsulko.se;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=G6fzuQDo;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=EKzkPpnH;
	arc=none smtp.remote-ip=46.30.211.244
Received: from mailrelay-egress5.pub.mailoutpod3-cph3.one.com (mailrelay-egress5.pub.mailoutpod3-cph3.one.com [46.30.211.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8A5606A33A
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 11:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA8A5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=konsulko.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=konsulko.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=G6fzuQDo;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=EKzkPpnH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796384609; x=1796989409;
	d=konsulko.se; s=rsa2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=KuPJMo5WowgnzHg9f1KTbSLfhvA30Wx1nqkejEaeESc=;
	b=G6fzuQDoejRAsZpa7FVksAizQY06bluuXDrT6BRxo8bhE9msB8NqCY6ZZrIeI3aGIKTGq6lbvxNAp
	 d0MiZeUuQZo8RewYLT7E8bqIhJ+pGt+tF/2VyJxlz+O3beNUAvg+MkFFD+kolIJqZ2AKwlC5iyf/7/
	 LAcnZpToEeGXv8fmQ6IoqzO+psg7RVgwZ8RfGRJiwe860tz+Ez2dgDXmCKdfvRXpbW36NjO9Nm3Yb/
	 rJDQKxdJz0gwSZmugjTpdGBxDtSI9rTCUpot8+AwtADdr5fxphOk1/ZRL6ifO2fSKxyvrPgqM/Rsrh
	 QjQaxSGmbcRxJ1c4CKtxPaFHu7mt9wg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796384609; x=1796989409;
	d=konsulko.se; s=ed2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=KuPJMo5WowgnzHg9f1KTbSLfhvA30Wx1nqkejEaeESc=;
	b=EKzkPpnHeanES/hYYjwvlx9hLz4dEjm6xhPtG212Byr6/CxUE4f9h/i7zBPQyRPJBMceAB3jlrLvD
	 +jjns5OCA==
X-HalOne-ID: e87a2d6e-efd7-11f1-bc51-0f431d14daeb
Received: from vitaly-vul-HP-EliteBook.. (m90-129-126-114.cust.tele2.se [90.129.126.114])
	by mailrelay4.pub.mailoutpod2-cph3.one.com (Halon) with ESMTPSA
	id e87a2d6e-efd7-11f1-bc51-0f431d14daeb;
	Fri, 04 Dec 2026 11:43:28 +0000 (UTC)
From: Vitaly Wool <vitaly.wool@konsulko.se>
To: Jens Axboe <axboe@kernel.dk>,
	Andreas Hindborg <a.hindborg@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Igor Belousov <igor.b@beldev.am>,
	Vitaly Wool <vitaly.wool@konsulko.se>
Subject: [PATCH v3 2/3] block: rust: add `discard_granularity` option to `GenDiskBuilder`
Date: Fri,  4 Dec 2026 12:43:22 +0100
Message-ID: <20261204114322.243697-1-vitaly.wool@konsulko.se>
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

Allow Rust block drivers to set the discard granularity of their disks.
It defaults to the physical block size, which is too small for drivers
that can only deallocate larger units: the block layer splits discards
larger than the maximum discard size at multiples of the granularity,
so with a granularity smaller than the driver's unit, a split can fall
in the middle of a unit that neither part then covers in full.

Signed-off-by: Igor Belousov <igor.b@beldev.am>
Signed-off-by: Vitaly Wool <vitaly.wool@konsulko.se>
---
 rust/kernel/block/mq/gen_disk.rs | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/rust/kernel/block/mq/gen_disk.rs b/rust/kernel/block/mq/gen_disk.rs
index 6c25b86558f4..a6480dbf603e 100644
--- a/rust/kernel/block/mq/gen_disk.rs
+++ b/rust/kernel/block/mq/gen_disk.rs
@@ -50,6 +50,7 @@ pub struct GenDiskBuilder<T> {
     physical_block_size: u32,
     capacity_sectors: u64,
     max_hw_discard_sectors: u32,
+    discard_granularity: u32,
     #[cfg(CONFIG_BLK_DEV_ZONED)]
     zoned: bool,
     #[cfg(CONFIG_BLK_DEV_ZONED)]
@@ -72,6 +73,7 @@ fn default() -> Self {
             physical_block_size: bindings::PAGE_SIZE as u32,
             capacity_sectors: 0,
             max_hw_discard_sectors: 0,
+            discard_granularity: 0,
             #[cfg(CONFIG_BLK_DEV_ZONED)]
             zoned: false,
             #[cfg(CONFIG_BLK_DEV_ZONED)]
@@ -154,6 +156,16 @@ pub fn max_hw_discard_sectors(mut self, max_hw_discard_sectors: u32) -> Self {
         self
     }
 
+    /// Set the discard granularity of the device to be built, in bytes: the
+    /// smallest unit the device can deallocate. The block layer splits large
+    /// discards at multiples of it.
+    ///
+    /// Setting 0 (default) here makes it the physical block size.
+    pub fn discard_granularity(mut self, granularity: u32) -> Self {
+        self.discard_granularity = granularity;
+        self
+    }
+
     /// Mark this device as a zoned block device.
     #[cfg(CONFIG_BLK_DEV_ZONED)]
     pub fn zoned(mut self, enable: bool) -> Self {
@@ -226,6 +238,7 @@ pub fn build(
         lim.logical_block_size = self.logical_block_size;
         lim.physical_block_size = self.physical_block_size;
         lim.max_hw_discard_sectors = self.max_hw_discard_sectors;
+        lim.discard_granularity = self.discard_granularity;
         lim.max_sectors = self.max_sectors;
         lim.virt_boundary_mask = self.virt_boundary_mask;
         lim.dma_alignment = self.dma_alignment;
-- 
2.39.5

